"""Read instrument identities and provision lists in FSMA 2023 revocation orders."""

import re
from collections import defaultdict

from .clml import plain
from .commencement_catalogue import normalize
from .reul import canonical_link, eu_title_identifier, series_id
from .sources import LEG, identifier

EU_PREFIX = re.compile(r"^(?:(?:Council|Commission|Implementing|Delegated) )*(?:Regulation|Decision)\b", re.IGNORECASE)
SI = re.compile(r"\(S\.\s*I\.?\s*(\d{4})/(\d+)\)", re.IGNORECASE)
SI_SUFFIX = re.compile(r"\s*\(S\.\s*I\.?\s*\d{4}/\d+\)\s*$", re.IGNORECASE)
PART = re.compile(r"^(?:in )?part ([1-5])(?: \([^)]+\))? of schedule 1\b", re.IGNORECASE)
UNIT = r"(?:section|regulation|article|part|chapter|title|annex|schedule|paragraph|point|sub-paragraph)"
NUMBER = r"(?:\d+[A-Za-z]{0,3}|[IVXLCDM]+)"
SUB = r"\([A-Za-z0-9]+\)"
UNIT_START = re.compile(
    rf"^(?:{UNIT}(?:e?s)?\s+{NUMBER}\b|(?:paragraph|sub-paragraph|point)s?\s+{SUB})", re.IGNORECASE
)
UNIT_TERM = re.compile(rf"^(?:(?P<unit>{UNIT})(?:e?s)?\s+)?(?P<ref>(?:{NUMBER})?(?:{SUB})*)$", re.IGNORECASE)
UNIT_CONTAINER = re.compile(rf"^(in )?(?P<where>{UNIT} (?:{NUMBER})?(?:{SUB})*)(?:,\s*|\s*[—–]\s*$)", re.IGNORECASE)
OWNER_PREFIX = re.compile(r"^(?:(?:the )?following (?:provisions|instruments) (?:in|of) |in )", re.IGNORECASE)
DESCRIPTION = re.compile(r" \((?!(?:\d+[a-z]{0,3}|[a-z]{1,2})\))(?:[^()]|\([^()]*\))*\)", re.IGNORECASE)
SCOPE_SOURCE = re.compile(r" specified in (?:part ([1-4]) of )?the schedule to these regulations", re.IGNORECASE)

CRR = "eur/2013/575"
FSMA_2000 = "ukpga/2000/8"


def printed_title(text):
    return normalize(SI_SUFFIX.sub("", text.strip(" ,.;")))


def without_trailing_caption(title):
    if not title.endswith(")"):
        return title
    depth = 0
    for i in range(len(title) - 1, -1, -1):
        if title[i] == ")":
            depth += 1
        elif title[i] == "(":
            depth -= 1
            if depth == 0:
                prefix = title[:i].rstrip()
                return prefix if re.search(r"\b\d{4}$", prefix) else title
    return title


def known_identity(title):
    # An EU title may name its own act and the act it amends. The leading
    # number belongs to the act being cited.
    if EU_PREFIX.match(title):
        identified = eu_title_identifier(title) or eu_title_identifier(re.sub(r"\bNo(?=\d)", "No ", title))
        if identified:
            return identified
        if label := re.match(r"^(?:(?:Council|Commission|Implementing|Delegated) )*"
                             r"(Regulation|Decision) \([^)]+\) (\d{1,3})/((?:19|20)\d{2})\b", title, re.IGNORECASE):
            return series_id("eur" if label[1].lower() == "regulation" else "eudn", label[3], label[2])
        return None
    si = SI.search(title)
    if si:
        return series_id("uksi", *si.groups())
    return None


def linked_identities(node):
    return list(dict.fromkeys(
        act for citation in node.iter(LEG + "Citation") if (act := canonical_link(citation.get("URI", "")))
    ))


class Titles:
    def __init__(self):
        self.by_title = defaultdict(set)

    def add(self, title, act):
        self.by_title[printed_title(title)].add(act)

    def read_schedule(self, root):
        for part in root.iter(LEG + "Part"):
            if part.get("id") not in {"schedule-1-part-1", "schedule-1-part-2"}:
                continue
            for block in part.iter(LEG + "Text"):
                name = plain("".join(block.itertext()))
                if act := known_identity(name):
                    self.add(name, act)

    def resolve(self, title):
        title = re.sub(r"^the ", "", title.strip(" .;,"), flags=re.IGNORECASE)
        if act := known_identity(title):
            return act
        key = printed_title(title)
        candidates = self.by_title.get(key) or self.by_title.get(without_trailing_caption(key), set())
        return next(iter(candidates)) if len(candidates) == 1 else None


def remove_descriptions(text):
    while (shorter := DESCRIPTION.sub("", text)) != text:
        text = shorter
    return text


def reference(value, kind, previous, base):
    match = UNIT_TERM.fullmatch(value.strip())
    if not match or not match["ref"]:
        return None
    kind = (match["unit"] or kind or "").lower()
    tokens = re.findall(r"[a-z0-9]+", match["ref"].lower())
    if match["ref"].startswith("("):
        if kind in {"paragraph", "point", "sub-paragraph"} and base:
            path = (*base, *tokens)
        elif previous:
            path = (*previous[:2], *tokens)
        else:
            return None
    elif kind in {"paragraph", "point", "sub-paragraph"} and base and base[0] != "schedule":
        path = (*base, *tokens)
    elif kind:
        path = (*base, kind, *tokens)
    elif previous:
        path = (*previous[:-1], tokens[0])
    else:
        return None
    return path, kind


def sequence(first, last, source_order):
    if first[:-1] != last[:-1]:
        return None
    if first in source_order and last in source_order:
        left, right = source_order.index(first), source_order.index(last)
        return source_order[left:right + 1] if left <= right else None
    a, b = first[-1], last[-1]
    if a.isdigit() and b.isdigit() and 0 <= int(b) - int(a) <= 150:
        return [(*first[:-1], str(i)) for i in range(int(a), int(b) + 1)]
    if len(a) == len(b) == 1 and a.isalpha() and b.isalpha() and a <= b:
        return [(*first[:-1], chr(i)) for i in range(ord(a), ord(b) + 1)]
    older, newer = (re.fullmatch(r"(\d+)([a-z])", s) for s in (a, b))
    if older and newer and older[1] == newer[1] and older[2] <= newer[2]:
        return [(*first[:-1], older[1] + chr(i)) for i in range(ord(older[2]), ord(newer[2]) + 1)]
    return None


def paths_within(words, base=(), source_order=()):
    words = remove_descriptions(words.strip(" .;,—–")).strip()
    if (in_container := UNIT_CONTAINER.match(words)) and in_container[1] and in_container.end() < len(words):
        container = paths_within(in_container["where"], base, source_order)
        if container and len(container) == 1:
            return paths_within(words[in_container.end():], container[0], source_order)
    nested = re.fullmatch(rf"(.+?) (?:of|to) ((?:part|schedule|annex) {NUMBER})", words, re.IGNORECASE)
    if nested:
        parent = paths_within(nested[2], base, source_order)
        if parent and len(parent) == 1:
            return paths_within(nested[1], parent[0], source_order)

    values, kind, previous = [], None, None
    for term in re.split(r",\s*(?:and )?|\s+and\s+", words, flags=re.IGNORECASE):
        first, *end = re.split(r"\s+to\s+", term, maxsplit=1, flags=re.IGNORECASE)
        parsed = reference(first, kind, previous, base)
        if parsed is None:
            return None
        path, kind = parsed
        if end:
            final = reference(end[0], kind, path, base)
            if final is None or (expanded := sequence(path, final[0], source_order)) is None:
                return None
            values.extend(expanded)
            previous = final[0]
        else:
            values.append(path)
            previous = path
    return values


def target_prefix(words):
    """Split an external provision reference from its instrument title."""
    for junction in re.finditer(r"\s+(?:of|in|to),?\s+", words, re.IGNORECASE):
        scope, title = words[:junction.start()].strip(" ,"), words[junction.end():]
        if title[0].isdigit() or title.lower().startswith(("schedule ", "part ", "annex ", "paragraph ", "and ")):
            continue
        if UNIT_START.match(scope):
            return scope, title
    return "", words


def crr_source_order(capture):
    """Follow the printed order for CRR article and annex ranges."""
    paths = []
    for node in capture.root.iter():
        uri = identifier(node.get("IdURI", ""))
        match = re.fullmatch(r"eur/2013/575/(article|annex)/([^/]+)", uri)
        if match and node.tag in {LEG + "P1", LEG + "Schedule"}:
            paths.append((match[1], match[2].lower()))
    return list(dict.fromkeys(paths))
