"""Read the commencement authorities in the 2026 primary legislation catalogue."""

import argparse
import json
import re
import subprocess
from calendar import monthrange
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
from dataclasses import asdict, dataclass
from datetime import date, timedelta
from pathlib import Path
from tempfile import TemporaryDirectory

from .appointed_commencement import CITATION, ProvisionIndex
from .bulk import json_file
from .bulk_inputs import digest
from .clml import plain
from .clml_bulk import WHOLE_SCOPES, document_record
from .collect_effects import effects_in_entry
from .commencement_catalogue import enabling_sources, source_words
from .primary_scope import printed_date
from .provision_commencement import day_term, effect_record
from .recovered_appointments import provisions
from .sources import ATOM, CACHE, LEG, META, OfficialSources, xml_url

AS_OF = date(2026, 12, 11)
ROSTER = Path("results/2026-12-11/provision-versions/primary-2026-sources.json")
ORDERS = Path("results/2026-12-11/commencement-catalogue/appointments.json")
OUTPUT = Path("results/2026-12-11/primary-commencement")
WORK = CACHE / "primary-commencement-2026-12-11"

# The entries run in chapter order within each series. Empty entries are
# short Acts reviewed for the absence of an express commencement provision.
AUTHORITY_SECTIONS = {
    "asc": ((3,), (48,), (43,), (46,), (138,), (409,), (5,), (11,), (26,), (61,), (6,)),
    "asp": ((3,), (5,), (4,), (39,), (39,), (59,), (14,), (10,), (5,), (29,),
            (14,), (9,), (24,), (52, 53), (8,), (70,), (66,), (16,), (9,)),
    "nia": ((18,), (12,), (), (3,), (2,), (120,), (15,), (9,), (47,), (22,), (32,)),
    "ukcm": ((73,),),
    "ukla": ((1,),),
    "ukpga": ((2,), (49,), (3,), (2,), (2,), (32,), (8,), (5,), (19,), (),
              (71, 107, 141, 158, 165, 215, 219, 222, 249, 253),
              (5,), (3,), (3,), (3,), (), (2,), (175, 176), (18,), (255, 256),
              (78,), (133,), (108,), (7,), (), (), (63,), (4,)),
}
MAKER = {"anaw": "welshAct", "asc": "welshAct", "asp": "scottishParliamentAct", "nia": "northernIrelandAct",
         "ukcm": "parliamentAct", "ukla": "parliamentAct", "ukpga": "parliamentAct"}

# These timing clauses sit in substantive Finance Act provisions or
# amendments in schedules, outside the sections headed commencement.
FINANCE_CLAUSES = (
    "section/8/2", "section/13/9", "section/14/8", "section/15/9", "section/19/11",
    "section/44/5", "section/44/6", "section/51/7", "section/52/4/a", "section/53/10/a",
    "section/74/2", "section/75/2", "section/76/4", "section/88/3", "section/89/6",
    "section/91/3", "section/98/4", "section/111/9", "section/112/8", "section/208/2",
    "section/250/2", "section/259/9", "section/262/7/b", "section/263/6",
    "schedule/3/paragraph/4/2", "schedule/8/paragraph/53/3", "schedule/12/paragraph/6/2",
    "schedule/14/paragraph/19",
)
DEFAULT_WITH_EXCEPTIONS = {"ukpga/2026/11"}
SESSION_END = {"day": "2026-04-29", "url": "https://hansard.parliament.uk/pdf/Commons/2026-04-29#page=17"}
APPOINTING_ACTORS = ("Secretary of State", "Welsh Ministers", "Scottish Ministers", "Treasury", "Department",
                     "Archbishops of Canterbury and York", "Executive Office")
DAY = (r"\d{1,2}(?:st|nd|rd|th)?\s+"
       r"(?:January|February|March|April|May|June|July|August|September|October|November|December)\s+\d{4}")
VERB = re.compile(r"\b(?:comes?|shall come|are to come) into (?:force|operation)\b", re.I)
DEEMED = re.compile(r"\b(?:treated|deemed) as having come into (?:force|operation)\b", re.I)
APPOINT = re.compile(r"\b(?:appoint(?:ed)?|appointed day)\b", re.I)
ASSENT = re.compile(r"\b(?:royal assent|(?:act|measure|it) (?:is )?passed|receiving royal assent)\b", re.I)
AFTER_ASSENT = re.compile(r"\b(?:day after|following day)\b", re.I)
NUMBER = r"(?:\d+|one|two|three|four|five|six|seven|eight|nine|ten|twelve|fifteen|twenty[- ]eight)"
NUMBERS = {word: n for n, word in enumerate(
    ("one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten"), 1)} | {
    "twelve": 12, "fifteen": 15, "twenty-eight": 28, "twenty eight": 28,
}
PERIOD = re.compile(rf"\b(?P<number>{NUMBER}) (?P<units>days?|months?|years?)\b", re.I)
MIXED_ASSENT_PERIOD = re.compile(
    rf"at the end of (?:the period of )?(?P<months>{NUMBER}) months? and (?P<days>{NUMBER}) days? "
    r"beginning with (?:(?P<following>the day after) (?:royal assent|the day on which this act receives royal assent)|"
    r"the day (?:of royal assent|on which (?:this act receives royal assent|(?:this act|it) is passed)))",
    re.IGNORECASE,
)
ZEROWIDTH = str.maketrans("", "", "\ufeff\u200b\u200c\u200d")
WELSH_MONTHS = tuple(tuple(words.split("/")) for words in (
    "Ionawr", "Chwefror", "Mawrth/Fawrth", "Ebrill", "Mai/Fai", "Mehefin/Fehefin", "Gorffennaf/Orffennaf",
    "Awst", "Medi/Fedi", "Hydref", "Tachwedd/Dachwedd", "Rhagfyr/Ragfyr",
))


@dataclass(frozen=True)
class Rule:
    role: str
    timing: str
    value: str | int | tuple[int, int, int] = ""
    day_evidence: str = ""
    assent_condition: str = "unconditional"
    assent_boundary: str = ""


def clean(value: str) -> str:
    return plain(value.translate(ZEROWIDTH))


def period_value(value: str) -> int:
    return int(value) if value.isdigit() else NUMBERS[value.casefold()]


def date_rule(role: str, words: str) -> Rule:
    if match := re.search(DAY, words, re.I):
        found, = printed_date(match[0])
        return Rule(role, "namedDay", found)
    return Rule(role, "unresolved")


def clock_rule(role: str, expression: str, session_end: str) -> Rule:
    lowered = expression.casefold()
    if "end of the session of parliament" in lowered:
        return Rule(role, "statutoryEvent", session_end, "prorogation of the Parliament's 2024–26 Session")
    if mixed := MIXED_ASSENT_PERIOD.fullmatch(lowered.strip(" .;,—–")):
        return Rule(role, "monthsAndDaysBeginningFromAssent",
                    (int(bool(mixed["following"])), period_value(mixed["months"]), period_value(mixed["days"])))
    if (period := PERIOD.search(lowered)) and ASSENT.search(lowered):
        count = period_value(period["number"])
        if period["units"].startswith("day"):
            return Rule(role, "daysFromAssent", count)
        return Rule(role, "monthsFromAssent", count * (12 if period["units"].startswith("year") else 1))
    if ASSENT.search(lowered):
        return Rule(role, "daysFromAssent", 1 if AFTER_ASSENT.search(lowered) else 0)
    if re.search(DAY, expression, re.I):
        return date_rule(role, expression)
    if APPOINT.search(lowered):
        return Rule(role, "byAppointment", next((actor for actor in APPOINTING_ACTORS if actor in expression), ""))
    if re.search(r"\b(?:day|time|period)\b.*\b(?:which|when)\b", lowered):
        return Rule(role, "statutoryEvent", "", expression)
    return Rule(role, "unresolved")


def clause_rules(words: str, session_end: str) -> tuple[Rule, ...]:
    value = clean(words)
    lowered = value.casefold()
    if deem := DEEMED.search(value):
        return (date_rule("deemedCommencement", value[deem.end():]),)
    if "must make regulations" in lowered and (match := re.search(r"\bno later than\b", lowered)):
        return (date_rule("deadlineToMakeInstrument", value[match.end():]),)
    if ("may not appoint" in lowered or "must be brought into force" in lowered
            or re.match(r"^no (?:sooner|later) than\b", lowered) or "may not provide for the following" in lowered):
        boundaries = []
        for role, pattern in (("earliestAppointment", r"\b(?:earlier than|no sooner than|before)\b"),
                              ("latestAppointment", r"\bno later than\b")):
            if match := re.search(pattern, lowered):
                boundary = value[match.end():]
                boundaries.append(date_rule(role, boundary) if re.search(DAY, boundary, re.I)
                                  else Rule(role, "statutoryEvent", "", boundary.strip(" .;")))
        if boundaries:
            return tuple(boundaries)
    if "expires" in lowered and "the period" in lowered:
        return (Rule("conditionalExpiry", "statutoryEvent", "", value),)
    if "is repealed at the end of that year" in lowered:
        return (Rule("conditionalExpiry", "statutoryEvent", "", "the end of the year stated in the preceding condition"),)
    if lower_limit := re.match(r"^if .*have not come into force by (?P<limit>.+?), they come into force", value, re.I):
        return (clock_rule("fallback", lower_limit["limit"], session_end),)
    if re.match(r"^(?:the amendments made by|this part) .*\b(?:apply|applies|have effect)\b", lowered):
        if "before sections" in lowered and "do not have effect" in lowered:
            return (Rule("temporalApplication", "statutoryEvent", "", value),)
        if re.search(DAY, value, re.I) and not re.search(r"\b(?:comes?|shall come) into force on\b", lowered):
            return (date_rule("temporalApplication", value),)
    if re.search(r"\b(?:may by regulations amend|a requirement imposed under|do not have effect)\b", lowered):
        return ()
    if force := VERB.search(value):
        prefix, expression = lowered[:force.start()], value[force.end():]
        if re.search(r"\b(?:as follows|in accordance with subsection|in accordance with subsections)\b", expression, re.I):
            return ()
        if not expression.strip("—. ;,-") and lowered.endswith(("—", ":")):
            return ()
        if re.search(r"\b(?:before|after|when|on the day on which) [^,]*$", prefix) and not prefix.startswith("on "):
            return ()
        if prefix.startswith(("if ", "where ", "before ", "causes ", "without prejudice ")):
            if prefix.startswith("if ") and (second := VERB.search(value, force.end())):
                return (clock_rule("fallback", value[second.end():], session_end),)
            return ()
        if "have not come into force" in expression.casefold() or "if they have not come" in expression.casefold():
            return (clock_rule("fallback", expression, session_end),)
        if "if it has not come" in expression.casefold() or "if it has not already" in expression.casefold():
            return (clock_rule("fallback", expression, session_end),)
        if re.match(r"^on\s+", lowered) and ASSENT.search(value[:force.start()]):
            return (Rule("commencement", "daysFromAssent", 0),)
        return (clock_rule("commencement", expression, session_end),)
    if match := re.search(r"\b(?:has|have) effect (?:from|in relation to|only in relation to)\b", lowered):
        if re.search(DAY, value[match.end():], re.I):
            return (date_rule("temporalApplication", value[match.end():]),)
        if ASSENT.search(value[match.end():]):
            return (Rule("temporalApplication", "daysFromAssent", 0),)
    if re.match(r"^(?:in relation to (?:scotland|northern ireland|england and wales),? )?"
                r"(?:on such day as|at the end of the period|on the day after|on the day on which)\b", lowered):
        return (clock_rule("commencement", value, session_end),)
    return ()


def reviewed_rules(act: str, path: str, wording: str, clauses: dict[str, str]) -> tuple[Rule, ...]:
    # This alternative drafting states the date in one limb and uses "that
    # date" in the other. The actual royal assent selects one of the limbs.
    if act == "ukpga/2026/22" and path in {"section/133/11/d/i", "section/133/11/d/ii"}:
        earlier, later = clauses["section/133/11/d/i"], clauses["section/133/11/d/ii"]
        dates = printed_date(earlier)
        if (len(dates) != 1 or not earlier.startswith("comes into force on ") or not earlier.endswith(", or,")
                or "passed after that date" not in later or DEEMED.search(later) is None):
            raise ValueError("Section 126's assent alternatives changed")
        boundary = dates[0]
        if path.endswith("/ii"):
            return (Rule("deemedCommencement", "namedDay", boundary, "section/133/11/d/i", "after", boundary),)
        return (Rule("commencement", "namedDay", boundary, "section/133/11/d/i", "onOrBefore", boundary),)

    if act == "ukpga/2026/23" and path in {"section/108/1/a", "section/108/1/b", "section/108/1/c"}:
        if not clauses["section/108/1"].startswith("On the day on which this Act is passed"):
            raise ValueError("The Devolution Act's assent day introduction changed")
        return (Rule("commencement", "daysFromAssent", 0, "section/108/1"),)
    if act == "ukpga/2026/23" and path == "section/108/1":
        return ()

    if act == "asc/2026/4" and path == "section/46/9":
        if "may not be longer than 48 months beginning with the day" not in wording:
            raise ValueError("The limit on the Welsh environmental fallback changed")
        return (Rule("limitOnFallback", "monthsFromAssent", 48),)
    if act == "asc/2026/10" and path == "section/61/3":
        earlier = clauses["section/61/2/b"]
        if "4 March 2030" not in earlier or "no later than 2 years after that day" not in wording:
            raise ValueError("The limit on the Welsh visitor-accommodation fallback changed")
        return (Rule("limitOnFallback", "namedDay", "2032-03-04", "section/61/2/b"),)
    if act == "ukpga/2026/22" and path == "section/133/6":
        if "before the end of 2032" not in wording or "is repealed at the end of that year" not in wording:
            raise ValueError("The pension transition pathway expiry changed")
        return (Rule("conditionalExpiry", "namedDay", "2033-01-01"),)

    session_end = SESSION_END["day"] if act == "ukpga/2026/12" and path == "section/5/4" else ""
    return clause_rules(wording, session_end)


def read_assent(capture) -> dict:
    declared = capture.root.find(f"{META}Metadata/{META}PrimaryMetadata/{META}EnactmentDate")
    if declared is None or not declared.get("Date"):
        raise ValueError(f"No declared royal assent date at {capture.url}")
    day = date.fromisoformat(declared.attrib["Date"])
    prelims = capture.root.find(f"{LEG}Primary/{LEG}PrimaryPrelims/{LEG}DateOfEnactment")
    printed = printed_date(plain("".join(prelims.itertext()))) if prelims is not None else ()
    if printed and day.isoformat() not in printed:
        raise ValueError(f"Royal Assent metadata conflicts with the printed date at {capture.url}")
    return {"day": day.isoformat(), "printed_dates": printed}


def selected_clauses(act: str, words: dict[str, tuple[str, ...]], sections: tuple[int, ...]) -> dict[str, str]:
    heads = {f"section/{n}" for n in sections}
    exact = set(FINANCE_CLAUSES) if act == "ukpga/2026/11" else set()
    found = {path: clean(" ".join(blocks)) for path, blocks in words.items()
             if path in exact or "/".join(path.split("/")[:2]) in heads}
    seen = {"/".join(path.split("/")[:2]) for path in found}
    if not heads <= seen or not exact <= found.keys():
        raise ValueError(f"Missing commencement authority in {act}: {(heads - seen) | (exact - found.keys())}")
    return found


def cited_roots(phrase: str, authority: str, index: ProvisionIndex) -> tuple[str, ...]:
    # Resolve exact structural subjects. Captions, purposes, exceptions and
    # nested relative references remain attached to their source clauses.
    heading = "/".join(authority.split("/")[:2])
    number = heading.rsplit("/", 1)[-1]
    phrase = re.sub(r"\bthis section\b", f"section {number}", phrase, flags=re.I)
    for label, mapping in (("part", index.parts), ("chapter", index.chapters)):
        if re.search(rf"\bthis {label}\b", phrase, re.I):
            matches = [path for path, members in mapping.items() if heading in members and path.startswith("part/")]
            if len(matches) != 1:
                return ()
            target = matches[0]
            if label == "chapter":
                phrase = re.sub(r"\bthis chapter\b", "", phrase, flags=re.I).strip(" ,.;")
                if phrase:
                    return ()
                return (target, *mapping[target])
            phrase = re.sub(r"\bthis part\b", f"part {target.rsplit('/', 1)[-1]}", phrase, flags=re.I)
    if chapter := re.fullmatch(r"Chapter (\d+) of Part (\d+)(?: \([^()]+\))?", phrase, re.I):
        target = f"part/{chapter[2]}/chapter/{chapter[1]}"
        return (target, *index.chapters[target]) if target in index.chapters else ()
    phrase = re.sub(r"\s+(?:and|or)$", "", phrase.strip(" ,.;—"), flags=re.I)
    if re.search(r"\b(?:except|apart from|subject to|so far as|in so far as|for the purposes? of|only)\b", phrase, re.I):
        return ()
    paths = []
    while phrase:
        match = CITATION.match(phrase)
        if match is None:
            return ()
        try:
            paths.extend(index.resolve(match[0]))
        except ValueError:
            return ()
        phrase = phrase[match.end():].strip(" ,.;—")
        if phrase:
            connector = re.match(r"^and\s+", phrase, re.I)
            if not connector:
                return ()
            phrase = phrase[connector.end():]
    return tuple(dict.fromkeys(paths))


def reading_scope(path: str, wording: str, clauses: dict[str, str], index: ProvisionIndex) -> dict:
    limited = re.search(r"\b(?:except|apart from|subject to|so far as|to the extent|only for|for the purposes? of)\b",
                        wording, re.I)
    if re.match(r"^this (?:Act|Measure)\b", wording, re.I) and not limited:
        return {"kind": "wholeAct"}
    if re.match(r"^(?:the other provisions|the remaining provisions|the rest) of this (?:Act|Measure)\b", wording, re.I):
        return {"kind": "remainder"}
    verb = VERB.search(wording) or DEEMED.search(wording)
    if verb and (roots := cited_roots(wording[:verb.start()].strip(), path, index)) and not limited:
        return {"kind": "structural", "targets": roots}
    parent = path.rpartition("/")[0]
    if path.startswith("section/133/11/d/") and clauses.get(parent, "").casefold() == "section 126—":
        return {"kind": "structural", "targets": index.resolve("section 126"), "scope_clause": parent}
    if re.search(r"^the following\b", wording, re.I):
        children = {p: text for p, text in clauses.items() if p.rpartition("/")[0] == path}
        resolutions = {p: cited_roots(text, path, index) for p, text in children.items()}
        if resolutions and all(resolutions.values()) and not limited:
            return {"kind": "structural", "targets": tuple(dict.fromkeys(t for roots in resolutions.values() for t in roots)),
                    "operative_list": children}
        if children:
            return {"kind": "qualifiedList", "operative_list": children, "resolved_members": resolutions}
    return {"kind": "readWithClause"}


def original_capture(sources: OfficialSources, request: dict, initial: dict):
    if initial and "error" not in initial:
        original = sources.read(initial["request"])
        if original.digest != initial["sha256"]:
            raise ValueError(f"The recovered original changed at {original.url}")
        return original
    return sources.read(request["request"])


def expected_day(maker: str, assent: str, rule: Rule) -> tuple:
    start = date.fromisoformat(assent)
    if (rule.assent_condition == "onOrBefore" and assent > rule.assent_boundary
            or rule.assent_condition == "after" and assent <= rule.assent_boundary):
        return ("assentConditionNotMet",)
    if rule.timing == "statutoryDefault":
        return ("dated", "commencement", (start + timedelta(days=maker in {"welshAct", "scottishParliamentAct"})).isoformat())
    if rule.timing == "daysFromAssent":
        return ("dated", rule.role, (start + timedelta(days=rule.value)).isoformat())
    if rule.timing == "monthsAndDaysBeginningFromAssent":
        offset, months, days = rule.value
        start += timedelta(days=offset)
        year, month = divmod(start.year * 12 + start.month - 1 + months, 12)
        last_day_of_month = monthrange(year, month + 1)[1]
        # A corresponding date is already the first day after the months
        # in an inclusive period. Otherwise include the final month's last day.
        following_day = date(year, month + 1, min(start.day, last_day_of_month)) + timedelta(
            days=days + (start.day > last_day_of_month),
        )
        return ("dated", rule.role, following_day.isoformat())
    if rule.timing == "monthsFromAssent":
        year, month = divmod(start.year * 12 + start.month - 1 + rule.value, 12)
        try:
            day = date(year, month + 1, start.day)
        except ValueError:
            return ("uncertainCalendarBoundary",)
        return ("dated", rule.role, day.isoformat())
    if rule.timing == "namedDay" or rule.timing == "statutoryEvent" and rule.value:
        return ("dated", rule.role, rule.value)
    return ({"byAppointment": "delegatedAppointment", "statutoryEvent": "eventUnobserved",
             "unresolved": "unresolvedWording"}[rule.timing],)


def lean_timing(rule: Rule) -> str:
    if rule.timing in {"daysFromAssent", "monthsFromAssent"}:
        return f"(.{rule.timing} {rule.value})"
    if rule.timing == "monthsAndDaysBeginningFromAssent":
        offset, months, days = rule.value
        return f"(.monthsAndDaysBeginningFromAssent {offset} {months} {days})"
    if rule.timing == "namedDay":
        return f"(.namedDay {day_term(rule.value)})"
    if rule.timing == "statutoryEvent":
        arg = f"(some {day_term(rule.value)})" if rule.value else "none"
        return f"(.statutoryEvent {arg})"
    return "." + rule.timing


def lean_outcome(outcome: tuple) -> str:
    if outcome[0] == "dated":
        return f".dated .{outcome[1]} {day_term(outcome[2])}"
    return "." + outcome[0]


def prove(cases: list[tuple], output: Path) -> list[dict]:
    files = []
    for start in range(0, len(cases), 32):
        batch = cases[start:start + 32]
        path = output / f"Verified{start // 32:03d}.lean"
        checks = [f"    readClause .{maker} {day_term(assent)} .{r.role} {lean_timing(r)} "
                  + (f"(.{r.assent_condition} {day_term(r.assent_boundary)})" if r.assent_boundary else ".unconditional")
                  + f" = {lean_outcome(result)}"
                  for maker, assent, r, result in batch]
        path.write_text("import UKLaw.Interpretation.PrimaryCommencement\n"
                        "open UKLaw.Interpretation.PrimaryCommencement\n\n"
                        "set_option maxHeartbeats 0\n\n"
                        "theorem verifiedCommencement :\n" + " ∧\n".join(checks)
                        + " := by\n  decide +kernel\n", encoding="utf-8")
        files.append((path, len(batch)))

    def check(file):
        path, count = file
        subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
        return {"file": path.name, "sha256": digest(path), "checks": count}

    with ThreadPoolExecutor(max_workers=4) as pool:
        return list(pool.map(check, files))


def prove_worked_cases(acts: list[dict], output: Path) -> dict:
    indexed = {act["act"]: act for act in acts}

    def day_at(act: str, path: str, role: str) -> str:
        [reading] = [r for r in indexed[act]["readings"] if r["clause"] == path and r["rule"]["role"] == role]
        outcome = reading["outcome"]
        if outcome[:2] != ("dated", role):
            raise ValueError(f"Expected a dated {role} at {act}/{path}")
        return outcome[2]

    greyhound = "asc/2026/11"
    lower = day_at(greyhound, "section/6/2/a", "earliestAppointment")
    upper = day_at(greyhound, "section/6/2/b", "latestAppointment")
    environmental = day_at("asc/2026/4", "section/46/5", "fallback")
    delayed_early = day_at("asc/2026/10", "section/61/2/a", "fallback")
    delayed_general = day_at("asc/2026/10", "section/61/2/b", "fallback")
    delayed_maximum = day_at("asc/2026/10", "section/61/3", "limitOnFallback")
    schools = day_at("asp/2026/3", "section/4/4", "deadlineToMakeInstrument")
    sr = indexed["asp/2026/18"]
    visitor_base = day_at(sr["act"], "section/16/2", "commencement")
    [visitor_rest] = [r for r in sr["whole_act_appointments"] if r["item"] == "ssi/2026/198"]
    if visitor_rest["scope"] != "the Act so far as not already in force" or sr["authority_text"].get("section/16/2/a", "").strip(" ,.;") != "section 2":
        raise ValueError("The source scope of the Scottish visitor levy appointments changed")
    pension = "ukpga/2026/22"
    pension_assent = indexed[pension]["assent"]["day"]
    pension_126 = day_at(pension, "section/133/11/d/ii", "deemedCommencement")
    pension_127 = day_at(pension, "section/133/11/e", "deemedCommencement")
    prorogation = day_at("ukpga/2026/12", "section/5/4", "commencement")

    code = ["import UKLaw.Interpretation.PrimaryCommencement", "import UKLaw.Interpretation.PurposeCommencement",
            "open Std.Time", "open UKLaw.Interpretation.PrimaryCommencement", ""]
    code += [f"private def greyhoundLimits : AppointmentLimits := ⟨some {day_term(lower)}, some {day_term(upper)}⟩", "",
             "theorem greyhoundAppointmentWindow :",
             f"    greyhoundLimits.permits {day_term(lower)} = true ∧",
             f"    greyhoundLimits.permits {day_term(upper)} = true ∧",
             f"    greyhoundLimits.permits (({day_term(lower)} : PlainDate).addDays (-1)) = false ∧",
             f"    greyhoundLimits.permits (({day_term(upper)} : PlainDate).addDays 1) = false := by decide +kernel", "",
             "theorem environmentalFallbackNeedsEarlierCommencementEvidence :",
             f"    fallbackDay {day_term(environmental)} .unverified = .needsEvidence .earlierCommencement ∧",
             f"    fallbackDay {day_term(environmental)} .ruledOut = .established {day_term(environmental)} := by decide +kernel", "",
             "theorem visitorAccommodationFallbacksAndExtension :",
             f"    compare ({day_term(delayed_early)} : PlainDate) {day_term(delayed_general)} = .lt ∧",
             f"    ({day_term(delayed_general)} : PlainDate).addYearsClip 2 = {day_term(delayed_maximum)} := by decide +kernel", "",
             "theorem outdoorEducationInstrumentDeadlineDoesNotSetAStart :",
             f"    (Reading.dated .deadlineToMakeInstrument {day_term(schools)}).isDueBy {day_term(schools)} = none := by decide +kernel", "",
             "theorem aRemainderAppointmentDoesNotResetVisitorLevySection2 :",
             "    UKLaw.Interpretation.PurposeCommencement.firstApplicableDay",
             f"      [({day_term(visitor_base)}, .established), ({day_term(visitor_rest['day'])}, .ruledOut)] =",
             f"      .established {day_term(visitor_base)} := by decide +kernel", "",
             "theorem earlierDeemedDatesTakeEffectThroughTheLaterEnactment :",
             f"    deemedApplies {day_term(pension_assent)} {day_term(pension_126)} {day_term(pension_126)}",
             f"        {day_term(pension_126)} = false ∧",
             f"    deemedApplies {day_term(pension_assent)} {day_term(pension_127)} {day_term(pension_assent)}",
             f"        {day_term(pension_127)} = true := by decide +kernel", "",
             "theorem hereditaryPeersEventIsTheEndOfTheSession :",
             f"    (Reading.dated .commencement {day_term(prorogation)}).isDueBy",
             f"      (({day_term(prorogation)} : PlainDate).addDays (-1)) = some false := by decide +kernel", ""]
    path = output / "WorkedCases.lean"
    path.write_text("\n".join(code), encoding="utf-8")
    subprocess.run(["lake", "env", "lean", "-j1", str(path)], check=True)
    return {"file": path.name, "sha256": digest(path), "theorems": 7}


def effect_evidence(sources: OfficialSources, feed: dict) -> list[dict]:
    observations = []
    for page in feed["pages"]:
        capture = sources.read(page["url"])
        if page["sha256"] != capture.digest:
            raise ValueError(f"Changes feed differs from its capture at {page['url']}")
        for entry in capture.root.findall(ATOM + "entry"):
            for record in effects_in_entry(entry):
                if record.get("Type", "").casefold() == "coming into force":
                    observations.append(effect_record(record, AS_OF))
    return observations


def whole_act_appointments(sources: OfficialSources, act: str, title: str, orders: list[dict]) -> list[dict]:
    title = re.escape(clean(title).split(" / ", 1)[0])
    full = re.compile(rf"^(?:The )?{title} comes into (?:force|operation) on (?P<day>{DAY})[.]?$", re.I)
    remainder = re.compile(rf"^(?P<day>{DAY}) is the appointed day for the coming into (?:force|operation) of "
                           rf"(?:the )?{title}, so far as not already in force[.]?$", re.I)
    result = []
    for order in orders:
        if order.get("parent") != act or not order.get("made"):
            continue
        for clause in order.get("unresolved", ()):
            wording = clause.get("wording", "")
            if not isinstance(wording, str):
                continue
            words = clean(wording)
            match = full.fullmatch(words) or remainder.fullmatch(words)
            if match is None:
                continue
            requested = order.get("dated_order_xml", order["order_xml"])
            capture = sources.read(requested["url"])
            if capture.digest != requested["sha256"]:
                raise ValueError(f"Order evidence changed at {capture.url}")
            _, parents = enabling_sources(capture)
            origin = clean(" ".join(source_words(capture, order["item"])[clause["clause"]]))
            day, = printed_date(match["day"])
            if act not in parents or origin != words or day < order["made"]:
                raise ValueError(f"The whole Act appointment needs source review at {capture.url}")
            result.append({"item": order["item"], "clause": clause["clause"], "day": day,
                           "scope": "the Act so far as not already in force" if remainder.fullmatch(words) else "the Act",
                           "authority": requested, "made": order["made"], "wording": origin})
    return result


def welsh_timing_evidence(wording: str, rule: dict) -> str:
    lower = wording.casefold()
    if rule["timing"] == "namedDay":
        day = date.fromisoformat(rule["value"])
        month = "|".join(WELSH_MONTHS[day.month - 1])
        if re.search(rf"\b{day.day}\s+(?:o\s+fis\s+)?(?:{month})\s+{day.year}\b", wording, re.I):
            return "stated_calendar_day"
    if rule["timing"] == "daysFromAssent" and rule["value"] == 1:
        if "cydsyniad brenhinol" in lower and ("drannoeth" in lower or "y diwrnod ar ôl" in lower):
            return "day_after_royal_assent"
    if rule["timing"] == "monthsFromAssent" and "cydsyniad brenhinol" in lower:
        numerals = ("2", "dau", "ddau") if rule["value"] == 2 else (str(rule["value"]),)
        if re.search(rf"\b(?:{'|'.join(numerals)})\s+(?:o\s+)?[mf]is(?:oedd)?\b", lower):
            return "calendar_months_from_royal_assent"
    if rule["timing"] == "byAppointment" and "bennir" in lower and "weinidogion cymru" in lower:
        return "appointment_by_welsh_ministers"
    return "corresponding_clause"


def welsh_counterpart(sources: OfficialSources, request: dict, row: dict) -> dict:
    capture = sources.read(request["request"])
    if capture.digest != request["sha256"] or read_assent(capture)["day"] != row["assent"]["day"]:
        raise ValueError(f"Welsh source receipt or assent day differs at {capture.url}")
    words = source_words(capture, row["act"])
    evidence = []
    for r in row["readings"]:
        path = r["clause"]
        if path not in words:
            evidence.append({"clause": path, "evidence": "corresponding_clause_unavailable"})
            continue
        wording = clean(" ".join(words[path]))
        evidence.append({"clause": path, "evidence": welsh_timing_evidence(wording, r["rule"]), "wording": wording})
    return {"url": capture.url, "sha256": capture.digest, "readings": evidence}


def reconcile(output: Path, receipt: dict | None = None):
    roster = json.loads(ROSTER.read_bytes())
    original_rows = (receipt["original_intake"] if receipt else json.loads((WORK / "originals.json").read_bytes()))
    originals = {row["act"]: row for row in original_rows}
    if receipt is not None:
        feeds, recoveries = receipt["feed_intake"], receipt["feed_recoveries"]
    else:
        feeds = json.loads((WORK / "effect-feeds.json").read_bytes())["feeds"]
        correction_path = WORK / "effect-uri-corrections.json"
        recoveries = json.loads(correction_path.read_bytes()) if correction_path.is_file() else []
    by_affected = {row["path"].removeprefix("/changes/affected/").removesuffix("/data.feed"): row for row in feeds}
    for row in recoveries:
        act = row["path"].removeprefix("/changes/affected/").removesuffix("/data.feed")
        if row["complete"] or row["unique_entries"] > by_affected[act]["unique_entries"]:
            by_affected[act] = row
    orders = json.loads(ORDERS.read_bytes())["orders"]
    sources = OfficialSources(CACHE / "official", offline=True)
    welsh = {request["act"]: request for request in roster["requests"] if request["requested_language"] == "cy"}
    output.parent.mkdir(parents=True, exist_ok=True)
    rows, proofs = [], []
    for request in roster["requests"]:
        if request["requested_language"] != "en":
            continue
        act = request["act"]
        series, _, chapter = act.split("/")
        maker = MAKER[series]
        numbers = AUTHORITY_SECTIONS[series][int(chapter) - 1]
        current = sources.read(request["request"])
        if current.digest != request["sha256"]:
            raise ValueError(f"The dated or original source changed at {current.url}")
        original = original_capture(sources, request, originals.get(act))
        info = document_record(original.root, AS_OF)
        if info["act"] != act or info["scope"] not in WHOLE_SCOPES:
            raise ValueError(f"The authority is not a whole Act at {original.url}")
        assent = read_assent(original)
        source_text = selected_clauses(act, source_words(original, act), numbers)
        dated_text = selected_clauses(act, source_words(current, act), numbers)
        index = provisions(original)
        readings = []
        for path, wording in source_text.items():
            for r in reviewed_rules(act, path, wording, source_text):
                outcome = expected_day(maker, assent["day"], r)
                readings.append({"clause": path, "rule": asdict(r), "outcome": outcome,
                                 "scope": reading_scope(path, wording, source_text, index)})
                proofs.append((maker, assent["day"], r, outcome))
        if not numbers or act in DEFAULT_WITH_EXCEPTIONS:
            r = Rule("commencement", "statutoryDefault")
            outcome = expected_day(maker, assent["day"], r)
            readings.append({"clause": None, "rule": asdict(r), "outcome": outcome,
                             "scope": {"kind": "defaultSubjectToSpecificProvision" if numbers else "wholeAct"}})
            proofs.append((maker, assent["day"], r, outcome))
        if not readings:
            raise ValueError(f"No commencement reading for {act}")
        feed = by_affected.get(act)
        whole_appointments = whole_act_appointments(sources, act, request["catalogue_title"], orders)
        for appointment in whole_appointments:
            r = Rule("commencement", "namedDay", appointment["day"])
            proofs.append((maker, assent["day"], r, expected_day(maker, assent["day"], r)))
        row = {"act": act, "title": request["catalogue_title"], "maker": maker, "assent": assent,
                     "authority": {"url": original.url, "sha256": original.digest, "edition": info["edition_kind"]},
                     "at_audit_date": {"url": current.url, "sha256": current.digest, "same_authority_text": source_text == dated_text},
                     "authority_text": source_text, "current_authority_differences": {p: w for p, w in dated_text.items()
                                                                                     if source_text.get(p) != w},
                     "readings": readings, "publisher_commencements": effect_evidence(sources, feed) if feed else [],
                     "changes_feed_complete": bool(feed and feed["complete"]),
                     "whole_act_appointments": whole_appointments,
                     "catalogued_appointments": sum(len(order.get("appointments", [])) for order in orders
                                                    if order.get("parent") == act),
                     "catalogued_orders": [order["item"] for order in orders if order.get("parent") == act]}
        if act in welsh:
            row["welsh_edition"] = welsh_counterpart(sources, welsh[act], row)
        rows.append(row)
    expected = {f"{series}/2026/{chapter}" for series, values in AUTHORITY_SECTIONS.items()
                for chapter in range(1, len(values) + 1)}
    if len(rows) != len(expected) or {row["act"] for row in rows} != expected:
        raise ValueError("The 2026 primary Act catalogue changed")

    with TemporaryDirectory(prefix="primary-", dir=output.parent) as temp:
        stage = Path(temp)
        witnesses = prove(proofs, stage)
        worked_cases = prove_worked_cases(rows, stage)
        result = {"as_of": str(AS_OF), "roster_sha256": digest(ROSTER), "appointments_sha256": digest(ORDERS),
                  "original_intake": original_rows, "feed_intake": feeds, "feed_recoveries": recoveries,
                  "observed_session_end": SESSION_END, "acts": rows,
                  "counts": dict(Counter(outcome[0] for _, _, _, outcome in proofs)), "proofs": witnesses,
                  "worked_cases": worked_cases,
                  "legal_in_force_denominator": None}
        if receipt is not None and json.loads(json.dumps(result)) != receipt:
            raise ValueError("Replay differs from the checked commencement ledger")
        json_file(stage / "commencements.json", result)
        output.mkdir(exist_ok=True)
        for item in stage.iterdir():
            item.replace(output / item.name)
    return result


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    receipt = json.loads(args.expect.read_bytes()) if args.expect else None
    result = reconcile(args.output, receipt)
    print(f"Lean checked {sum(result['counts'].values())} readings in {len(result['acts'])} 2026 Acts and Measures", flush=True)


if __name__ == "__main__":
    main()
