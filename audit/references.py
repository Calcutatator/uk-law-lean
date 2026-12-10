"""Extract explicit provision citations with conservative title resolution."""

from dataclasses import dataclass
import re
import unicodedata


KINDS = {
    "section": "section", "sections": "section", "s.": "section", "ss.": "section",
    "regulation": "regulation", "regulations": "regulation",
    "rule": "rule", "rules": "rule", "article": "article", "articles": "article",
    "schedule": "schedule", "schedules": "schedule",
    "subsection": "subsection", "subsections": "subsection",
    "paragraph": "paragraph", "paragraphs": "paragraph",
}
LABEL = r"\d+[A-Z]{0,5}(?![\w/])"
SUBLABEL = r"(?:[1-9]\d{0,3}[a-z]{0,3}|[a-z]{1,2}|[ivxlcdm]{1,6}|z{1,3}[a-z]{1,2})"
PARENS = rf"(?:\s*\({SUBLABEL}\))*"
REFERENCE = re.compile(
    rf"\b(?P<kind>{'|'.join(map(re.escape, KINDS))})\s+"
    rf"(?P<label>{LABEL}{PARENS}|\({SUBLABEL}\){PARENS})",
    re.IGNORECASE,
)
CONTINUATION = re.compile(
    rf"(?:\s*[,–—-]\s*|\s+(?:and|or|to)\s+)"
    rf"(?P<label>{LABEL}{PARENS}|\({SUBLABEL}\){PARENS})",
    re.IGNORECASE,
)
TITLE = re.compile(
    r"(?P<title>[^\n;:”]{1,130}?\b(?:Act|Measure|Order|Regulations|Rules)\s+\d{4})\b",
    re.IGNORECASE,
)
OWNER = re.compile(r"\s+(?P<preposition>of|to)\s+(?:the\s+)?", re.IGNORECASE)
SCHEDULE_OWNER = re.compile(rf"\s+of\s+Schedule\s+(?P<number>{LABEL})", re.IGNORECASE)
INSTRUMENT = re.compile(r"(?:\(\s*)?S\.?\s*I\.?\s*(\d{4})/(\d+)\b", re.IGNORECASE)
THIS = re.compile(r"(?:this Act|this instrument|these Regulations|these Rules|this Order)\b", re.IGNORECASE)
OTHER = re.compile(r"(?:that Act|that Order|those Regulations|those Rules|the Act)\b", re.IGNORECASE)
AMENDING = re.compile(
    r"\b(?:amendments?|repeals?) (?:to|of)\b|\bconsequential amendments?\b"
    r"|\b(?:is|are) amended as follows\b|\b(?:insert|omit|substitute)\b"
    r"|\bas (?:inserted|substituted|amended|modified) by\b",
    re.IGNORECASE,
)
PRESERVING = re.compile(
    r"\b(?:as (?:it|they) ha[ds] effect|as in force|before (?:its |the )?(?:repeal|revocation)"
    r"|despite (?:its |the )?(?:repeal|revocation)|former|previously|transitional|savings?|commencement)\b",
    re.IGNORECASE,
)


def title_key(text: str) -> str:
    normalized = unicodedata.normalize("NFKC", text).casefold().replace("’", "'")
    return re.sub(r"\s+", " ", normalized.strip()).replace("no. ", "no.").removeprefix("the ")


class Titles:
    def __init__(self, names: list[tuple[str, str]]):
        self.by_title: dict[str, set[str]] = {}
        for act, title in names:
            self.by_title.setdefault(title_key(title), set()).add(act)

    def find(self, title: str) -> str | None:
        acts = self.by_title.get(title_key(title), set())
        return next(iter(acts)) if len(acts) == 1 else None

    def aliases(self, text: str) -> dict[str, str]:
        bindings: dict[str, set[str]] = {}
        definition = re.compile(r"[“\"](?:the\s+)?([^”\"\n]{2,36})[”\"]\s+means\s+(?:the\s+)?", re.I)
        for match in definition.finditer(text):
            title = TITLE.match(text, match.end())
            act = self.find(title["title"]) if title else None
            if act:
                bindings.setdefault(title_key(match[1]), set()).add(act)
        return {alias: next(iter(acts)) for alias, acts in bindings.items() if len(acts) == 1}


@dataclass(frozen=True)
class Mention:
    target: str | None
    phrase: str
    start: int
    end: int
    relation: str


def number_parts(label: str) -> tuple[str | None, tuple[str, ...]]:
    number = re.match(LABEL, label, re.IGNORECASE)
    return (number[0].upper() if number else None, tuple(re.findall(rf"\(({SUBLABEL})\)", label, re.I)))


def local_parent(source: str, kind: str) -> str | None:
    base = {"subsection": "section", "paragraph": "schedule"}.get(kind)
    if base is None or f"/{base}/" not in source:
        return None
    prefix, _, tail = source.partition(f"/{base}/")
    return f"{prefix}/{base}/{tail.split('/')[0]}"


def provision_id(act: str, source: str, kind: str, number: str | None, children: tuple[str, ...]) -> str | None:
    if kind == "subsection" and children:
        parent = local_parent(source, kind)
        return "/".join((parent, *children)) if parent else None
    if kind == "paragraph" and number:
        parent = local_parent(source, kind)
        return "/".join((parent, "paragraph", number, *children)) if parent else None
    if number is None or kind in {"subsection", "paragraph"}:
        return None
    return "/".join((act, kind, number, *children))


def owner_for(text: str, end: int, act: str, titles: Titles, aliases: dict[str, str], last: str | None):
    owner = OWNER.match(text, end)
    if owner is None:
        return act, end, "unqualified"
    start = owner.end()
    if (match := THIS.match(text, start)):
        return act, match.end(), "explicit_local"
    if (match := OTHER.match(text, start)):
        return last, match.end(), "anaphora"
    if (match := INSTRUMENT.match(text, start)):
        return f"uksi/{match[1]}/{int(match[2])}", match.end(), "instrument_number"
    for alias in sorted(aliases, key=len, reverse=True):
        if text[start:start + len(alias)].casefold() == alias and not text[start + len(alias):start + len(alias) + 1].isalnum():
            return aliases[alias], start + len(alias), "defined_alias"
    if owner["preposition"].casefold() == "to" and text[start:start + 1].islower():
        return act, end, "unqualified"
    if (match := TITLE.match(text, start)):
        return titles.find(match["title"]), match.end(), "title"
    return None, end, "unresolved_owner"


def extract(text: str, source: str, act: str, titles: Titles, aliases: dict[str, str]):
    last_act = None
    consumed = 0
    for first in REFERENCE.finditer(text):
        if first.start() < consumed:
            continue
        kind = KINDS[first["kind"].casefold()]
        labels = [first["label"]]
        end = first.end()
        while continuation := CONTINUATION.match(text, end):
            labels.append(continuation["label"])
            end = continuation.end()
        schedule = SCHEDULE_OWNER.match(text, end) if kind == "paragraph" else None
        qualifier_end = schedule.end() if schedule else end
        owner, consumed, relation = owner_for(text, qualifier_end, act, titles, aliases, last_act)
        if relation == "unqualified" and kind in {"article", "regulation", "rule"} and act.split("/")[0] in {
            "ukpga", "asp", "asc", "anaw", "nia", "ukla", "aep", "aip", "apgb", "aosp",
        }:
            owner, relation = None, "foreign_division"
        if owner and relation in {"explicit_local", "title", "defined_alias", "instrument_number"}:
            last_act = owner
        phrase = " ".join(text[first.start():consumed].split())
        number, children = number_parts(labels[0])
        for label in labels:
            next_number, nested = number_parts(label)
            if next_number is not None:
                number, children = next_number, nested
            elif nested:
                children = nested if nested[0][0].isdigit() else children[:-len(nested)] + nested
            if owner and schedule and number:
                target = "/".join((owner, "schedule", schedule["number"].upper(), "paragraph", number, *children))
            elif owner and (owner == act or kind not in {"subsection", "paragraph"}):
                target = provision_id(owner, source, kind, number, children)
            else:
                target = None
            yield Mention(target, phrase, first.start(), consumed, relation)
