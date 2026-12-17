"""Extract calendar expressions in an instrument's own commencement wording."""

import re
import unicodedata
from dataclasses import dataclass
from datetime import date, timedelta

from .clml import plain
from .semantic_sources import MONTHS

SUBJECT = (r"(?:this (?:order|instrument|scheme|warrant|direction|by-?elaw|bylaw|proclamation)"
           r"|these (?:regulations|rules|by-?elaws|bylaws|directions))")
VERB = r"(?:shall\s+)?(?:comes?\s+into\s+(?:force|operation)|coming\s+into\s+force)"
SEARCH_TERMS = r"comes?\s+into\s+(?:force|operation)|coming\s+into\s+(?:force|operation)"
SEARCH = re.compile(SEARCH_TERMS, re.I)
WHOLE = re.compile(rf"^(?:(?P<scope>(?:subject to|save as|except|unless)\b[^,]{{1,220}},)\s+)?"
                   rf"(?P<subject>{SUBJECT})\b\s+(?P<body>.+)$", re.I)
DIRECT = re.compile(rf"^\s*{VERB}\b\s*(?P<when>.*)$", re.I)
CITED = re.compile(rf"^may be cited as (?P<title>.+?)(?:,\s*|\s+and\s+)(?:(?:it|they)\s+)?"
                   rf"{VERB}\b\s*(?P<when>.*)$", re.I)
CITATION_ONLY = re.compile(r"^may be cited as (?P<title>.+?)\s*\.?$", re.I)
QUALIFICATION = re.compile(r"\b(?:subject to|save as|if approved|except (?:for|that|so far)|"
                           r"provided that|shall come into force|this (?:article|regulation) shall)\b", re.I)
HEAD = re.compile(r"^(?:\s*#{2,6}\s*)?(?:[A-Za-z, ]{0,80}(?:citation|commencement|title)[A-Za-z, ]{0,80})$", re.I)
LABEL = re.compile(r"^(?:[-*]\s+)?(?:(?:\([0-9A-Za-z]{1,5}\)|[0-9]{1,3}[.)])\s*(?:[—–-]\s*)?)+|^[-*]\s+")
LINE_BOUNDARY = re.compile(r"\n\s*\n|\n(?=\s*(?:[-*]\s+)?(?:\([0-9a-z]{1,4}\)|[0-9a-z]{1,4}\))\s)|\n(?=\s*#{2,6}\s)")
SENTENCE = re.compile(r"(?<=[.!?])\s+(?=(?![IVX]+\b)[A-Z])")
ABBREVIATION = re.compile(r"(?:\b(?:st|no|nos|art|reg|p|s|mr|mrs)\.|\b[A-Z]\.)$", re.I)
EXPLANATION = re.compile(r"^\s*(?:#{1,6}\s*)?(?:explanatory note|explanatory memorandum|footnotes)\b", re.I | re.M)
MARKS = re.compile(r"\[\^[^\]\n]+\]|\*\*|__")

DAY = rf"(?:the )?[0-9]{{1,2}}(?:st|nd|rd|th)?(?: day of)?\s+(?:{'|'.join(MONTHS)}),?\s+[0-9]{{4}}"
DAY_PARSE = re.compile(rf"(?:the )?(?P<day>[0-9]{{1,2}})(?:st|nd|rd|th)?(?: day of)?\s+"
                       rf"(?P<month>{'|'.join(MONTHS)}),?\s+(?P<year>[0-9]{{4}})", re.I)
TIME = r"(?:(?:0?[1-9]|1[0-2])(?:[.:][0-5][0-9])?\s*(?:[ap]\.?m\.?)|(?:[01][0-9]|2[0-3])[0-5][0-9]\s+hours|noon|midnight)"
FIXED = re.compile(rf"(?:on\s+(?P<day>{DAY})(?:\s+at\s+(?P<time>{TIME}))?"
                   rf"|at\s+(?P<early_time>{TIME})\s+on\s+(?P<late_day>{DAY}))", re.I)
MADE_SUBJECT = rf"(?:it|they|{SUBJECT}|the (?:order|instrument|regulations|rules|scheme))"
MADE_ANCHOR = rf"the day on which\s+{MADE_SUBJECT}\s+(?:is|are)\s+made"
ON_MAKING = re.compile(rf"(?:on\s+{MADE_ANCHOR}|when\s+"
                       rf"(?:{MADE_SUBJECT}\s+(?:is|are)\s+)?made)", re.I)
ORDINALS = {"first": 1, "second": 2, "third": 3, "fourth": 4, "fifth": 5,
            "seventh": 7, "fourteenth": 14, "twenty-first": 21, "twenty-eighth": 28}
AFTER_MAKING = re.compile(rf"(?:on\s+)?(?:the (?:(?P<ordinal>{'|'.join(ORDINALS)}|[0-9]{{1,3}}(?:st|nd|rd|th))\s+)?day"
                          rf"|(?P<count>[0-9]{{1,3}})\s+days?)\s+after\s+{MADE_ANCHOR}", re.I)
END_PERIOD = re.compile(rf"at the end of (?:the|a) period of (?P<count>[0-9]{{1,3}})\s+days?\s+beginning with\s+"
                        rf"{MADE_ANCHOR}", re.I)
LATER = re.compile(rf"^on\s+(?P<day>{DAY})\s+or,?\s+if later,?\s+(?P<rest>.+)$", re.I)
CESSATION = re.compile(rf"^(?P<when>.+?)(?:,?\s+and\s+|,\s+)(?:(?:it|they)\s+)?(?:shall\s+)?"
                       rf"(?:ceases? to have effect on|remains? in force until(?: the end of)?)\s+(?P<end>{DAY})$", re.I)
AFTER_CITATION = re.compile(r"(?P<when>.+?)(?:\s*,?\s+and\s+)(?:may be cited as)\s+(?P<title>[^;]+)$", re.I)


@dataclass(frozen=True)
class Clause:
    kind: str
    wording: str
    day: str = ""
    offset: int = 0
    time: str = ""
    end_day: str = ""
    written_end_day: str = ""
    cited_title: str = ""
    attribution_issue: str = ""


def calendar_day(text: str) -> str:
    match = DAY_PARSE.fullmatch(text)
    if match is not None:
        try:
            return date(int(match["year"]), MONTHS.index(match["month"].capitalize()) + 1, int(match["day"])).isoformat()
        except ValueError:
            pass
    return ""


def positive_offset(text: str) -> int | None:
    relative = AFTER_MAKING.fullmatch(text)
    if relative is None:
        return None
    if relative["count"]:
        return int(relative["count"]) or None
    ordinal = (relative["ordinal"] or "first").casefold()
    if ordinal in ORDINALS:
        return ORDINALS[ordinal]
    return int(ordinal[:-2]) or None


def parse_timing(when: str, wording: str, title: str = "") -> Clause:
    when = when.rstrip(". ").replace(" ,", ",")
    end = ""
    if match := CESSATION.fullmatch(when):
        end, when = match["end"], match["when"]
    if match := AFTER_CITATION.fullmatch(when):
        if not QUALIFICATION.search(when.removeprefix(match["when"])):
            when, title = match["when"], match["title"]
    cessation = {"end_day": calendar_day(end), "written_end_day": end, "cited_title": title}
    if fixed := FIXED.fullmatch(when):
        day = calendar_day(fixed["day"] or fixed["late_day"])
        return Clause("namedDay" if day else "invalidDay", wording, day=day,
                      time=fixed["time"] or fixed["early_time"] or "", **cessation)
    if ON_MAKING.fullmatch(when):
        return Clause("makingDay", wording, **cessation)
    if (offset := positive_offset(when)) is not None:
        return Clause("daysAfterMaking", wording, offset=offset, **cessation)
    if (period := END_PERIOD.fullmatch(when)) and int(period["count"]) > 0:
        return Clause("endOfDaysBeginningWithMaking", wording, offset=int(period["count"]), **cessation)
    if (later := LATER.fullmatch(when)) and (offset := positive_offset(later["rest"])) is not None:
        day = calendar_day(later["day"])
        return (Clause("laterOf", wording, day=day, offset=offset, **cessation) if day else
                Clause("invalidDay", wording, **cessation))
    return Clause("unresolved", wording, cited_title=title)


def sentences(block: str):
    start = 0
    for boundary in SENTENCE.finditer(block):
        if not ABBREVIATION.search(block[:boundary.start()]):
            yield block[start:boundary.start()].strip()
            start = boundary.end()
    yield block[start:].strip()


def opening_blocks(text: str, limit: int = 16000):
    first = text[:limit].replace("\r", "")
    # Do not let a fragment truncated at the input boundary become a complete clause.
    if len(text) > limit:
        first = first.rpartition("\n")[0]
    if match := EXPLANATION.search(first):
        first = first[:match.start()]
    for paragraph in LINE_BOUNDARY.split(first):
        lines = paragraph.strip().splitlines()
        while lines and HEAD.fullmatch(lines[0].strip()):
            lines.pop(0)
        block = plain(MARKS.sub("", " ".join(lines)))
        block = LABEL.sub("", block).lstrip("—– ")
        if block:
            yield from sentences(block)


def title_key(title: str) -> str:
    normalized = unicodedata.normalize("NFKC", title).casefold().replace("&", " and ").strip("“‘\"' ,.")
    return "".join(c for c in normalized.removeprefix("the ") if c.isalnum())


def parse_opening(text: str, expected_title: str = "") -> list[Clause]:
    if SEARCH.search(text[:16000]) is None:
        return []
    clauses = []
    prior_citation = ""
    for sentence in opening_blocks(text):
        if (head := WHOLE.fullmatch(sentence)) is None:
            continue
        body = head["body"]
        if SEARCH.search(body) is None:
            if (citation := CITATION_ONLY.fullmatch(body)) and not QUALIFICATION.search(citation["title"]):
                prior_citation = citation["title"]
            continue
        if (rule := DIRECT.fullmatch(body)) and not head["scope"]:
            clause = parse_timing(rule["when"], sentence, prior_citation)
        elif (rule := CITED.fullmatch(body)) and not head["scope"] and not QUALIFICATION.search(rule["title"]):
            prior_citation = rule["title"]
            clause = parse_timing(rule["when"], sentence, prior_citation)
        else:
            clause = Clause("unresolved", sentence)
        if expected_title and clause.cited_title and title_key(clause.cited_title) != title_key(expected_title):
            clause = Clause("unresolved", sentence, cited_title=clause.cited_title,
                            attribution_issue="citation_title_disagrees_with_catalogue")
        clauses.append(clause)
    return list(dict.fromkeys(clauses))


def interpret(clause: Clause, made: date | None, as_of: date) -> dict:
    day = date.fromisoformat(clause.day) if clause.day else None
    end_day = date.fromisoformat(clause.end_day) if clause.end_day else None
    if clause.kind in {"makingDay", "daysAfterMaking", "endOfDaysBeginningWithMaking", "laterOf"}:
        if made is None:
            day = None
            kind = "requiresMakingDay"
        else:
            calculated = made + timedelta(days=clause.offset)
            day = max(calculated, day) if day else calculated
            kind = "calendarDay"
    elif clause.kind == "namedDay":
        kind = "calendarDay"
    else:
        kind = "invalidCalendarDay" if clause.kind == "invalidDay" else "unresolvedWording"
    return {"kind": kind, "day": day.isoformat() if day else "",
            "position": ("beforeAuditDay" if day < as_of else "afterAuditDay" if day > as_of else "onAuditDay")
                        if day else None,
            "precedes_making_day": bool(day and made and day < made),
            "cessation_day_on_or_before_audit_day": bool(end_day and end_day <= as_of),
            "cessation_precedes_start_day": bool(day and end_day and end_day < day)}
