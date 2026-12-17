"""Read provision identities, status and operative text from CLML."""

import re
from dataclasses import dataclass, field
from urllib.parse import urlsplit
from xml.etree import ElementTree as ET

from .sources import LEG, META, Capture, identifier

HTML = "{http://www.w3.org/1999/xhtml}"
PROVISIONS = {f"{LEG}P{level}" for level in range(1, 8)} | {f"{LEG}Schedule"}
NESTED_PROVISIONS = {f"{LEG}P{level}" for level in range(2, 8)}
CONTAINERS = {LEG + name for name in (
    "Part", "Chapter", "CrossHeading", "Pblock", "PsubBlock", "Group",
    "EUPart", "EUTitle", "EUChapter", "EUSection", "EUSubsection",
)}
BLOCKS = {f"{LEG}Text", f"{HTML}td"}
DOCUMENT_PARTS = {LEG + name: LEG + prelims for name, prelims in (
    ("Primary", "PrimaryPrelims"), ("Secondary", "SecondaryPrelims"), ("EURetained", "EUPrelims"),
)}
TEXT_PARTS = {LEG + name for name in ("Body", "EUBody", "Schedules", "Appendices")}
EXCLUDED = {LEG + name for name in (
    "Contents", "Commentaries", "Commentary", "Footnotes", "Footnote",
    "ExplanatoryNotes", "ExplanatoryNote", "BlockAmendment", "BlockExtract",
    "SignedSection", "EarlierOrders", "Title", "FragmentTitle", "Repeal",
)}
EDITION = {
    "Repealed": "omitted", "Prospective": "prospective", "Discarded": "inactive",
    "Superseded": "inactive", "Dead": "inactive",
}


@dataclass(frozen=True)
class Provision:
    path: str
    status: str
    extent: str
    commencement: str
    commentary: tuple[str, ...]


@dataclass(frozen=True)
class Link:
    target: str
    end_target: str
    start: int
    end: int
    tag: str = ""
    raw_target: str = ""
    raw_end: str = ""


@dataclass(frozen=True)
class Passage:
    source: Provision
    text: str
    links: tuple[Link, ...] = ()
    heading: str = ""


@dataclass
class Document:
    act: str
    capture: Capture
    edition: str
    targets: dict[str, list[Provision]] = field(default_factory=dict)
    fragments: dict[str, set[str]] = field(default_factory=dict)
    passages: list[Passage] = field(default_factory=list)

    def add(self, node: ET.Element, provision: Provision, locator: str) -> None:
        self.targets.setdefault(provision.path, []).append(provision)
        if locator and locator != provision.path:
            self.targets.setdefault(locator, []).append(provision)
        if fragment := node.get("id"):
            self.fragments.setdefault(fragment, set()).add(provision.path)

    def link_target(self, target: str) -> str | None:
        if "/" in target:
            return target
        paths = self.fragments.get(target, set())
        if paths:
            return next(iter(paths)) if len(paths) == 1 else None
        if re.fullmatch(r"(?:section|regulation|article|rule|schedule)-\d+[A-Za-z]*(?:-\w+)*", target):
            return f"{self.act}/{target.replace('-', '/')}"
        return None


def plain(text: str) -> str:
    return " ".join(text.split())


def omitted_stub(node: ET.Element) -> bool:
    text = "".join("".join(child.itertext()) for child in node if child.tag != f"{LEG}Pnumber")
    visible = set("".join(text.split()))
    return bool(visible) and visible <= {".", "…", "·"}


def official_path(uri: str) -> str:
    parsed = urlsplit(uri)
    return identifier(uri) if parsed.netloc in {"www.legislation.gov.uk", "legislation.gov.uk"} else ""


def operative_roots(root: ET.Element):
    for collection in root:
        if collection.tag in DOCUMENT_PARTS:
            yield from (part for part in collection if part.tag in TEXT_PARTS)


def provision_location(node: ET.Element, parent: str) -> tuple[str, str, ET.Element | None]:
    if node.tag not in PROVISIONS | CONTAINERS:
        return "", parent, None
    path = identifier(node.get("IdURI", ""))
    number = node.find(f"{LEG}Pnumber")
    label = plain("".join(number.itertext())).strip("(). ") if number is not None else ""
    if node.tag in NESTED_PROVISIONS and parent and re.fullmatch(r"[0-9A-Za-z]+", label):
        # Legacy IdURIs sometimes drop an ancestor number.
        parent = f"{parent}/{label}"
        path = path or parent
    elif node.tag in PROVISIONS:
        parent = path
    return path, parent, number


def render(node: ET.Element, include_act_citations: bool = False,
           retain_unresolved_citations: bool = False) -> tuple[str, tuple[Link, ...]]:
    pieces: list[str] = []
    links: list[Link] = []
    length = 0

    def append(text: str | None) -> None:
        nonlocal length
        if text:
            pieces.append(text)
            length += len(text)

    def visit(element: ET.Element) -> None:
        if element.tag in EXCLUDED:
            return
        start = length
        append(element.text)
        for child in element:
            visit(child)
            append(child.tail)
        target = raw = tag = ""
        if element.tag == f"{LEG}InternalLink":
            target = raw = element.get("Ref", "")
            tag = "InternalLink"
        elif element.tag == f"{LEG}CitationSubRef" or include_act_citations and element.tag == f"{LEG}Citation":
            raw = element.get("URI", "")
            target = official_path(raw)
            tag = element.tag.rsplit("}", 1)[-1]
        if target or (tag and retain_unresolved_citations):
            end = element.get("UpTo", "")
            links.append(Link(target, official_path(end), start, length, tag, raw, end))

    visit(node)
    return "".join(pieces), tuple(links)


def read_document(
    capture: Capture, snapshot: str, include_prospective: bool = False, include_act_citations: bool = False,
    retain_unresolved_citations: bool = False,
) -> Document:
    root = capture.root
    status = root.find(f"./{META}Metadata//{META}DocumentStatus")
    edition = status.get("Value", "") if status is not None else ""
    document = Document(identifier(root.attrib["IdURI"]), capture, edition)
    root_provision = Provision(document.act, EDITION.get(root.get("Status", ""), "present"),
                               root.get("RestrictExtent", ""), "", ())

    def visit(node: ET.Element, parent: Provision, heading: str = "", locator: str = "") -> None:
        if node.tag in EXCLUDED or node.tag == f"{META}Metadata":
            return
        status_name = EDITION.get(node.get("Status", ""), parent.status)
        start = node.get("RestrictStartDate", parent.commencement)
        end = node.get("RestrictEndDate", "")
        if status_name == "present":
            if start and start > snapshot:
                status_name = "prospective"
            elif node.get("Match") == "false" or (end and end <= snapshot):
                status_name = "inactive"
        extent = node.get("RestrictExtent", parent.extent)
        current = Provision(parent.path, status_name, extent, start, parent.commentary)
        if (title := node.find(f"{LEG}Title")) is not None:
            heading = plain(f"{heading} {' '.join(title.itertext())}")

        path, locator, number = provision_location(node, locator)
        if path:
            if not path.startswith(document.act + "/"):
                return
            commentary = () if number is None else tuple(
                item.attrib["Ref"] for item in number.iter(f"{LEG}CommentaryRef") if item.get("Ref")
            )
            if status_name == "present" and node.tag in PROVISIONS and omitted_stub(node):
                status_name = "omitted"
            current = Provision(path, status_name, extent, start, commentary)
            document.add(node, current, locator if node.tag in PROVISIONS else "")

        if node.tag in BLOCKS:
            if current.path != document.act and (
                current.status == "present" or (include_prospective and current.status == "prospective")
            ):
                text, links = render(node, include_act_citations, retain_unresolved_citations)
                if text.strip():
                    document.passages.append(Passage(current, text, links, heading))
            return
        for child in node:
            visit(child, current, heading, locator)

    for body in operative_roots(root):
        visit(body, root_provision)
    return document
