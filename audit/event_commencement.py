"""Read scoped commencement clauses and resolve named election days where evidenced."""

import re
from dataclasses import dataclass, replace
from datetime import date, timedelta

from .clml import plain
from .instrument_dates import DAY, EXPLANATION, MARKS, QUALIFICATION, parse_timing, title_key

ORDINARY_WORDS = r"ordinary\s+day of elections?(?:\s+of\s+councillors)?"
ORDINARY = re.compile(rf"(?:on\s+)?the {ORDINARY_WORDS}(?:\s+in (?P<area>England(?: and Wales)?|Wales))?"
                      r"\s+in (?:the year )?(?P<year>[1-9][0-9]{3})", re.I)
AFTER_LAYING = re.compile(r"(?:on\s+)?the day after (?:the day on which )?(?:it|this Order|the Order) is laid before Parliament", re.I)
AFTER_MAKING_SHORT = re.compile(r"(?:on\s+)?the day after (?:that on which )?(?:it|this Order|the Order) is made", re.I)
LOCATOR = re.compile(r"(?:article|regulation)/(?P<number>[1-8][A-Z]?)(?:/[1-9][0-9]*)?$")
NUM = r"[1-9][0-9]*[A-Z]?"
NUMS = re.compile(rf"^(?:articles?\s+){NUM}(?:\s*(?:to|and|,)\s*(?:articles?\s+)?{NUM})*$", re.I)
PARAS = re.compile(
    rf"^(?P<own>this article and\s+)?paragraphs?\s+(?P<numbers>\({NUM}\)(?:\s*(?:,|and)\s*\({NUM}\))*)"
    rf"\s+of article (?P<article>{NUM})(?:\s+\((?:[^()]|\([^()]*\))*\))?$", re.I,
)
EXCEPT = re.compile(r"^this order\s*(?:,\s*with the exception of |,?\s*except (?:for )?|\(except (?:for )?)(.+?)[,)]?$", re.I)
CITED = re.compile(r"this order may be cited as (.+?)(?:,\s*|\s+and\s+)(?:it\s+)?$", re.I)
START_WORDS = r"(?:(?:shall\s+)?comes?\s+into\s+(?:force|operation))"
START = re.compile(rf"^(?P<subject>.+?)\s+{START_WORDS}\b\s*(?P<when>.*)$", re.I)
COMMENCEMENT = re.compile(rf"\b{START_WORDS}\b", re.I)
EARLY = re.compile(r"for (?:the )?(?:purposes? (?:of proceedings )?)?preliminary\s*,?\s+or\s+relating\s*,?\s+to\s+[^,]+(?:,[^,]+)*?,\s*"
                   r"(?P<when>(?:on|the day after|when|at)\s+.+)$", re.I)
EARLY_WITHOUT_COMMA = re.compile(
    rf"for (?:the )?(?:purposes? (?:of proceedings )?)?preliminary\s*,?\s+or\s+relating\s*,?\s+to\s+.+?\s+(?P<when>on {DAY})$", re.I,
)
OTHER = re.compile(r"for all other purposes\s*,?\s+(?P<when>.+)$", re.I)
MARKDOWN_LINK = re.compile(r"\[([^\[\]\n]+)\]\(https?://[^\s)]+\)")
BULK_STAGES = re.compile(
    rf"(?P<subject>(?:This\s+(?:Order|article)|Articles?\s+{NUM}|Paragraphs?\s+\({NUM}\))[^.;—–]{{0,235}}?)\s+{START_WORDS}\s*[—–:\-]\s*"
    r"(?:[-*]\s*)?\(?a\)\s*(?P<early>for\s+[^;]{1,950});\s*(?:and\s+)?"
    r"(?:[-*]\s*)?\(?b\)\s*(?P<late>for all other purposes\s*,?\s+[^.;—–]{1,600})(?:[.;]|$)", re.I,
)
BULK_ONE = re.compile(
    rf"(?P<subject>(?:This\s+(?:Order|article)|Articles?\s+{NUM})[^.;—–]{{0,230}}?)\s+{START_WORDS}\s*"
    rf"(?P<when>(?:on\s+)?the {ORDINARY_WORDS}(?:\s+in (?:England(?: and Wales)?|Wales))?\s+in (?:the year )?[1-9][0-9]{{3}})\s*\.", re.I,
)
APPLIES_ENGLAND = re.compile(r"\bapplies (?:in relation to |in )England only\b", re.I)
TITLE_LINE = re.compile(r"\bthis order may be cited as ([^.;—\n]+?)(?:,? and (?:shall )?comes? into (?:force|operation)\b|\.(?:\s|$))", re.I)


@dataclass(frozen=True)
class Trigger:
    kind: str
    day: str = ""
    offset: int = 0
    year: int = 0
    area: str = ""


@dataclass(frozen=True)
class Scope:
    kind: str
    articles: tuple[str, ...] = ()

    def includes(self, article: str) -> bool:
        matches = any(article == entry or article.startswith(f"{entry}/") for entry in self.articles)
        if self.kind == "all":
            return True
        if self.kind == "only":
            return matches
        if self.kind == "except":
            return not matches
        raise ValueError(f"Unknown scope {self.kind}")

    def subdivides(self, article: str) -> bool:
        child = any(entry.startswith(f"{article}/") for entry in self.articles)
        return child and ((self.kind == "only" and not self.includes(article))
                          or (self.kind == "except" and self.includes(article)))


@dataclass(frozen=True)
class Appointment:
    scope: Scope
    trigger: Trigger
    earlier: Trigger | None = None
    path: str = ""
    trigger_path: str = ""
    wording: tuple[str, ...] = ()


def timing(text: str, english: bool = False) -> Trigger:
    text = plain(text).strip(" .;,")
    if event := ORDINARY.fullmatch(text):
        area = event["area"]
        area = ("england" if (area and area.casefold() == "england") or (not area and english)
                else "other" if area else "unspecified")
        return Trigger("ordinary", year=int(event["year"]), area=area)
    if AFTER_LAYING.fullmatch(text):
        return Trigger("after_laying", offset=1)
    if AFTER_MAKING_SHORT.fullmatch(text):
        return Trigger("after_making", offset=1)
    fixed = parse_timing(text, text)
    if fixed.time or fixed.written_end_day or fixed.cited_title:
        return Trigger("unknown")
    match fixed.kind:
        case "namedDay": return Trigger("named", fixed.day)
        case "makingDay": return Trigger("after_making")
        case "daysAfterMaking" | "endOfDaysBeginningWithMaking":
            return Trigger("after_making", offset=fixed.offset)
        case "laterOf": return Trigger("later_of", fixed.day, offset=fixed.offset)
        case "invalidDay": return Trigger("invalid")
        case _: return Trigger("unknown")


def first_thursday(year: int) -> date:
    may = date(year, 5, 1)
    return may + timedelta(days=(3 - may.weekday()) % 7)


def article_numbers(text: str) -> tuple[str, ...] | None:
    if not NUMS.fullmatch(text):
        return None
    text = re.sub(r"\barticles?\s+", "", text, flags=re.I)
    result = []
    for article in re.split(r"\s*(?:,|\band\b)\s*", text):
        ends = re.split(r"\s+to\s+", article, flags=re.I)
        if len(ends) == 1:
            result.append(ends[0].upper())
        elif all(n.isdigit() for n in ends) and 0 <= int(ends[1]) - int(ends[0]) <= 100:
            result.extend(str(n) for n in range(int(ends[0]), int(ends[1]) + 1))
        else:
            return None
    return tuple(dict.fromkeys(result))


def parse_scope(text: str, own_article: str = "", expected_title: str = "") -> Scope | None:
    text = plain(text).strip().rstrip(",")
    if text.casefold() == "this order":
        return Scope("all")
    if cited := CITED.fullmatch(text + " "):
        title = cited[1].strip()
        if not QUALIFICATION.search(title) and (not expected_title or title_key(title) == title_key(expected_title)):
            return Scope("all")
        return None
    if exclude := EXCEPT.fullmatch(text):
        if numbers := article_numbers(exclude[1].strip()):
            return Scope("except", numbers)
        return None
    if paragraphs := PARAS.fullmatch(text):
        if paragraphs["own"] and not own_article:
            return None
        root = paragraphs["article"].upper()
        entries = [f"{root}/{n.upper()}" for n in re.findall(rf"\(({NUM})\)", paragraphs["numbers"], re.I)]
        if paragraphs["own"]:
            entries.insert(0, own_article)
        return Scope("only", tuple(dict.fromkeys(entries)))
    if text.casefold() == "this article":
        return Scope("only", (own_article,)) if own_article else None
    if this := re.fullmatch(r"this article (?:and|,)\s*(articles?\s+.+)", text, re.I):
        numbers = article_numbers(this[1])
        return Scope("only", tuple(dict.fromkeys((own_article, *numbers)))) if own_article and numbers else None
    return Scope("only", numbers) if (numbers := article_numbers(text)) else None


def staged(scope: Scope, earlier: str, other: str, english: bool, path: str) -> Appointment | None:
    pre = EARLY.fullmatch(earlier.strip(".; ")) or EARLY_WITHOUT_COMMA.fullmatch(earlier.strip(".; "))
    rest = OTHER.fullmatch(other.strip(".; "))
    if pre is None or rest is None:
        return None
    early_trigger, late_trigger = timing(pre["when"], english), timing(rest["when"], english)
    return Appointment(scope, late_trigger, early_trigger, path, f"{path}/b" if path else "",
                       (earlier, other))


def read_schedule(nodes: dict[str, list[str]], english: bool, expected_title: str = "") -> tuple[list[Appointment], list[dict]]:
    """Use the legal hierarchy to bind two purposes to the correct opening provision."""
    appointments, unresolved = [], []
    for path, passages in sorted(nodes.items()):
        locator = LOCATOR.fullmatch(path)
        if locator is None:
            continue
        for text in passages:
            if not (match := START.fullmatch(text.strip())):
                continue
            scope = parse_scope(match["subject"], locator["number"], expected_title)
            if scope is None:
                # Statements about when another instrument comes into force are distinct.
                if re.match(r"(?:this (?:order|article)|articles?|paragraphs?|subject to)\b", text, re.I):
                    unresolved.append({"path": path, "reason": "unsupported_scope", "text": text})
                continue
            children = {p: ts for p, ts in nodes.items() if p.startswith(path + "/") and "/" not in p[len(path) + 1:]}
            when = match["when"].strip(" .")
            if re.fullmatch(r"[—–:-]", when):
                exact = set(children) == {path + "/a", path + "/b"} and all(len(ts) == 1 for ts in children.values())
                appointment = staged(scope, children[path + "/a"][0], children[path + "/b"][0], english, path) if exact else None
                if appointment is None:
                    unresolved.append({"path": path, "reason": "unsupported_stages", "text": text, "children": children})
                    continue
                appointments.append(replace(appointment, wording=(text, *appointment.wording)))
                if appointment.trigger.kind == "unknown" or appointment.earlier.kind == "unknown":
                    unresolved.append({"path": path, "reason": "unsupported_stage_timing", "text": text, "children": children})
            elif when:
                trigger = timing(when, english)
                appointments.append(Appointment(scope, trigger, path=path, trigger_path=path, wording=(text,)))
                if trigger.kind == "unknown":
                    unresolved.append({"path": path, "reason": "unsupported_timing", "text": text})
            else:
                unresolved.append({"path": path, "reason": "missing_timing", "text": text})
    return list(dict.fromkeys(appointments)), unresolved


def scan_bulk_opening(text: str, locator: str, expected_title: str = "") -> tuple[list[Appointment], list[str]]:
    """Read explicit election-day start phrases. The resulting wording remains a bulk candidate."""
    if end := EXPLANATION.search(text):
        text = text[:end.start()]
    text = MARKS.sub("", MARKDOWN_LINK.sub(r"\1", text))
    # Scope is taken only from the actual wording or a supplied opening article path.
    raw_title = TITLE_LINE.search(text)
    if expected_title and raw_title and title_key(raw_title[1]) != title_key(expected_title):
        return [], ["mismatched_title"]
    english = APPLIES_ENGLAND.search(text) is not None
    own = locator.split("/")[1] if LOCATOR.fullmatch(locator) else ""
    text = plain(text)
    appointments = []
    for match in BULK_STAGES.finditer(text):
        scope = parse_scope(match["subject"], own, expected_title)
        if scope is None:
            continue
        appointment = staged(scope, match["early"], match["late"], english, "")
        if appointment is not None and appointment.trigger.kind == "ordinary":
            appointments.append(replace(appointment, wording=(match["subject"], *appointment.wording)))
    for match in BULK_ONE.finditer(text):
        scope = parse_scope(match["subject"], own, expected_title)
        if scope is not None:
            appointments.append(Appointment(scope, timing(match["when"], english), wording=(match[0],)))
    return list(dict.fromkeys(appointments)), ([] if appointments else ["no_supported_election_commencement"])


def trigger_day(rule: Trigger, made: date | None, laid: date | None, ordinary: dict[int, date]) -> tuple[str, str]:
    match rule.kind:
        case "ordinary":
            if rule.area != "england": return "needs_territory", ""
            day = ordinary.get(rule.year)
            if day is None or day.year != rule.year: return "needs_ordinary_day", ""
        case "named": day = date.fromisoformat(rule.day)
        case "after_making" | "later_of":
            if made is None: return "needs_making_day", ""
            day = made + timedelta(days=rule.offset)
            if rule.kind == "later_of": day = max(day, date.fromisoformat(rule.day))
        case "after_laying":
            if laid is None: return "needs_laying_day", ""
            day = laid + timedelta(days=rule.offset)
        case "invalid": return "invalid_day", ""
        case _: return "unknown_timing", ""
    return "day", day.isoformat()


def read_start(apps: list[Appointment], article: str, relation: str, made: date | None, laid: date | None,
               ordinary: dict[int, date]) -> tuple[str, str]:
    if any(app.scope.subdivides(article) for app in apps):
        return "needs_subdivision", ""
    candidates = [app for app in apps if app.scope.includes(article)]
    if len(candidates) != 1:
        return ("overlap" if candidates else "no_clause"), ""
    app = candidates[0]
    if app.earlier is not None:
        if relation == "qualifies": return trigger_day(app.earlier, made, laid, ordinary)
        if relation != "other": return "needs_purpose", ""
    return trigger_day(app.trigger, made, laid, ordinary)


def apply_year_change(apps: list[Appointment], path: str, before: int, after: int) -> list[Appointment] | None:
    affected = [app for app in apps if path and app.trigger_path == path]
    if len(affected) != 1 or affected[0].trigger.kind != "ordinary" or affected[0].trigger.year != before:
        return None
    return [replace(app, trigger=replace(app.trigger, year=after)) if app is affected[0] else app for app in apps]
