"""Read appointment clauses against a pinned parent Act's provision hierarchy."""

import re
from dataclasses import dataclass, field

NUMBER = r"[1-9][0-9]*[A-Za-z]*"
SUFFIX = r"\([0-9A-Za-z]+\)"
LABEL = rf"{NUMBER}(?:{SUFFIX})*"
TOKEN = rf"(?:{LABEL}|(?:{SUFFIX})+)"
SEPARATOR = r"(?:\s+(?:and|to|&)\s+|,\s*(?:(?:and|&)\s+)?)"
CHAIN = rf"{LABEL}(?:{SEPARATOR}{TOKEN})*"
SUBSECTION_CHAIN = rf"{TOKEN}(?:{SEPARATOR}{TOKEN})*"
CITATION = re.compile(
    rf"part\s+(?P<part>{NUMBER})\s+of\s+schedule\s+(?P<part_schedule>{NUMBER})|"
    rf"paragraphs?\s+(?P<paragraphs>{CHAIN})\s+of\s+(?:schedule\s+(?P<schedule>{NUMBER})|the schedule)|"
    rf"subsections?\s+(?P<subsections>{SUBSECTION_CHAIN})\s+of\s+section\s+(?P<section>{NUMBER})|"
    rf"(?P<kind>sections?|schedules?|parts?|articles?|regulations?|rules?)\s+(?P<chain>{CHAIN})",
    re.I,
)
LOCAL_SUBSECTIONS = re.compile(rf"subsections?\s+{SUBSECTION_CHAIN}", re.I)
LOCAL_PARAGRAPHS = re.compile(rf"paragraphs?\s+{CHAIN}", re.I)
LOCAL_SUBPARAGRAPHS = re.compile(rf"sub-?paragraphs?\s+(?P<chain>(?:{SUFFIX})+(?:{SEPARATOR}(?:{SUFFIX})+)*)", re.I)


def components(label: str) -> tuple[str, ...]:
    return tuple(re.findall(r"[0-9A-Za-z]+", label))


@dataclass(frozen=True)
class ProvisionIndex:
    paths: tuple[str, ...]
    parts: dict[str, tuple[str, ...]]
    headings: dict[str, str] = field(default_factory=dict)
    schedule_references: dict[str, str] = field(default_factory=dict)
    chapters: dict[str, tuple[str, ...]] = field(default_factory=dict)

    def part_scope(self, citation: str) -> tuple[str, ...]:
        part = self.resolve(citation)[0]
        members = self.parts.get(part, ())
        if not members:
            raise ValueError(f"No recorded members of {part}")
        associated = []
        for schedule, reference in self.schedule_references.items():
            try:
                authorities = self.resolve(reference)
            except ValueError:
                continue
            if authorities and all(any(p == m or p.startswith(m + "/") for m in members) for p in authorities):
                associated.append(schedule)
        return (part, *members, *associated)

    def has_heading(self, citation: str, heading: str) -> bool:
        match = CITATION.fullmatch(citation)
        if match is None or (match["chain"] and re.search(SEPARATOR, match["chain"], re.I)):
            return False
        try:
            path = self.resolve(citation)[0]
        except ValueError:
            return False
        local = self.headings.get(path, "")
        names = [local]
        if match["part"]:
            schedule = self.headings.get(f"schedule/{match['part_schedule']}", "")
            if schedule:
                names.extend((schedule, f"{schedule}: {local}"))
        return any(name.casefold() == heading.casefold() for name in names)

    def resolve(self, citation: str) -> tuple[str, ...]:
        match = CITATION.fullmatch(citation)
        if match is None:
            raise ValueError(f"Unsupported provision citation {citation!r}")
        existing = {p.casefold(): p for p in self.paths}

        def exact(path: str) -> str:
            if path.casefold() not in existing:
                raise ValueError(f"No such provision in the parent Act: {path}")
            return existing[path.casefold()]

        if match["part"]:
            part = exact(f"schedule/{match['part_schedule']}/part/{match['part']}")
            return (part, *self.parts.get(part, ()))
        if match["paragraphs"]:
            prefix = ("schedule", match["schedule"], "paragraph") if match["schedule"] else ("schedule", "paragraph")
            chain = match["paragraphs"]
        elif match["subsections"]:
            prefix = ("section", match["section"])
            chain = match["subsections"]
        else:
            prefix = (match["kind"].lower().rstrip("s"),)
            chain = match["chain"]
        first, *rest = re.split(f"({SEPARATOR})", chain, flags=re.I)
        last = exact("/".join((*prefix, *components(first))))
        items = [last]
        relative_depth = len(prefix) if match["subsections"] else len(prefix) + 1
        for separator, token in zip(rest[::2], rest[1::2], strict=True):
            relative = components(token)
            if token.startswith("("):
                parent = last.split("/")
                options = {existing[p.casefold()] for depth in range(relative_depth, len(parent) + 1)
                           if (p := "/".join((*parent[:depth], *relative))).casefold() in existing}
                if len(options) != 1:
                    raise ValueError(f"Unresolved shorthand {token} after {last}: {sorted(options)}")
                next_path = options.pop()
            else:
                next_path = exact("/".join((*prefix, *relative)))
            if separator.strip().lower() == "to":
                parent = last.rsplit("/", 1)[0]
                siblings = [p for p in self.paths if p.rsplit("/", 1)[0] == parent]
                if next_path not in siblings or siblings.index(next_path) < siblings.index(last):
                    raise ValueError(f"Range endpoints are not ordered siblings: {last}, {next_path}")
                items.extend(siblings[siblings.index(last) + 1:siblings.index(next_path) + 1])
            else:
                items.append(next_path)
            last = next_path
        return tuple(dict.fromkeys(member for item in items for member in (item, *self.parts.get(item, ()))))
