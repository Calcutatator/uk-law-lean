"""Read the printed scope and identities in the 2023 sunset schedules."""

import re
from urllib.parse import urlsplit

from .clml import plain
from .sources import LEG, identifier


XHTML = "{http://www.w3.org/1999/xhtml}"
WHOLE = re.compile(r"the whole (?:regulations?|order|scheme|rules?|decision)", re.I)
SERIES = {"regulation": "eur", "decision": "eudn"}
UNIT_NUMBER = r"(?:\d+[A-Za-z]?|[IVXLCDM]+)"
CHILDREN = r"(?:\([A-Za-z0-9]+\))*"


def parse_extent(printed: str) -> list[list[str]] | None:
    text = plain(printed).rstrip(".")
    if WHOLE.fullmatch(text):
        return []
    ancestor = []
    if matched := re.fullmatch(r"In Schedule (\d+), (.+)", text, re.I):
        ancestor = ["schedule", matched[1]]
        text = matched[2]
    if suffix := re.fullmatch(r"(.+) and the Schedule", text, re.I):
        text = suffix[1]
    if not (matched := re.fullmatch(r"(regulation|article|part|annex|paragraph)s? (.+)", text, re.I)):
        return None
    unit, terms = matched[1].lower(), matched[2]
    # A paragraph without its ancestor does not identify a provision of an instrument.
    if unit == "paragraph" and not ancestor or ancestor and unit != "paragraph":
        return None
    if suffix and ancestor:
        return None
    result, current = [], None
    for term in re.split(r",\s*|\s+and\s+", terms, flags=re.I):
        if ranged := re.fullmatch(r"(\d+) to (\d+)", term):
            low, high = map(int, ranged.groups())
            if not 0 <= high - low <= 100:
                return None
            result.extend([*ancestor, unit, str(num)] for num in range(low, high + 1))
            current = str(high)
        elif simple := re.fullmatch(rf"({UNIT_NUMBER})({CHILDREN})", term):
            current = simple[1].upper()
            result.append([*ancestor, unit, current, *re.findall(r"\(([^)]+)\)", simple[2])])
        elif current and re.fullmatch(CHILDREN, term) and term:
            result.append([*ancestor, unit, current, *re.findall(r"\(([^)]+)\)", term)])
        else:
            return None
    if suffix:
        result.append(["schedule"])
    return result


def full_year(printed: str) -> int:
    year = int(printed)
    return year if len(printed) == 4 else year + (1900 if year >= 52 else 2000)


def series_id(series: str, year: str, number: str) -> str:
    return f"{series}/{full_year(year)}/{int(number)}"


def eu_title_identifier(printed: str) -> str | None:
    title = plain(printed).strip("\u200b")
    prefix = r"^(?:(?:Council|Commission|Implementing|Delegated) )*"
    if label := re.match(prefix + r"(Regulation|Decision)\s*\([^)]+\)\s+No\.?\s*(\d+)/(\d{2}|\d{4})\b", title, re.I):
        return series_id(SERIES[label[1].lower()], label[3], label[2])
    if label := re.match(prefix + r"(Regulation|Decision)\s*\([^)]+\)\s+(\d{4})/(\d+)\b", title, re.I):
        return series_id(SERIES[label[1].lower()], label[2], label[3])
    if label := re.match(prefix + r"Decision No\.? (\d+)/(\d{4})/(?:EC|EU)\b", title, re.I):
        return series_id("eudn", label[2], label[1])
    if re.match(prefix + r"Decision\b", title, re.I):
        label = re.search(r"\((\d{4}|\d{2})/(\d+)/(?:EEC|EC|EU|Euratom)\)\.?$", title, re.I)
        if label:
            return series_id("eudn", label[1], label[2])
    return None


def table_citation(printed: str) -> str | None:
    code = plain(printed).rstrip(".")
    if domestic := re.fullmatch(r"S\.?I\.?\s*(\d{4})/(\d+)", code, re.I):
        return series_id("uksi", domestic[1], domestic[2])
    if eu := re.fullmatch(r"(EUR|EUDN) (\d+)/(\d+)", code, re.I):
        series, left, right = eu.groups()
        if series.upper() == "EUR" and int(right) >= 1952 and not 1952 <= int(left) <= 2100:
            left, right = right, left
        if (len(left) == 2 or 1952 <= int(left) <= 2100) and len(right) <= 5:
            return series_id(series.lower(), left, right)
    return None


def canonical_link(url: str) -> str | None:
    if urlsplit(url).hostname != "www.legislation.gov.uk":
        return None
    path = identifier(url)
    if old := re.fullmatch(r"european/(regulation|decision)/(\d{4})/(\d+)", path):
        return series_id(SERIES[old[1]], old[2], old[3])
    if known := re.fullmatch(r"(uksi|eur|eudn)/(\d{4})/(\d+)", path):
        return series_id(*known.groups())
    return None


def resolve_citation(title: str, links: list[str], european: bool) -> tuple[str | None, str]:
    if european:
        own = eu_title_identifier(title)
    else:
        label = re.search(r"\((S\.I\.\s*\d{4}/\d+)\)\.?$", title, re.I)
        own = table_citation(label[1]) if label else None
    if own is None:
        return None, "unresolvedIdentifier"
    matching = own in {canonical_link(link) for link in links}
    return own, "linkedPrintedIdentifier" if matching else "printedIdentifier"


def schedule_rows(capture, schedule: str, *, regulatory: bool = False) -> list[dict]:
    root = capture.root
    schedule_nodes = [n for n in root.iter(LEG + "Schedule") if identifier(n.get("IdURI", "")) == schedule]
    if len(schedule_nodes) != 1:
        raise ValueError(f"Expected a single {schedule} in {capture.url}")
    rows = []
    parts = list(schedule_nodes[0].iter(LEG + "Part"))
    expected_parts = 3 if regulatory and schedule.endswith("/1") else 2
    if len(parts) != expected_parts:
        raise ValueError(f"Expected {expected_parts} parts in {schedule}")
    for part_no, part in enumerate(parts, 1):
        part_id = identifier(part.get("IdURI", ""))
        tables = list(part.iter(XHTML + "table"))
        if part_id != f"{schedule}/part/{part_no}" or len(tables) != 1:
            raise ValueError(f"Unexpected table location {part_id!r}")
        entries = tables[0].findall(f"{XHTML}tbody/{XHTML}tr")
        for row_no, entry in enumerate(entries, 1):
            cells = entry.findall(XHTML + "td")
            separate_extent = regulatory and schedule.endswith("/2")
            if len(cells) != 2 + separate_extent:
                raise ValueError(f"Unexpected table columns at {part_id} row {row_no}")
            wording = [plain("".join(cell.itertext())) for cell in cells]
            links = [c.get("URI", "") for c in cells[0].iter(LEG + "Citation")]
            title = wording[0]
            if regulatory:
                item, printed = table_citation(wording[1]), wording[1]
                grade = "printedIdentifier" if item else "unresolvedIdentifier"
                extent = wording[2] if separate_extent else None
            else:
                item, grade = resolve_citation(title, links, part_no == 2)
                printed, extent = None, wording[1]
            scope = parse_extent(extent) if extent is not None else []
            rows.append({"part": part_id, "row": row_no, "title": title, "item": item, "citation": printed,
                         "links": links, "identity": grade, "extent": extent, "scope": scope})
    return rows
