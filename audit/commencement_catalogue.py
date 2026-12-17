"""Read provision appointments from the captured 2026 commencement orders."""

import argparse
import json
import re
import subprocess
import unicodedata
from collections import Counter, defaultdict
from datetime import date, datetime, timedelta
from pathlib import Path
from tempfile import TemporaryDirectory
from xml.etree import ElementTree as ET

from .appointment_inventory import NAME
from .appointment_territory import (
    GEOGRAPHICAL,
    apply_territory_rules,
    intersection,
    order_extent as order_extent,
    parse_areas,
    read_territory_rules,
)
from .appointed_commencement import CHAIN, NUMBER, SEPARATOR, SUFFIX, ProvisionIndex
from .bulk import json_file
from .bulk_inputs import digest
from .clml import HTML, plain, read_document
from .clml_bulk import item_id
from .instrument_date_audit import official_evidence, verified_making_day
from .instrument_dates import DAY, TIME
from .primary_scope import PRIMARY, printed_date
from .published_inventory import AS_OF, OUTPUT as CATALOGUE
from .recovered_appointments import (
    OUTPUT as RECOVERED_OUTPUT, POWER_START, REMAINDER, Order, Timing, citation_and_qualifier,
    condition, power_start, provisions, require, specification, text,
)
from .sources import CACHE, LEG, Capture, OfficialSources, identifier

OUTPUT = Path("results/2026-12-11/commencement-catalogue")
AMENDMENTS = OUTPUT / "amendments.json"
REPLACEMENTS = OUTPUT / "replacement-orders.json"
WELSH_REGISTRATION = OUTPUT / "welsh-registration.json"
SCOTTISH_LEGAL_SERVICES = OUTPUT / "scottish-legal-services.json"
WELSH_EDUCATION_SCOPE = OUTPUT / "welsh-education-scope.json"
WELSH_EDUCATION_PERIODS = OUTPUT / "welsh-education-periods.json"
EMPLOYMENT_LEAVE = OUTPUT / "employment-leave.json"
EMPLOYMENT_ENFORCEMENT = OUTPUT / "employment-enforcement.json"
EMPLOYMENT_SICK_PAY = OUTPUT / "employment-sick-pay.json"
EMPLOYMENT_RECOGNITION = OUTPUT / "employment-recognition.json"
EMPLOYMENT_DISMISSAL = OUTPUT / "employment-dismissal.json"
VICTIMS_COMMENCEMENT = OUTPUT / "victims-commencement.json"
SCOTTISH_EDUCATION = OUTPUT / "scottish-education.json"
SCOTTISH_TERTIARY = OUTPUT / "scottish-tertiary.json"
SCOTTISH_TRUSTS = OUTPUT / "scottish-trusts.json"
MODELED_TRANSITIONS = {
    EMPLOYMENT_SICK_PAY: "UKLaw.Legislation.EmploymentSickPay",
    EMPLOYMENT_RECOGNITION: "UKLaw.Legislation.EmploymentRecognition",
    EMPLOYMENT_DISMISSAL: "UKLaw.Legislation.EmploymentDismissal",
    VICTIMS_COMMENCEMENT: "UKLaw.Legislation.ScottishVictimNotification",
    SCOTTISH_EDUCATION: "UKLaw.Legislation.ScottishEducation",
    SCOTTISH_TERTIARY: "UKLaw.Legislation.ScottishTertiary",
    SCOTTISH_TRUSTS: "UKLaw.Legislation.ScottishTrusts",
}
INDEXED_CHANGES = OUTPUT / "indexed-changes.json"
INDEX_COMPARISON = OUTPUT / "indexed-changes-official.json"
START = re.compile(r"\b(?:shall )?comes? into (?:force|operation)\b", re.I)
APPOINTING = re.compile(r"\b(?:(?:day|days) appointed|coming into (?:force|operation))\b", re.I)
GROUP = re.compile(r"^the following (?:provisions|sections) of (?P<owner>.+?)(?: also)?\s*$", re.I)
SCHEDULE_GROUP = re.compile(rf"^the following provisions in (?P<schedule>schedule {NUMBER}) (?:of|to) (?P<owner>.+?)\s*$", re.I)
APPOINTED_DAY = re.compile(rf"^(?P<day>{DAY}) is the (?:day appointed|appointed day) for the coming into (?:force|operation)"
                           rf"(?P<remainder>, so far as not already in force,)? of (?P<target>.+)$", re.I)
APPOINTED_REVERSE = re.compile(rf"^(?:the appointed day|the day appointed) for the coming into (?:force|operation) "
                               rf"of (?P<target>.+) is (?P<day>{DAY})[.—]?$", re.I)
APPOINTED_IN_TABLE = re.compile(r"^(?:the appointed day|the day appointed) for the coming into (?:force|operation) "
                                r"of (?P<target>.+) is specified in column 3 of that table\.$", re.I)
APPOINTING_PREFIX = re.compile(rf"^(?:(?:the appointed day|the day appointed|the day after)\b|{DAY}\b)", re.I)
APPOINTED_RELATIVE = re.compile(r"^the day after (?:the day on which )?(?:it|this Order|these Regulations) (?:is|are) made "
                                r"is the appointed day for the coming into (?:force|operation) of (?P<target>.+)$", re.I)
SIBLING_LIST = re.compile(r"^the provisions of (?P<owner>.+?) (?:which are )?"
                          r"specified in paragraph \((?P<number>[1-9][0-9]*)\)\.?$|"
                          r"^the provisions of (?P<owner_referred>.+?) referred to in paragraph \((?P<referred>[1-9][0-9]*)\)\.?$", re.I)
SCHEDULE_TABLE = re.compile(r"^the provisions of (?P<owner>.+?) specified in column 1 of the table in "
                            r"(?:(?:Part (?P<part>[1-9][0-9]*) of )?the schedule|schedule (?P<schedule>[1-9][0-9]*))"
                            r"(?: of these Regulations)?"
                            r"(?: \(the subject matter of which is (?:described|specified) in (?:the corresponding entry in )?column 2 of that table\))?\.?$", re.I)
SCHEDULE_COLUMN_SCOPE = re.compile(rf"^schedule\s+(?P<number>{NUMBER})(?:\s*,\s*|\s+)(?P<scope>(?:parts?|paragraphs?)\s+.+)$", re.I)
PART_PARAGRAPHS = re.compile(rf"^part\s+(?P<part>{NUMBER})(?:\s*,\s*|\s+)(?P<paragraphs>paragraphs?\s+.+)$", re.I)
WHOLE_SCHEDULE_PARTS = re.compile(rf"^parts?\s+(?P<numbers>{NUMBER}(?:(?:\s*,\s*(?:and\s+)?|\s+and\s+){NUMBER})*)$", re.I)
CHAPTER_COLUMN = re.compile(rf"^chapter (?P<chapter>{NUMBER}) of part (?P<part>{NUMBER}) \((?P<sections>sections? {CHAIN})\)(?P<scope>.*)$", re.I)
SECTION_EXCEPTIONS = re.compile(rf"^(?P<section>section {NUMBER}) except (?P<exceptions>(?:{SUFFIX})+(?:{SEPARATOR}(?:{SUFFIX})+)*)$", re.I)
FOLLOWING_PARAGRAPHS = re.compile(r"^the provisions of (?P<owner>.+?) specified in the following paragraphs(?: of this regulation)?$", re.I)
FOLLOWING_PART = re.compile(rf"^the provisions of (?P<division>Part {NUMBER}) of (?P<owner>.+?) specified in "
                            r"the following paragraphs(?: of this regulation)?$", re.I)
INTERPRETATION_PARAGRAPH = re.compile(r"^in this (?:regulation|article)[—– ,]+[‘“\"]", re.I)
LIST_MEMBER = re.compile(r"[a-z][a-z0-9]*\Z")
LIST_HEADER = re.compile(r"^(?P<heading>.+?)[—–]-?$")
LIST_CONTAINER = re.compile(r"^(?:in|the following provisions of) (?=(?:section|schedule|part|paragraph)\s)", re.I)
CONTAINER_CITATION = re.compile(rf"(?:section {NUMBER}|schedule {NUMBER}|part {NUMBER}(?: of schedule {NUMBER})?|"
                                rf"paragraph {NUMBER} of (?:schedule {NUMBER}|the schedule))", re.I)
RELATIVE = re.compile(r"^on (?:the day after (?:the day on which )?)?"
                      r"(?:these (?:Regulations|Rules)|this Order|it|they) (?:are|is) made\b", re.I)
DEFINED_DAY_USE = re.compile(r"^on (?:the )?([\w ]+?)(?=\s+for |\s+so far |\s+only |\s+except |[—.,;]|$)", re.I)
DEFINED_DAY = re.compile(rf"^[‘“\"](?:the )?(?P<name>[\w ]+)[’”\"] means (?P<day>{DAY})[.;]?$", re.I)
DATE = re.compile(rf"^on (?P<day>{DAY})(?![0-9A-Za-z])", re.I)
CLOCK_FIRST = re.compile(rf"^at (?P<clock>{TIME}) on (?P<day>{DAY})(?![0-9A-Za-z])", re.I)
CLOCK = re.compile(rf"^at (?P<clock>{TIME})(?![0-9A-Za-z])", re.I)
RESTRICTED_REMAINDER = re.compile(r"^(?:in )?so far as (?:it is |they are |the (?:section|Act) is )?not already (?:commenced|in force)$", re.I)
REMAINDER_START = re.compile(RESTRICTED_REMAINDER.pattern.removesuffix("$") + r"(?=[\s,]|$)", re.I)
LOCAL_SCHEDULE = re.compile(rf"^in schedule (?P<number>{NUMBER})(?: to (?P<owner>.+))?[—–]$", re.I)
RELATIVE_LIST_START = re.compile(r"^(?:subsections?|paragraphs?|sub-?paragraphs?)\b", re.I)
PURPOSE_ACTOR = re.compile(r"for the purposes? of [A-Z]{2,}")
LISTED_EXTENT = "to the extent specified in relation to each such provision"
LINKED_TRANSITION = re.compile(
    r"^subject to the (?P<kind>modifications?|transitional provisions?|savings|saving provisions?) "
    r"in paragraphs? (?P<refs>\([1-9][0-9]*\)(?:(?:,\s*|\s+and\s+|\s+to\s+)\([1-9][0-9]*\))*)"
    r"(?: which appl(?:y|ies) during the period .+)?$",
    re.I,
)
LINKED_EXTENT = re.compile(
    rf"^(?:(?:to the extent(?: that)?|(?:in )?so far as) (?:it|they) relate[s]? to|in relation to) the provisions?"
    rf"(?: of (?P<division>schedule {NUMBER})(?: to (?P<owner>.+?))?)? (?:specified|listed) in "
    r"(?:sub-?)?paragraphs? (?P<refs>\([a-z0-9]+\)(?:(?:,\s*|\s+and\s+|\s+to\s+)\([a-z0-9]+\))*)"
    r"(?P<root> of this (?:regulation|article))?$",
    re.I,
)
PURPOSE_HEADING = re.compile(rf"^(?P<purpose>for the purposes? of .+? under )(?P<citation>part {NUMBER} of schedule {NUMBER}) "
                             r"to (?P<owner>.+?) \((?P<heading>.+)\)$", re.I)
LEADING_TERRITORIAL_SCOPE = re.compile(r"^(?:in )?so far as (?:it|they) extend(?:s)? to (?P<areas>.+?),\s+(?P<subject>.+)$", re.I)
TRAILING_TERRITORIAL_SCOPE = re.compile(r",?\s+(?:(?:in )?so far )?as (?:it|they) extend(?:s)? to (?P<areas>.+)$", re.I)
TERRITORY_BEFORE_DATE = re.compile(r"^in (?P<areas>.+?)\s+(?P<timing>on\s+.+)$", re.I)
EXCLUDED_SUBPARAGRAPH = re.compile(r"^except paragraph (\([a-z0-9]+\)) of subsection (\([0-9]+\))$", re.I)
DOES_NOT_START = re.compile(r"\b(?:does|do|shall) not\s*$", re.I)
SUBJECT_TO_SAVINGS = re.compile(r"^subject to (?:the )?(?:transitional(?: and saving)?|saving) provisions "
                                r"(?:in|contained in) (?:regulations?|articles?|schedules?)\b.+$", re.I)
OWNER_ALIAS = re.compile(r"^(?:In (?:these (?:Regulations|Rules)|this Order),?\s+)?"
                         r"[‘“\"](?P<alias>[^’”\"]+)[’”\"](?: \([^)]*\))? means (?:the )?(?P<title>.*?)[;.]?$", re.I)


def identifiers(uri: str) -> str | None:
    path = identifier(uri).split("/")
    for length in (4, 3):
        candidate = "/".join(path[:length])
        if item_id(candidate):
            return candidate
    return None


def enabling_sources(capture: Capture) -> tuple[str, list[str]]:
    intro = capture.root.find(f"./{LEG}Secondary/{LEG}SecondaryPrelims/{LEG}SecondaryPreamble")
    if intro is None:
        return "", []
    words = text(intro)
    if re.search(r"\b(?:in exercise of|under the powers? (?:conferred|given))\b", words, re.I) is None:
        return words, []
    refs = {p.get("Ref") for p in intro.iter(LEG + "FootnoteRef")}
    footnotes = [p for p in capture.root.iter(LEG + "Footnote") if p.get("id") in refs]
    targets = {target for node in [intro, *footnotes] for mention in node.iter(LEG + "Citation")
               if (target := identifiers(mention.get("URI", "")))}
    targets.discard(identifier(capture.root.get("IdURI", "")))
    return words, sorted(targets)


def parent_title(capture: Capture) -> str:
    element = capture.root.find(".//{http://purl.org/dc/elements/1.1/}title")
    if element is None:
        raise ValueError(f"Missing Act title at {capture.url}")
    return text(element).split(" / ", 1)[0].removeprefix("The ")


def cited_parent(item_title: str, candidates: list[str], titles: dict[str, str], preamble: str,
                 operative_words: str) -> str | None:
    parents = [item for item in candidates if item.partition("/")[0] in PRIMARY]
    if len(parents) == 1:
        return parents[0]
    if not parents and len(candidates) == 1 and candidates[0].partition("/")[0] in {"uksi", "ssi", "wsi", "nisr"}:
        return candidates[0]
    title_part = re.split(r"\s+\(Commencement\b", item_title, maxsplit=1, flags=re.I)[0]
    exact = [item for item in parents if item in titles and normalize(title_part) == normalize(titles[item])]
    if not exact:
        exact = [item for item in parents if item in titles and normalize(titles[item]) in normalize(preamble)]
    if not exact:
        exact = [item for item in parents if item in titles and normalize(titles[item]) in normalize(operative_words)]
    return exact[0] if len(exact) == 1 else None


def normalize(value: str) -> str:
    value = unicodedata.normalize("NFKC", value).translate({0x200B: None, 0x200D: None, 0x00AD: None, 0x2019: "'"})
    return plain(value).strip(" —–,.;").casefold().removeprefix("the ")


def shortened(words: str) -> str:
    return words.strip(" —–,;.")


def split_remainder(words: str) -> tuple[str, bool]:
    base, separator, last = words.strip(" ,").rpartition(",")
    if separator and (last.strip().lower() in REMAINDER or RESTRICTED_REMAINDER.fullmatch(last.strip())):
        return base.strip(), True
    return words.strip(" ,"), False


def dates_at_start(words: str, path: str, made, defined: dict) -> tuple[Timing, str, str]:
    words = shortened(words)
    if match := (CLOCK_FIRST.match(words) or DATE.match(words)):
        days = printed_date(match["day"])
        require(len(days) == 1, f"Invalid calendar day in {words!r}")
        tail = shortened(words[match.end():])
        clock = match.groupdict().get("clock") or ""
        if not clock and (after := CLOCK.match(tail)):
            clock, tail = after["clock"], shortened(tail[after.end():])
        return Timing(days[0], "namedDay", path), tail, clock
    if match := RELATIVE.match(words):
        require("day after" in match[0].lower(), f"An appointment on making needs its own instant: {words!r}")
        return Timing((made + timedelta(days=1)).isoformat(), "dayAfterMaking", path), shortened(words[match.end():]), ""
    if match := DEFINED_DAY_USE.match(words):
        if values := defined.get(normalize(match[1])):
            require(len(values) == 1, f"Ambiguous defined day in {words!r}")
            day, date_path = values[0]
            return Timing(day, "namedDay", date_path), shortened(words[match.end():]), ""
    raise ValueError(f"Unsupported commencement timing {words!r}")


def clock_seconds(words: str) -> dict | None:
    # A bare midnight reference may need evidence of which midnight is meant.
    value = words.lower().strip()
    if value == "noon":
        return {"format": "hours24", "hour": 12, "minute": 0, "seconds": 43200}
    if value == "midnight":
        return None
    if match := re.fullmatch(r"(\d{1,2})(?:[.:](\d{2}))?\s*([ap])\.?m\.?", value):
        hour, minute, meridiem = int(match[1]), int(match[2] or 0), match[3] + "m"
        parsed = datetime.strptime(f"{hour}:{minute:02}{meridiem}", "%I:%M%p").time()
        return {"format": meridiem, "hour": hour, "minute": minute, "seconds": parsed.hour * 3600 + parsed.minute * 60}
    if match := re.fullmatch(r"(\d\d)(\d\d)\s+hours", value):
        parsed = datetime.strptime(match[1] + match[2], "%H%M").time()
        return {"format": "hours24", "hour": parsed.hour, "minute": parsed.minute,
                "seconds": parsed.hour * 3600 + parsed.minute * 60}
    return None


def qualifiers(words: str, path: str) -> tuple[list[dict], tuple[str, ...] | None, bool]:
    words = shortened(words)
    lower = words.lower()
    if not lower or lower == "and":
        return [], None, False
    if lower in REMAINDER or RESTRICTED_REMAINDER.fullmatch(lower):
        return [], None, True
    if match := REMAINDER_START.match(words):
        following = re.sub(r"^and\s+", "", shortened(words[match.end():]), flags=re.I)
        if relates := re.fullmatch(r"relates to (.+)", following, re.I):
            following = f"in so far as it relates to {relates[1]}"
        requirements, areas, _ = qualifiers(following, path)
        return requirements, areas, True
    if SUBJECT_TO_SAVINGS.fullmatch(words):
        return [condition(words, path)], None, False
    if exception := re.fullmatch(r"for all purposes (?:except|other than|with the exception of) (.+)", words, re.I):
        return [condition(exception[1], path, holds=False)], None, False
    if exception := re.fullmatch(r"except (in so far as it relates to .+)", words, re.I):
        return [condition(exception[1], path, holds=False)], None, False
    if match := re.fullmatch(r"(?:in )?so far as (?:it|they) extend(?:s)? to (.+)", lower):
        return [], parse_areas(match[1]), False
    if lower.startswith("in ") and GEOGRAPHICAL.match(lower[3:]):
        return [], parse_areas(lower[3:].removesuffix(" only")), False
    if re.match(r"^(?:only\s+)?(?:for the purposes? of|(?:in )?so far as|to the extent(?: that| which| necessary|(?= (?:it|they)\b))|in respect of|in relation to)\s+", lower):
        require(not re.search(r"\b(?:except|subject to|not already|all other purposes|in paragraph \()\b|[—:]$", lower),
                f"Compound qualification needs review: {words!r}")
        return [condition(words, path)], None, False
    raise ValueError(f"Unsupported scope wording {words!r}")


def schedule_column_citations(value: str, index: ProvisionIndex) -> list[str] | None:
    """Resolve a named schedule's selected parts and the paragraphs within them."""
    if not (match := SCHEDULE_COLUMN_SCOPE.fullmatch(shortened(value))):
        return None
    name = f"schedule {match['number']}"
    scope = match["scope"]
    if re.match(r"^paragraphs?\b", scope, re.I):
        cite = f"{scope} of {name}"
        index.resolve(cite)
        return [cite]
    citations = []
    for group in re.split(r",?\s+and\s+(?=part\s)", scope, flags=re.I):
        if part := PART_PARAGRAPHS.fullmatch(group):
            parent = index.resolve(f"part {part['part']} of {name}")
            cite = f"{part['paragraphs']} of {name}"
            targets = index.resolve(cite)
            require(all(any(target == member or target.startswith(member + "/") for member in parent[1:]) for target in targets),
                    f"The paragraph is outside Part {part['part']} of {name}")
            citations.append(cite)
        elif whole := WHOLE_SCHEDULE_PARTS.fullmatch(group):
            for number in re.findall(NUMBER, whole["numbers"]):
                cite = f"part {number} of {name}"
                index.resolve(cite)
                citations.append(cite)
        else:
            raise ValueError(f"Unsupported schedule part scope {group!r}")
    return citations


def chapter_column(value: str, index: ProvisionIndex) -> tuple[str, str] | None:
    if not (match := CHAPTER_COLUMN.fullmatch(shortened(value))):
        return None
    key = f"part/{match['part']}/chapter/{match['chapter']}"
    require(index.chapters.get(key) == index.resolve(match["sections"]), f"The stated section range differs from {key}")
    return match["sections"], shortened(match["scope"])


def coronavirus_mental_health_scope(order: Order, stages: list[dict]) -> list[dict]:
    act = "ukpga/2020/7"
    welsh = order.item == "wsi/2020/366"
    division, territory, limit = ("4", "wales", "applies in relation to Wales") if welsh else (
        "8", "northernIreland", "so far as it extends to Northern Ireland")
    parent = source_words(order.parent, act)
    authority = f"section/87/{division}"
    require(f"section 87({division}) of the Coronavirus Act 2020" in order.authority_words
            and limit in " ".join(parent[authority]), "The Coronavirus Act territorial power differs")
    require(all(stage["territories"] in (None, (territory,)) for stage in stages), "The appointment has a different extent")
    scoped = [{**stage, "territories": (territory,), "territorial_authority": f"{act}/{authority}"} for stage in stages]
    if welsh:
        require(all(phrase in " ".join(parent[f"section/10/{number}"]) for number, phrase in (
            (2, "Mental Health (Care and Treatment) (Scotland) Act 2003"),
            (3, "Mental Health (Northern Ireland) Order 1986"), (4, "Mental Capacity Act (Northern Ireland) 2016"),
        )), "The mental-health provisions applying outside Wales differ")
        section, = (stage for stage in scoped if stage["clause"] == "regulation/2/a")
        require(section["included"] == ["section/10"] and not section["excluded"], "The Welsh section 10 scope differs")
        section["excluded"] = ["section/10/2", "section/10/3", "section/10/4"]
    return scoped


def read_appointments(order: Order, title: str) -> tuple[list[dict], list[dict]]:
    results, unresolved = [], []
    words = order.words
    aliases = {normalize(title)}
    order_title = re.split(r"\s+\(Commencement\b", parent_title(order.capture), maxsplit=1, flags=re.I)[0]
    if normalize(order_title) == normalize(title):
        # An unqualified reference to the Act is tied to the same parent by
        # both the instrument title and its cited enabling power.
        aliases.add("act")
    defined: dict[str, list[tuple[str, str]]] = defaultdict(list)
    for path, passages in words.items():
        for wording in passages:
            if (alias := OWNER_ALIAS.fullmatch(wording)) and normalize(alias["title"]) == normalize(title):
                aliases.add(normalize(alias["alias"]))
            if (definition := DEFINED_DAY.fullmatch(wording)) and len(day := printed_date(definition["day"])) == 1:
                defined[normalize(definition["name"])].append((day[0], path))
    has_part_extent = any(re.search(r"\b(?:this part|part \d+)\b.*\bextends?\b", " ".join(blocks), re.I)
                          for blocks in words.values())
    try:
        territory_rules = read_territory_rules(words, provisions(order.capture).parts if has_part_extent else None)
    except ValueError as exc:
        raise ValueError(f"Unresolved extent at {order.item}: {exc}") from exc
    used_as_context = set()
    stated_territory = {}

    def owner_matches(value: str) -> bool:
        value = normalize(value)
        if value in aliases:
            return True
        for alias in aliases:
            if value.startswith(alias + " (") and value.endswith(")"):
                # The caption may follow the Act name. Unbalanced brackets or
                # qualifying words need their own operative reading.
                caption = value[len(alias) + 2:-1]
                depth = 0
                for char in caption:
                    depth += int(char == "(") - int(char == ")")
                    if depth < 0:
                        break
                else:
                    if depth == 0 and not re.search(r"\b(?:except|subject to|so far as|only for)\b", caption):
                        return True
        return False

    def named_clauses(prefix: str, refs: str, path: str) -> list[str]:
        available = [p for p in words if p.rpartition("/")[0] == prefix]
        parts = re.split(r"(,\s*|\s+and\s+|\s+to\s+)", refs)
        paths = []
        for separator, token in zip(("", *parts[1::2]), parts[::2], strict=True):
            locus = f"{prefix}/{token.strip('()')}"
            require(locus in available and locus != path, f"Unresolved linked paragraph {token} at {path}")
            if separator.strip() == "to":
                start = available.index(paths[-1])
                stop = available.index(locus)
                require(start < stop, "The linked paragraph range is reversed")
                paths.extend(available[start+1:stop+1])
            else:
                paths.append(locus)
        return paths

    def qualified_scope(scope: str, path: str) -> tuple[list[dict], tuple[str, ...] | None, bool]:
        try:
            return qualifiers(scope, path)
        except ValueError:
            remainder_prefix, remainder = removes_remainder_prefix(scope)
            if match := LINKED_EXTENT.fullmatch(shortened(remainder_prefix)):
                prefix = "/".join(path.split("/")[:2]) if match["root"] else path.rpartition("/")[0]
                linked = named_clauses(prefix, match["refs"], path)
                if match["division"]:
                    require(not match["owner"] or owner_matches(match["owner"]), "The linked Schedule has an unresolved owner")
                    require(all(order.at(p).casefold().startswith("in " + match["division"].casefold()) for p in linked),
                            "The linked clauses refer to another Schedule")
                return [condition(shortened(remainder_prefix), path, *linked)], None, remainder
            if match := PURPOSE_HEADING.fullmatch(shortened(scope)):
                require(owner_matches(match["owner"]) and order.index.has_heading(match["citation"], match["heading"]),
                        "The qualification's parenthetical text needs review")
                return [condition(shortened(scope), path)], None, False
            raise

    def row(path, citations, timing, leaf_scope="", shared_scope="", remainder=False, source_clause=None, clock="",
            ancestors=(), explicit_exclusions=()):
        exclusions = list(explicit_exclusions)
        if exception := EXCLUDED_SUBPARAGRAPH.fullmatch(shortened(leaf_scope)):
            require(len(citations) == 1 and re.fullmatch(rf"section {NUMBER}", citations[0], re.I) is not None,
                    "The excluded paragraph needs a single parent section")
            exclusions.extend(order.index.resolve(citations[0] + exception[2] + exception[1]))
            leaf_scope = ""
        qualifications = [(source_clause or timing.clause, shared_scope), *ancestors, (path, leaf_scope)]
        parsed = [qualified_scope(scope, clause) for clause, scope in qualifications]
        requirements = [condition for conditions, _, _ in parsed for condition in conditions]
        require(timing.day >= order.made.isoformat(), "The appointment day precedes making")
        scope = intersection(stated_territory.get(source_clause or timing.clause), *(scope for _, scope, _ in parsed))
        output = order.appointment(path, timing, citations, requirements, scope,
                                   exclusions=exclusions, remainder=remainder or any(end for _, _, end in parsed))
        paths = {timing.clause, *(p for p, _ in qualifications), *(p for r in requirements for p in r["clauses"])}
        output["wording"] = {p: order.at(p) for p in sorted(paths) if p in words}
        if clock:
            output["stated_clock_time"] = clock
            output["clock_reading"] = clock_seconds(clock)
        return output

    def citations_at(value: str, container: str = "") -> tuple[list[str], str]:
        # A list entry can refer to a section together with a schedule.
        citations = []
        while value:
            citation, extra = citation_and_qualifier(value, container, order.index)
            citations.append(citation)
            if not re.match(r"^and\s+(?:sections?|schedules?|parts?|articles?|regulations?|rules?)\b", extra, flags=re.I):
                return citations, extra
            value = extra[4:]
        raise ValueError("An empty list cannot appoint a provision")

    def removes_remainder_prefix(value: str) -> tuple[str, bool]:
        cleaned = shortened(value)
        if match := REMAINDER_START.match(cleaned):
            return shortened(cleaned[match.end():]), True
        return value, False

    def transition_clauses(path: str, refs: str) -> list[str]:
        return named_clauses("/".join(path.split("/")[:2]), refs, path)

    def local_scope(path: str) -> str:
        parent = path.rsplit("/", 1)[0]
        group = LOCAL_SCHEDULE.fullmatch(" ".join(words.get(parent, ())))
        if group and group["owner"] and owner_matches(group["owner"]):
            return f"schedule/{group['number']}"
        return ""

    def read_list(path: str, prefix: str, timing: Timing, tail: str = "", remainder: bool = False,
                  clock: str = "", following_paragraphs: bool = False, part_scope: tuple[str, ...] = (),
                  initial_scope: str = "") -> None:
        local_limit = normalize(tail) == LISTED_EXTENT
        shared_scope = "" if local_limit else tail
        def direct_members(parent: str) -> list[str]:
            return [p for p in words if p.startswith(parent + "/") and LIST_MEMBER.fullmatch(p.removeprefix(parent + "/"))]

        def contains(container: str, target: str) -> bool:
            return any(target == root or target.startswith(root + "/")
                       for root in (container, *order.index.parts.get(container, ())))

        def named_container(refs: list[str], container: str) -> str:
            require(len(refs) == 1 and CONTAINER_CITATION.fullmatch(refs[0]) is not None,
                    "Nested list does not identify a single parent division")
            root = order.index.resolve(refs[0])[0]
            require(not container or contains(container, root), "Nested list is outside its parent division")
            return root

        def checked_leaf(stage: dict, container: str) -> dict:
            if container:
                require(all(contains(container, provision) for provision in stage["included"]),
                        "Listed provision is outside its parent division")
            if part_scope:
                require(all(any(p == root or p.startswith(root + "/") for root in part_scope) for p in stage["included"]),
                        "Listed provision is outside the named Part and its linked schedules")
            return stage

        def read_purposes(child, heading, members, container, ancestors):
            refs, intro = citations_at(heading, container)
            stages = []
            for member in members:
                require(not any(p.startswith(member + "/") for p in words), "Nested purpose needs explicit scope")
                statement = re.sub(r"\s+(?:and|or)$", "", shortened(order.at(member)), flags=re.I)
                if PURPOSE_ACTOR.fullmatch(intro):
                    require(re.match(r"^(?:issuing|revising|making|preparing|publishing)\b", statement, re.I) is not None,
                            "The purpose subparagraph does not identify the actor's action")
                elif intro.lower().startswith(("for the purpose of ", "for the purposes of ")) and intro.lower().endswith(" by"):
                    require(re.match(r"^(?:[A-Z]{2,}|the Secretary of State) under sections?\b", statement) is not None,
                            "The purpose subparagraph does not identify the authorised actor")
                else:
                    require(not intro, "Nested list needs explicit scope")
                leaf_scope = " ".join(filter(None, (intro, statement)))
                require(bool(leaf_scope), "The stated purpose is missing")
                stage = row(member, refs, timing, leaf_scope, shared_scope, remainder, path, clock, (*ancestors, (child, "")))
                stages.append(checked_leaf(stage, container))
            results.extend(stages)

        def visit(child: str, container: str = "", ancestors: tuple[tuple[str, str], ...] = ()) -> None:
            value = order.at(child)
            try:
                if members := direct_members(child):
                    heading = LIST_HEADER.fullmatch(value)
                    require(heading is not None, "Nested list needs explicit scope")
                    heading = heading["heading"]
                    if group := LIST_CONTAINER.match(heading):
                        refs, extra = citations_at(heading[group.end():], container)
                        qualified_scope(extra, child)
                        root = named_container(refs, container)
                        for member in members:
                            visit(member, root, (*ancestors, (child, extra)))
                    elif heading.lower().startswith(("in so far as ", "for the purpose of ", "for the purposes of ")):
                        qualifiers(heading, child)
                        for member in members:
                            visit(member, container, (*ancestors, (child, heading)))
                    elif all(RELATIVE_LIST_START.match(order.at(member)) for member in members):
                        refs, extra = citations_at(heading, container)
                        require(not extra, "The parent division has an unresolved scope")
                        root = named_container(refs, container)
                        for member in members:
                            visit(member, root, (*ancestors, (child, "")))
                    else:
                        read_purposes(child, heading, members, container, ancestors)
                    return
                require(not any(p.startswith(child + "/") for p in words), "Nested list needs explicit scope")
                if inline := LIST_CONTAINER.match(value):
                    refs, relative = citations_at(value[inline.end():], container)
                    require(RELATIVE_LIST_START.match(relative) is not None, "A relative citation needs an identified subdivision")
                    container, value = named_container(refs, container), relative
                citations, leaf_scope = citations_at(value, container)
                if local_limit:
                    require(bool(leaf_scope), "The shared clause requires a provision-specific qualification")
                if leaf_scope and shared_scope:
                    require(leaf_scope != shared_scope, "Repeated local and shared qualification needs review")
                stage = row(child, citations, timing, leaf_scope, shared_scope, remainder, path, clock, ancestors)
                results.append(checked_leaf(stage, container))
            except ValueError as exc:
                unresolved.append({"clause": child, "reason": str(exc), "wording": order.at(child)})

        children = direct_members(prefix)
        if following_paragraphs:
            starts_after = int(path.rsplit("/", 1)[-1])
            children = [p for p in words if p.startswith(prefix + "/")
                        and (n := p.removeprefix(prefix + "/")).isdigit() and int(n) > starts_after
                        and not INTERPRETATION_PARAGRAPH.match(order.at(p))]
        require(bool(children), "No supported operative list is attached to the appointment")
        for child in children:
            visit(child, initial_scope)

    def read_table(path: str, timing: Timing | None, number: str | None, part: str | None, remainder: bool) -> None:
        tables = order.capture.root.findall(f"./{LEG}Secondary/{LEG}Schedules/{LEG}Schedule")
        main_path = f"schedule/{number}" if number else "schedule"
        if number:
            tables = [s for s in tables if identifier(s.get("IdURI", "")) == f"{order.item}/{main_path}"]
        require(len(tables) == 1, f"Could not identify the commencement table's {main_path}")
        schedule = tables[0]
        if part:
            main_path += f"/part/{part}"
            matches = [p for p in schedule.iter(LEG + "Part") if identifier(p.get("IdURI", "")) == f"{order.item}/{main_path}"]
            require(len(matches) == 1, f"Could not identify Part {part} of the schedule")
            schedule = matches[0]
        table_nodes = list(schedule.iter(HTML + "table"))
        require(len(table_nodes) == 1, "Expected one table at the appointed schedule location")
        table = table_nodes[0]
        rows = list(table.iter(HTML + "tr"))
        heading_rows = set(table.findall(f"./{HTML}thead/{HTML}tr"))
        titles = [text(x) for x in rows[0].findall(HTML + "th")] if rows else []
        date_in_row = timing is None
        required_columns = 3 if date_in_row else 2
        require(len(titles) in (required_columns, required_columns + 1)
                and all(t.lower().startswith(f"column {i}") for i, t in enumerate(titles, 1)),
                "Unsupported commencement table columns")
        if date_in_row:
            require(titles[2].casefold() == "column 3 (appointed day)", "The third column does not contain appointed days")
        purpose_clause = None
        if len(titles) > required_columns:
            parent = path.rsplit("/", 1)[0]
            qualifications = []
            for other, value in words.items():
                if other == path or other.rsplit("/", 1)[0] != parent or len(value) != 1:
                    continue
                wording = value[0].lower()
                if f"column {len(titles)} of" not in wording or not re.search(r"(?:only for that purpose|for that purpose only)", wording):
                    continue
                parts = re.search(r"\bin parts? (\d+(?:(?:,\s*(?:(?:or|and)\s+)?|\s+(?:or|and)\s+)\d+)*) of the schedule", wording)
                numbered = re.search(r"\bin schedule (\d+)\b", wording)
                if number != (numbered[1] if numbered else None):
                    continue
                if part and (not parts or part not in re.findall(r"\d+", parts[1])):
                    continue
                if not part and parts is not None:
                    continue
                qualifications.append(other)
            require(len(qualifications) == 1, "Scope of the purpose column requires review")
            purpose_clause = qualifications[0]
            used_as_context.add(purpose_clause)
        for row_number, xml_row in enumerate(rows[1:], 1):
            if xml_row in heading_rows:
                continue
            cells = [text(x) for x in xml_row.findall(HTML + "td")]
            locus = f"{main_path}/table/row/{row_number}"
            try:
                require(len(cells) == len(titles), "Unexpected number of commencement table cells")
                exclusions = ()
                if excepted := SECTION_EXCEPTIONS.fullmatch(shortened(cells[0])):
                    refs = [excepted["section"]]
                    exclusions = order.index.resolve(excepted["section"] + excepted["exceptions"])
                elif chapter := chapter_column(cells[0], order.index):
                    section_range, extra = chapter
                    require(not extra, "Scope wording in the chapter column requires review")
                    refs = [section_range]
                else:
                    refs = schedule_column_citations(cells[0], order.index)
                    if refs is None:
                        refs, extra = citations_at(cells[0])
                        require(not extra, "Scope wording in the provision column requires review")
                row_timing = timing
                if row_timing is None:
                    reading = shortened(cells[2])
                    row_days = printed_date(reading)
                    require(re.fullmatch(DAY, reading, re.I) is not None and len(row_days) == 1,
                            "The date cell needs a single stated calendar day")
                    row_timing = Timing(row_days[0], "namedDay", path)
                purpose = cells[-1] if purpose_clause else ""
                remaining = shortened(purpose).casefold() == "for all remaining purposes"
                stage = row(locus, refs, row_timing, shared_scope="" if remaining else purpose,
                            remainder=remainder or remaining, source_clause=purpose_clause or path, explicit_exclusions=exclusions)
                if remaining:
                    stage["remaining_purposes"] = True
                stage["table_cells"] = cells
                results.append(stage)
            except ValueError as exc:
                unresolved.append({"clause": locus, "reason": str(exc), "wording": cells})

    def read_named_day(path: str, match: re.Match) -> None:
        if "day" in match.groupdict():
            days = printed_date(match["day"])
            require(len(days) == 1, "Unresolved calendar appointment")
            timing = Timing(days[0], "namedDay", path)
        else:
            timing = Timing((order.made + timedelta(days=1)).isoformat(), "dayAfterMaking", path)
        target = shortened(match["target"])
        remainder = bool(match.groupdict().get("remainder"))
        if sibling := SIBLING_LIST.fullmatch(target):
            require(owner_matches(sibling["owner"] or sibling["owner_referred"]), "Sibling list's parent is unresolved")
            prefix = path.rsplit("/", 1)[0] + "/" + (sibling["number"] or sibling["referred"])
            read_list(path, prefix, timing, remainder=remainder)
            return
        if table := SCHEDULE_TABLE.fullmatch(target):
            require(owner_matches(table["owner"]), "Commencement table's parent is unresolved")
            read_table(path, timing, table["schedule"], table["part"], remainder)
            return
        if group := GROUP.fullmatch(target):
            require(owner_matches(group["owner"]), "Appointment list's parent is unresolved")
            read_list(path, path, timing, remainder=remainder)
            return
        refs, extra = citations_at(target)
        require(extra.startswith("of ") and owner_matches(extra.removeprefix("of ")),
                "Appointment does not identify a supported parent or subdivision")
        results.append(row(path, refs, timing, remainder=remainder))

    for path, paragraphs in words.items():
        wording = " ".join(paragraphs)
        begin = START.search(wording)
        if not begin:
            if APPOINTING.search(wording) and APPOINTING_PREFIX.match(wording):
                try:
                    if dated_table := APPOINTED_IN_TABLE.fullmatch(wording):
                        table = SCHEDULE_TABLE.fullmatch(shortened(dated_table["target"]))
                        require(table is not None and owner_matches(table["owner"]), "The dated table's parent is unresolved")
                        read_table(path, None, table["schedule"], table["part"], False)
                        continue
                    match = APPOINTED_DAY.fullmatch(wording) or APPOINTED_REVERSE.fullmatch(wording) or APPOINTED_RELATIVE.fullmatch(wording)
                    require(match is not None, "Appointment wording requires review")
                    read_named_day(path, match)
                except ValueError as exc:
                    unresolved.append({"clause": path, "reason": str(exc), "wording": wording})
            continue
        before, after = wording[:begin.start()].strip(), wording[begin.end():].strip()
        if DOES_NOT_START.search(before):
            unresolved.append({"clause": path, "reason": "A commencement exclusion needs its associated appointment", "wording": wording})
            continue
        if re.match(r"^(?:These (?:Regulations|Rules)|This (?:Order|instrument)|They|It)\b", before, re.I):
            continue
        try:
            if territorial := LEADING_TERRITORIAL_SCOPE.fullmatch(before):
                stated_territory[path] = parse_areas(territorial["areas"])
                before = territorial["subject"]
            if territorial := TRAILING_TERRITORIAL_SCOPE.search(before):
                stated_territory[path] = intersection(stated_territory.get(path), parse_areas(territorial["areas"]))
                before = before[:territorial.start()]
            if (territorial := TERRITORY_BEFORE_DATE.fullmatch(after)) and GEOGRAPHICAL.match(territorial["areas"]):
                stated_territory[path] = intersection(stated_territory.get(path), parse_areas(territorial["areas"]))
                after = territorial["timing"]
            base, existing_only = split_remainder(before)
            candidate, separator, right = after.lstrip(" ,").partition(",")
            if separator:
                if RESTRICTED_REMAINDER.fullmatch(candidate.strip()) or candidate.strip().lower() in REMAINDER:
                    existing_only, after = True, right.strip()
            after, leading_remainder = removes_remainder_prefix(after)
            timing, tail, clock = dates_at_start(after, path, order.made, defined)
            tail, trailing_remainder = removes_remainder_prefix(tail)
            existing_only = existing_only or leading_remainder or trailing_remainder
            if (group := GROUP.fullmatch(base)) and owner_matches(group["owner"]):
                read_list(path, path, timing, tail, existing_only, clock)
                continue
            if (group := SCHEDULE_GROUP.fullmatch(base)) and owner_matches(group["owner"]):
                schedule, = order.index.resolve(group["schedule"])
                read_list(path, path, timing, tail, existing_only, clock, initial_scope=schedule)
                continue
            if (group := FOLLOWING_PART.fullmatch(base)) and owner_matches(group["owner"]):
                require(path.rsplit("/", 1)[-1].isdigit(), "Unresolved structure of the following paragraphs")
                read_list(path, path.rsplit("/", 1)[0], timing, tail, existing_only, clock,
                          following_paragraphs=True, part_scope=order.index.part_scope(group["division"]))
                continue
            if (group := FOLLOWING_PARAGRAPHS.fullmatch(base)) and owner_matches(group["owner"]):
                require(path.rsplit("/", 1)[-1].isdigit(), "Unresolved structure of the following paragraphs")
                read_list(path, path.rsplit("/", 1)[0], timing, tail, existing_only, clock, following_paragraphs=True)
                continue
            container = local_scope(path)
            citations, rest = citations_at(base, container)
            owner_match = re.fullmatch(r"(of|to) (.+)", rest, re.I)
            require((not rest and bool(container)) or (owner_match is not None and owner_matches(owner_match[2])
                    and (owner_match[1].lower() == "of" or "schedule" in citations[-1].lower())),
                    "Appointment does not identify a supported parent or subdivision")
            transition = LINKED_TRANSITION.fullmatch(tail)
            stage = row(path, citations, timing, "" if transition else tail, remainder=existing_only, clock=clock)
            if container and not rest:
                require(all(p.startswith(container + "/paragraph/") for p in stage["included"]),
                        "The appointment is outside the named schedule")
                stage["wording"][path.rsplit("/", 1)[0]] = order.at(path.rsplit("/", 1)[0])
            if transition:
                linked = transition_clauses(path, transition["refs"])
                stage["transitions"] = {"kind": transition["kind"], "clauses": linked, "wording": tail}
                stage["requirements"].append(condition(tail, path, *linked))
                stage["other_source_clauses"].extend(linked)
                stage["wording"].update({p: order.at(p) for p in linked})
            results.append(stage)
        except ValueError as exc:
            unresolved.append({"clause": path, "reason": str(exc), "wording": wording})
    scoped = []
    for stage in results:
        try:
            parts, notes = apply_territory_rules(order, territory_rules, stage)
            scoped.extend(parts)
            unresolved.extend(notes)
        except ValueError as exc:
            unresolved.append({"clause": stage["clause"], "reason": str(exc), "wording": stage["wording"]})
    if order.item in {"wsi/2020/366", "nisr/2020/58"}:
        scoped = coronavirus_mental_health_scope(order, scoped)
    return scoped, [entry for entry in unresolved if entry.get("clause") not in used_as_context]


def source_words(capture: Capture, item: str) -> dict[str, tuple[str, ...]]:
    view = capture.root.get("DocumentURI", "").rsplit("/", 1)[-1]
    snapshot = view if re.fullmatch(r"\d{4}-\d{2}-\d{2}", view) else "made"
    doc = read_document(capture, snapshot, include_prospective=True, include_act_citations=True)
    by_path = defaultdict(list)
    for passage in doc.passages:
        by_path[passage.source.path.removeprefix(item + "/")].append(plain(passage.text))
    return {path: tuple(blocks) for path, blocks in by_path.items()}


def result_ledger(source: OfficialSources) -> dict:
    registered = CATALOGUE / "registrations.jsonl"
    earlier = RECOVERED_OUTPUT / "appointments.json"
    covered = {o["item"]: o for o in json.loads(earlier.read_bytes())["orders"]}
    amendments = json.loads(AMENDMENTS.read_bytes()) if AMENDMENTS.is_file() else None
    families = json.loads(REPLACEMENTS.read_bytes()) if REPLACEMENTS.is_file() else {}
    replacements = {v["old_item"]: v for v in families.values() if isinstance(v, dict)}
    welsh = json.loads(WELSH_REGISTRATION.read_bytes()) if WELSH_REGISTRATION.is_file() else None
    legal_services = json.loads(SCOTTISH_LEGAL_SERVICES.read_bytes()) if SCOTTISH_LEGAL_SERVICES.is_file() else None
    education = json.loads(WELSH_EDUCATION_SCOPE.read_bytes()) if WELSH_EDUCATION_SCOPE.is_file() else None
    enforcement = json.loads(EMPLOYMENT_ENFORCEMENT.read_bytes()) if EMPLOYMENT_ENFORCEMENT.is_file() else None
    transitions = {}
    for path, module in MODELED_TRANSITIONS.items():
        if path.is_file():
            evidence = json.loads(path.read_bytes())
            transitions[evidence["order"]["url"]] = (path, module, evidence)
    known_changes = {r["item"]: r["records"] for r in json.loads(INDEXED_CHANGES.read_bytes())["orders"]} if INDEXED_CHANGES.is_file() else {}
    unlinked = {}
    if INDEX_COMPARISON.is_file():
        review = json.loads(INDEX_COMPARISON.read_bytes())
        require(review["indexed_changes_sha256"] == digest(INDEXED_CHANGES), "The effects comparison uses a different index receipt")
        unlinked = {row["staged_target"]: row for row in review["wrong_instrument_evidence"]}
    acts = {}
    outcomes = []
    with registered.open(encoding="utf-8") as handle:
        rows = [json.loads(line) for line in handle]
    candidates = [row for row in rows if row["catalogue"] == "secondary" and NAME.search(row["title"])]
    titles = {row["act"]: row["title"].split(" / ", 1)[0] for row in rows if row["catalogue"] == "primary"}
    for row in sorted(candidates, key=lambda x: x["act"]):
        item = row["act"]
        result = {"item": item, "title": row["title"], "catalogue_url": row["source_url"]}
        outcomes.append(result)
        try:
            capture = source.document(item, "made")
        except (FileNotFoundError, ValueError, ET.ParseError) as exc:
            result.update(status="original_unavailable", reason=str(exc))
            continue
        result["order_xml"] = {"url": capture.url, "sha256": capture.digest}
        if item in known_changes:
            excluded = unlinked[item]["records"] if item in unlinked else []
            result["indexed_changes"] = [record for record in known_changes[item] if record not in excluded]
            if excluded:
                result["excluded_indexed_changes"] = unlinked[item]
        preamble, references = enabling_sources(capture)
        result.update(preamble=preamble, cited_instruments=references)
        if item in covered or item == "uksi/2026/1128":
            result["status"] = "earlier_model"
            continue
        if replacement := replacements.get(item):
            require(capture.digest == replacement["old"]["sha256"], "A revoked original changed after review")
            result.update(status="revoked_before_appointment", revocation_day=replacement["revocation_day"],
                          replacement=replacement["replacement_item"])
            continue
        original_words = source_words(capture, item)
        operative_words = " ".join(p for lines in original_words.values() for p in lines if APPOINTING.search(p) or START.search(p))
        act = cited_parent(row["title"], references, titles, preamble, operative_words)
        if act is None:
            result["status"] = "parent_unresolved"
            continue
        result["parent"] = act
        if act not in acts:
            try:
                version = "enacted" if act.partition("/")[0] in PRIMARY else "made"
                parent = source.document(act, version)
                acts[act] = parent, provisions(parent), parent_title(parent)
            except (FileNotFoundError, ValueError, ET.ParseError):
                acts[act] = None
        if acts[act] is None:
            result["status"] = "parent_original_unavailable"
            continue
        parent, index, title = acts[act]
        result["parent_xml"] = {"url": parent.url, "sha256": parent.digest}
        short_title = re.sub(r"\s+\d{4}$", "", normalize(title))
        named_in_preamble = normalize(title) in normalize(preamble) or bool(re.search(r"\b" + re.escape(short_title) + r"\b", normalize(preamble)))
        if not named_in_preamble and normalize(title) not in normalize(operative_words):
            result["status"] = "enabling_citation_needs_review"
            continue
        result["parent_title_evidence"] = "preamble" if named_in_preamble else "operative_wording_and_preamble_citation"
        _, anchors = official_evidence(source, {capture.url: capture.digest}, AS_OF)
        made, reason = verified_making_day(anchors[item], AS_OF)
        if made is None and not anchors[item][0]["metadata_making_days"]:
            signatures = {e.attrib.get("Date") for e in capture.root.iter(LEG + "DateSigned")}
            printed = set(anchors[item][0]["printed_making_days"])
            if len(printed) == 1 and signatures == printed:
                checked = date.fromisoformat(next(iter(printed)))
                if checked <= AS_OF:
                    made, reason = checked, "printed_making_day_and_signature"
        if made is None:
            result.update(status="making_day_unresolved", reason=reason)
            continue
        result["made"] = made.isoformat()
        result["making_day_basis"] = reason
        order_source = capture
        if result.get("indexed_changes") and item not in {"uksi/2026/960", "uksi/2026/1158", "wsi/2026/80"}:
            try:
                order_source = source.document(item, AS_OF.isoformat())
            except (FileNotFoundError, ValueError, ET.ParseError):
                result["dated_order_status"] = "source_unavailable"
            else:
                result["dated_order_status"] = "captured"
                result["dated_order_xml"] = {"url": order_source.url, "sha256": order_source.digest}
        order = Order(item, order_source, parent, index, preamble, made, source_words(order_source, item))
        if act in POWER_START and len([p for p in references if p.partition("/")[0] in PRIMARY]) == 1:
            section = POWER_START[act][0]
            first_part = normalize(preamble).split(f" of the {short_title}", 1)[0]
            if re.search(rf"\b{section}\b", first_part):
                try:
                    result["authority_commencement"] = power_start(order)
                except ValueError as exc:
                    result["authority_commencement_issue"] = str(exc)
        try:
            appointments, unresolved = read_appointments(order, title)
        except ValueError as exc:
            appointments, unresolved = [], [{"reason": str(exc)}]
        if amendments and item == "uksi/2026/960":
            changes = amendments["withdrawn"]
            require(changes["original"]["sha256"] == capture.digest, "The checked October original changed")
            omitted = {entry["clause"]: entry for entry in changes["omitted_appointments"]}
            result["withdrawn_appointments"] = list(omitted.values())
            for entry in appointments:
                if old := omitted.get(entry["clause"]):
                    require(entry["day"] == old["stated_day"] and entry["included"] == [old["target"]],
                            "Withdrawn October appointment differs from the original reading")
            appointments = [a for a in appointments if a["clause"] not in omitted]
        if amendments and item == "uksi/2026/1158":
            change = amendments["substituted"]
            require(change["original"]["sha256"] == capture.digest, "The checked November original changed")
            stage = order.appointment(change["clause"], Timing(change["appointment_day"], "namedDay", change["clause"]),
                                      ["section 142(2)"], [condition(p, change["clause"], holds=False) for p in change["new_list"]])
            stage["wording"] = {change["clause"]: order.at(change["clause"])}
            stage["revised_source"] = change["revised"]
            appointments.append(stage)
            unresolved = [r for r in unresolved if r.get("clause") != change["clause"]]
        if welsh and item == "wsi/2026/80":
            require(welsh["order"]["sha256"] == capture.digest, "The checked Welsh original changed")
            observed = {p for stage in appointments for p in stage["included"]}
            require(observed == set(welsh["targets"]) and all(stage["day"] == welsh["original_day"] for stage in appointments),
                    "The earlier Welsh schedule differs from the checked appointments")
            for stage in appointments:
                stage["original_day"] = stage["day"]
                stage["day"] = welsh["revised_day"]
                stage["revised_source"] = welsh["revised"]
                stage["trigger_source"] = welsh["trigger_instrument"]
        if families and item == families["sentencing"]["replacement_item"]:
            require(families["sentencing"]["new"]["sha256"] == capture.digest, "The checked replacement sentencing order changed")
            result["specialized_commencement_model"] = {"module": "UKLaw.Legislation.ReplacementCommencement", "evidence": REPLACEMENTS.name}
        if legal_services and item in legal_services["instruments"]:
            require(legal_services["instruments"][item]["sha256"] == capture.digest, "The checked Scottish legal-services order changed")
            result["specialized_commencement_model"] = {"module": "UKLaw.Legislation.ScottishLegalServices", "evidence": SCOTTISH_LEGAL_SERVICES.name}
        if education and education["order"]["url"] == capture.url:
            require(education["order"]["sha256"] == capture.digest and education["parent"] == result["parent_xml"],
                    "The checked Welsh education sources changed")
            reviewed_flags = set(education["reviewed_flags"])
            require(reviewed_flags <= {r["clause"] for r in unresolved},
                    "The Welsh inspection or omission scope differs from the reviewed integration")
            appointments.extend(education["appointments"])
            unresolved = [r for r in unresolved if r["clause"] not in reviewed_flags]
            result["specialized_commencement_model"] = {"module": "UKLaw.Legislation.WelshEducationScope",
                                                         "evidence": WELSH_EDUCATION_SCOPE.name}
        if enforcement and item in enforcement["instruments"]:
            defined_scope = enforcement["instruments"][item]
            require(defined_scope["capture"] == {"url": order_source.url, "sha256": order_source.digest}
                    and enforcement["parent"] == result["parent_xml"], "The checked employment definitions changed")
            reviewed_flags = set(defined_scope["reviewed_flags"])
            require(reviewed_flags <= {r["clause"] for r in unresolved}, "The definition scope differs from the reviewed integration")
            appointments.extend(defined_scope["appointments"])
            unresolved = [r for r in unresolved if r.get("clause") not in reviewed_flags]
            result["specialized_commencement_model"] = {"module": "UKLaw.Legislation.EmploymentEnforcement",
                                                         "evidence": EMPLOYMENT_ENFORCEMENT.name}
        if match := transitions.get(capture.url):
            transition_path, module, evidence = match
            require(evidence["order"]["sha256"] == capture.digest and evidence["parent"] == result["parent_xml"],
                    f"The reviewed transitional sources changed in {item}")
            reviewed_clauses = {row["clause"]: row["wording"] for row in evidence["reviewed_transitional_clauses"]}
            matching_flags = [entry for entry in unresolved if entry.get("clause") in reviewed_clauses]
            require(len(matching_flags) == len(reviewed_clauses) and
                    {entry["clause"]: entry["wording"] for entry in matching_flags} == reviewed_clauses,
                    f"The flagged clauses differ from the reviewed transitions in {item}")
            unresolved = [entry for entry in unresolved if entry not in matching_flags]
            appointments.extend(evidence.get("checked_appointments", ()))
            unresolved.extend(evidence.get("remaining_flags", ()))
            result["specialized_commencement_model"] = {"module": module, "evidence": transition_path.name}
        result.update(status="parsed_appointments" if appointments else "no_supported_appointments",
                      appointments=appointments, unresolved=unresolved)
    totals = {"orders": len(outcomes), "official_originals": sum("order_xml" in r for r in outcomes),
              "orders_with_resolved_parent": sum("parent" in r for r in outcomes),
              "with_official_parent": sum("parent_xml" in r for r in outcomes),
              "orders_read_from_dated_editions": sum("dated_order_xml" in r for r in outcomes),
              "statuses": dict(sorted(Counter(r["status"] for r in outcomes).items())),
              "new_appointment_readings": sum(len(r.get("appointments", ())) for r in outcomes),
              "orders_with_verified_power_start": sum("authority_commencement" in r for r in outcomes),
              "unresolved_readings": sum(len(r.get("unresolved", ())) for r in outcomes),
              "target_mentions": sum(len(a["included"]) for r in outcomes for a in r.get("appointments", ()))}
    return {"as_of": AS_OF.isoformat(), "catalogue_sha256": digest(registered),
            "earlier_appointment_receipt_sha256": digest(earlier),
            "dependent_receipts": {p.name: digest(p) for p in (AMENDMENTS, REPLACEMENTS, WELSH_REGISTRATION, SCOTTISH_LEGAL_SERVICES,
                                                               WELSH_EDUCATION_SCOPE, WELSH_EDUCATION_PERIODS,
                                                               EMPLOYMENT_LEAVE, EMPLOYMENT_ENFORCEMENT,
                                                               *MODELED_TRANSITIONS,
                                                               INDEXED_CHANGES, INDEX_COMPARISON) if p.is_file()},
            "totals": totals, "orders": outcomes}


def proof_batches(ledger: dict, output: Path, write: bool) -> list[dict]:
    # Keep kernel evaluation local to the appointments in each batch.
    groups, batch = [], []
    appearances = 0
    for order in ledger["orders"]:
        if not order.get("appointments") and "authority_commencement" in order:
            batch.append({**order, "appointments": []})
        for index, stage in enumerate(order.get("appointments", ())):
            entry = {**order, "appointments": [stage]}
            if index > 0:
                entry.pop("authority_commencement", None)
            batch.append(entry)
            appearances += len(stage["included"])
            if appearances >= 64:
                groups.append(batch)
                batch, appearances = [], 0
    if batch:
        groups.append(batch)
    proof = []
    for number, group in enumerate(groups, 1):
        name = f"CommencementCatalogue{number:03}"
        data, rendered, count = specification({"orders": group}, module=name, generator="audit.commencement_catalogue")
        body = rendered.partition("\n\nopen Std.Time")[2]
        code = data + "\nopen Std.Time" + body
        clock_facts = [stage["clock_reading"] for entry in group for stage in entry["appointments"] if stage.get("clock_reading")]
        if clock_facts:
            code = code.replace("import UKLaw.Interpretation.AppointedCommencement\n", "import UKLaw.Interpretation.AppointedCommencement\n"
                                "import UKLaw.Interpretation.CommencementClock\n", 1)
            statements = [f"secondsAfterStartOfDay .{r['format']} {r['hour']} {r['minute']} = some {r['seconds']}" for r in clock_facts]
            code += "\nopen UKLaw.Interpretation.CommencementClock\n\ntheorem checkedClockTimes :\n    "
            code += " ∧\n    ".join(statements) + " := by\n  decide +kernel\n"
        path = output / f"Verified{number:03}.lean"
        if write:
            path.write_text(code, encoding="utf-8")
        require(path.read_text(encoding="utf-8") == code, f"Lean witness differs at {path}")
        subprocess.run(["lake", "env", "lean", str(path)], check=True)
        proof.append({"file": path.name, "sha256": digest(path), "checks": count,
                      "readings": sum(len(r["appointments"]) for r in group), "clock_checks": len(clock_facts),
                      "power_checks": sum("authority_commencement" in r for r in group)})
    return proof


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="regenerate the ledger and Lean proofs")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--preview", action="store_true", help="show availability and parsing counts without generating files")
    args = parser.parse_args()
    result = result_ledger(OfficialSources(CACHE / "official", offline=True))
    print(json.dumps(result["totals"], indent=2), flush=True)
    if args.preview:
        return
    ledger_path = args.output / "appointments.json"
    if args.write:
        args.output.mkdir(parents=True, exist_ok=True)
        with TemporaryDirectory(prefix="commencement-proof-", dir=args.output.parent) as work:
            staging = Path(work)
            result["proofs"] = proof_batches(result, staging, True)
            json_file(staging / ledger_path.name, result)
            for record in result["proofs"]:
                (staging / record["file"]).replace(args.output / record["file"])
            (staging / ledger_path.name).replace(ledger_path)
    else:
        result["proofs"] = proof_batches(result, args.output, False)
        require(json.loads(ledger_path.read_text()) == json.loads(json.dumps(result)), "Catalogue ledger differs from its capture")
    print(f"Lean checked {sum(p['checks'] for p in result['proofs'])} scope and timing assertions.")


if __name__ == "__main__":
    main()
