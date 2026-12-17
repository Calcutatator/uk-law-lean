"""Replay the source receipts for a small, individually reviewed case sample."""

import argparse
import json
import re
import subprocess
from datetime import date
from hashlib import sha256
from html.parser import HTMLParser
from pathlib import Path
from unicodedata import normalize
from urllib.request import Request, urlopen
from xml.etree import ElementTree as ET

from .semantic_sources import DATE_WORDS, MONTHS
from .sources import CACHE, OfficialSources

RECEIPTS = Path("results/2026-12-11/judicial-precedent/source-receipts.json")
JUDGMENTS = CACHE / "judicial-precedent-2026-12-11"
LEAN_DATES = Path("UKLaw/Judgments/SourceDates.lean")
AKN = "{http://docs.oasis-open.org/legaldocml/ns/akn/3.0}"


def plain(text: str) -> str:
    return " ".join(normalize("NFKC", text).replace("’", "'").split()).casefold()


class VisibleHTML(HTMLParser):
    blocks = {"div", "p", "section", "li", "td", "h1", "h2", "h3", "h4", "br"}

    def __init__(self) -> None:
        super().__init__()
        self.content: list[str] = []
        self.suppressed: str | None = None

    def handle_starttag(self, tag, attrs):
        if self.suppressed is not None:
            return
        if tag in {"script", "style"}:
            self.suppressed = tag
        elif tag in self.blocks:
            self.content.append("\n")

    def handle_endtag(self, tag):
        if self.suppressed is not None:
            if tag == self.suppressed:
                self.suppressed = None
        elif tag in self.blocks:
            self.content.append("\n")

    def handle_data(self, data):
        if self.suppressed is None:
            self.content.append(data)


def printed_date(value: str, citation_year: int) -> date:
    if match := DATE_WORDS.fullmatch(value):
        day, month, year = match.groups()
        return date(int(year), MONTHS.index(month) + 1, int(day))
    if match := re.fullmatch(r"(\d{1,2})/(\d{1,2})/(\d{2}|\d{4})", value):
        day, month, year = match.groups()
        if len(year) == 2:
            year = str(citation_year // 100) + year
        return date(int(year), int(month), int(day))
    raise ValueError(f"Unrecognized judgment date {value!r}")


def verify_judgment_capture(row: dict, directory: Path) -> None:
    filename = row["file"]
    if not re.fullmatch(r"[A-Za-z0-9]+\.(pdf|html)", filename):
        raise ValueError(f"Unexpected source file {filename!r}")
    path = directory / filename
    raw = path.read_bytes()
    if sha256(raw).hexdigest() != row["sha256"]:
        raise ValueError(f"Reviewed source fingerprint differs at {row['url']}")
    # These two specifically identified Find Case Law records were checked
    # individually. Replay their byte receipts without indexing the collection.
    if row.get("review") == "individual":
        return
    if path.suffix == ".pdf":
        content = subprocess.run(["pdftotext", "-layout", "-", "-"], input=raw,
                                 capture_output=True, check=True).stdout.decode("utf-8")
        pages = content.split("\f")
        header = pages[0]
    else:
        parser = VisibleHTML()
        parser.feed(raw.decode("utf-8"))
        parser.close()
        content = "".join(parser.content)
        pages = [content]
        header = content[:8000]
    for label in (row["citation"], row["printed_date"]):
        if not re.search(r"(?<!\w)" + re.escape(plain(label)) + r"(?!\w)", plain(header)):
            raise ValueError(f"Missing judgment header field {label!r} at {row['url']}")
    for pin in row.get("pins", ()):
        selected = pages[pin["page"] - 1] if "page" in pin else content
        if plain(pin["phrase"]) not in plain(selected):
            raise ValueError(f"Missing text at {row['url']} ({pin['location']})")


def verify_judgment(row: dict, directory: Path) -> date:
    verify_judgment_capture(row, directory)
    value = printed_date(row["printed_date"], int(row["citation"][1:5]))
    if value != date.fromisoformat(row["date"]):
        raise ValueError(f"Reviewed date differs from printed date at {row['url']}")
    return value


def verify_xml(row: dict, sources: OfficialSources) -> None:
    capture = sources.document(row["item"], row["edition"])
    if capture.url != row["url"] or capture.digest != row["sha256"]:
        raise ValueError(f"Reviewed XML fingerprint differs at {capture.url}")
    for pin in row["pins"]:
        matches = [node for node in capture.root.iter() if node.get("id") == pin["id"]]
        if len(matches) != 1 or plain(pin["phrase"]) not in plain("".join(matches[0].itertext())):
            raise ValueError(f"Missing reviewed wording at {capture.url} ({pin['id']})")


def caselaw_paragraphs(directory, name, path, day, passages, download=False, *, metadata_day=None):
    url = f"https://caselaw.nationalarchives.gov.uk/{path}"
    file = directory / f"{name}.data.xml"
    if not file.is_file() and download:
        directory.mkdir(parents=True, exist_ok=True)
        request = Request(f"{url}/data.xml", headers={"User-Agent": "UK-Legislation-Lean-Audit/0.1"})
        with urlopen(request, timeout=30) as response:
            data = response.read()
        ET.fromstring(data)
        file.write_bytes(data)
    raw = file.read_bytes()
    root = ET.fromstring(raw)
    expression = root.find(f".//{AKN}FRBRExpression")
    if (expression.find(AKN + "FRBRuri").get("value") != url
            or expression.find(AKN + "FRBRdate").get("date") != (metadata_day or day)):
        raise ValueError(f"Unexpected judgment identity or date for {url}")
    receipt = {"url": url, "xml_url": f"{url}/data.xml", "date": day, "sha256": sha256(raw).hexdigest(),
               "passages": {number: list(fragments) for number, fragments in passages.items()}}
    if metadata_day:
        header = root.find(f".//{AKN}header")
        rendered, = re.findall(r"\bDate:\s*(\d{2}/\d{2}/\d{4})", " ".join(header.itertext()))
        if printed_date(rendered, int(day[:4])).isoformat() != day:
            raise ValueError(f"The judgment header does not support the corrected date at {url}")
        receipt.update(published_xml_date=metadata_day, printed_date=rendered)
    for number, fragments in passages.items():
        matches = [p for p in root.iter(AKN + "paragraph")
                   if p.findtext(AKN + "num", "").strip().rstrip(".") == number
                   and all(fragment in " ".join(" ".join(p.itertext()).split()) for fragment in fragments)]
        if len(matches) != 1:
            raise ValueError(f"Review paragraph {number} of {url}")
    return receipt


def verify_and_render(receipts: Path, directory: Path, sources: OfficialSources) -> tuple[str, int, int]:
    inventory = json.loads(receipts.read_text(encoding="utf-8"))
    dates: dict[str, date] = {}
    for row in inventory["judgments"]:
        name = row["name"]
        if not re.fullmatch(r"[a-z][A-Za-z0-9]*", name) or name in dates:
            raise ValueError(f"Invalid or duplicate Lean date name {name!r}")
        dates[name] = verify_judgment(row, directory)
    for row in inventory["official_xml"]:
        verify_xml(row, sources)
    declarations = "\n\n".join(
        f"def {name} : Std.Time.PlainDate := ⟨{value.year}, {value.month}, {value.day},"
        " by decide +kernel⟩"
        for name, value in dates.items()
    )
    return (
        "-- Generated by python -m audit.judgment_sources --write.\n"
        "import Std.Time.Date.PlainDate\n\nnamespace UKLaw.Judgments.SourceDates\n\n"
        f"{declarations}\n\nend UKLaw.Judgments.SourceDates\n",
        len(dates), len(inventory["official_xml"]),
    )


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="regenerate the Lean date facts")
    args = parser.parse_args()
    rendered, cases, extracts = verify_and_render(RECEIPTS, JUDGMENTS, OfficialSources(CACHE / "official", offline=True))
    if args.write:
        LEAN_DATES.write_text(rendered, encoding="utf-8")
    elif LEAN_DATES.read_text(encoding="utf-8") != rendered:
        raise ValueError(f"Generated Lean facts are out of date at {LEAN_DATES}")
    print(f"Replayed {cases} judgment receipts and {extracts} official legislation extracts")


if __name__ == "__main__":
    main()
