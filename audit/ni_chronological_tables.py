"""Capture and reconcile the publisher's Northern Ireland statutory rules tables."""

import argparse
import fcntl
import gzip
import json
import re
import subprocess
import time
from collections import Counter, defaultdict
from dataclasses import dataclass
from datetime import datetime
from html.parser import HTMLParser
from pathlib import Path
from tempfile import NamedTemporaryFile
from urllib.error import HTTPError, URLError
from urllib.request import Request, urlopen

from .bulk_inputs import digest
from .primary_cohort_sources import manifest_write
from .sources import CACHE, TNA

ROOT = f"{TNA}/changes/chron-tables/ni"
WORK = CACHE / "ni-chronological-tables"
EARLY_CATALOGUE = Path("results/2026-12-11/published-inventory/secondary-archive/1200-1947")
TABLE_TITLE = "Chronological Tables of the Statutory Rules (Northern Ireland)"
TABLE_LINK = re.compile(r"/changes/chron-tables/ni/([1-9]\d*)")
REVOKER = re.compile(r"rev\.\s*(\d{4})\s+No\.\s*(\d+[A-Za-z]?)(?:[.;])?", re.I)
COMMENCEMENT_NUMBER = re.compile(r"(\d+)\(C\.\d+\)")


@dataclass(frozen=True)
class Block:
    tag: str
    number: str
    text: str
    italic: bool


class TableHTML(HTMLParser):
    def __init__(self) -> None:
        super().__init__()
        self.chron_divs = 0
        self.block_tag = None
        self.block_italic = False
        self.number_span_depth = 0
        self.number_parts: list[str] = []
        self.text_parts: list[str] = []
        self.blocks: list[Block] = []
        self.links: set[int] = set()
        self.year_links: dict[int, int] = {}
        self.link_page: int | None = None
        self.link_parts: list[str] = []

    def handle_starttag(self, tag, attrs):
        attributes = dict(attrs)
        if tag == "a" and (match := TABLE_LINK.fullmatch(attributes.get("href") or "")):
            self.link_page = int(match[1])
            self.link_parts = []
            self.links.add(self.link_page)
        if tag == "div" and (self.chron_divs or attributes.get("id") == "chron"):
            self.chron_divs += 1
        if not self.chron_divs:
            return
        if tag in {"h2", "h3", "h4", "p"}:
            if self.block_tag is not None:
                raise ValueError(f"Unexpected nested {tag} in a chronological table")
            self.block_tag = tag
            self.block_italic = False
            self.number_span_depth = 0
            self.number_parts = []
            self.text_parts = []
        if tag == "span" and (self.number_span_depth or
                              "actNumMedium" in (attributes.get("class") or "").split()):
            self.number_span_depth += 1
        if tag in {"i", "em"} and not self.number_span_depth:
            self.block_italic = True

    def handle_endtag(self, tag):
        if tag == "a" and self.link_page is not None:
            label = tidy(self.link_parts)
            if re.fullmatch(r"\d{4}", label):
                year = int(label)
                if self.year_links.setdefault(self.link_page, year) != year:
                    raise ValueError(f"Different years linked to chronological table page {self.link_page}")
            self.link_page = None
        if not self.chron_divs:
            return
        if tag == "span" and self.number_span_depth:
            self.number_span_depth -= 1
        if self.block_tag and tag == self.block_tag:
            self.blocks.append(Block(tag, tidy(self.number_parts), tidy(self.text_parts), self.block_italic))
            self.block_tag = None
        if tag == "div":
            self.chron_divs -= 1

    def handle_data(self, data):
        if self.link_page is not None:
            self.link_parts.append(data)
        if self.block_tag:
            parts = self.number_parts if self.number_span_depth else self.text_parts
            parts.append(data)


def tidy(parts: list[str]) -> str:
    return " ".join("".join(parts).split())


def parse(html: str) -> TableHTML:
    parser = TableHTML()
    parser.feed(html)
    parser.close()
    if parser.chron_divs or parser.block_tag:
        raise ValueError("Unclosed chronological table markup")
    return parser


def read_html(path: Path) -> str:
    return path.read_text(encoding="utf-8-sig")


def capture_page(work: Path, segment: str) -> Path:
    url = f"{ROOT}/{segment}" if segment else ROOT
    path = work / f"{segment or 'contents'}.html"
    if path.is_file():
        return path
    broker = CACHE / "official"
    broker.mkdir(parents=True, exist_ok=True)
    with (broker / "request-clock").open("a+", encoding="utf-8") as clock:
        fcntl.flock(clock.fileno(), fcntl.LOCK_EX)
        if path.is_file():
            return path
        clock.seek(0)
        time.sleep(max(0, 5 - (time.time() - float(clock.read() or 0))))
        clock.seek(0)
        clock.truncate()
        clock.write(str(time.time()))
        clock.flush()
        request = Request(url, headers={"User-Agent": "UK-Legislation-Lean-Audit/0.1"})
        with urlopen(request, timeout=40) as response:
            if response.geturl() != url:
                raise ValueError(f"Unexpected chronological table URL {response.geturl()}")
            data = response.read()
        text = data.decode("utf-8-sig")
        if segment.isdecimal() and (TABLE_TITLE not in text or 'id="chron"' not in text):
            raise ValueError(f"Missing chronological table at {url}")
        if not segment and not parse(text).links:
            raise ValueError(f"Missing official chronological table links at {url}")
        with NamedTemporaryFile(dir=work, delete=False) as temporary:
            temporary.write(data)
        Path(temporary.name).replace(path)
    return path


def capture(work: Path) -> None:
    work.mkdir(parents=True, exist_ok=True)
    try:
        pages = parse(read_html(capture_page(work, ""))).links
    except (URLError, OSError, ValueError) as error:
        if isinstance(error, HTTPError) and error.code in {401, 403, 429}:
            raise
        pages = {int(path.stem) for path in work.glob("*.html") if path.stem.isdecimal()}
        if not pages:
            raise
        print(f"Following verified table navigation after the contents page failed: {error}", flush=True)
    capture_page(work, "intro")
    attempted: set[int] = set()
    while pages - attempted:
        number = min(pages - attempted)
        attempted.add(number)
        try:
            path = capture_page(work, str(number))
        except (URLError, OSError, ValueError) as error:
            if isinstance(error, HTTPError) and error.code in {401, 403, 429}:
                raise
            print(f"Chronological table {number} needs recovery: {error}", flush=True)
            continue
        parsed = parse(read_html(path))
        pages.update(parsed.links)
        print(f"Verified chronological table page {number} of {len(pages)} discovered", flush=True)


def subject_number(label: str) -> str:
    return label.replace(" ", "").upper()


def annotation_kind(notes: list[str], title: str, italic: bool) -> str:
    normalized = [note.removeprefix("-").strip().casefold() for note in notes]
    if "spent" in normalized:
        return "spent"
    if "expired" in normalized:
        return "expired"
    if any(re.match(r"rev\.(?:\s|$)", note) for note in normalized):
        return "revocation_recorded"
    if title.casefold() == "local":
        return "local"
    if italic:
        return "italic_without_classified_ending"
    return "no_classified_ending"


def page_rows(path: Path) -> tuple[dict, list[dict]]:
    html = read_html(path)
    parsed = parse(html)
    if TABLE_TITLE not in html or not parsed.blocks:
        raise ValueError(f"No publisher chronological table in {path}")
    years = []
    records: dict[tuple[int, str], dict] = {}
    unaddressed = []
    previous = None
    for block in parsed.blocks:
        if block.tag.startswith("h") and block.number.isdecimal() and not block.text and (
                1921 <= int(block.number) <= 2100):
            years.append(int(block.number))
            previous = None
        elif block.tag.startswith("h") and block.number and years:
            printed_number = subject_number(block.number)
            commencement = COMMENCEMENT_NUMBER.fullmatch(printed_number)
            number = commencement[1] if commencement else printed_number
            key = (years[-1], number)
            if key in records:
                previous = records[key]
                # The table uses the plain number for later notes under a
                # rule whose title includes a separate commencement number.
                prior_label = previous.get("printed_number", previous["number"])
                if printed_number != prior_label and (commencement or previous["number"] != printed_number):
                    raise ValueError(f"Different printed rule numbers resolve to {key}")
                previous["notes"].append(block.text)
            else:
                previous = {"year": key[0], "number": key[1], "title": block.text,
                            "italic": block.italic, "notes": []}
                if commencement:
                    previous["printed_number"] = printed_number
                records[key] = previous
        elif block.tag == "p" and previous and block.text:
            previous["notes"].append(block.text)
        elif block.text or block.number:
            unaddressed.append({"year": years[-1] if years else None, "number": block.number, "text": block.text})
    if not years or not records:
        raise ValueError(f"No numbered annual register in {path}")
    url = f"{ROOT}/{path.stem}"
    for row in records.values():
        row["table_url"] = url
        row["annotation"] = annotation_kind(row["notes"], row["title"], row["italic"])
        row["cited_revoking_rules"] = [
            {"year": int(m[1]), "number": subject_number(m[2])}
            for note in row["notes"] if (m := REVOKER.fullmatch(note.removeprefix("-").strip()))
        ]
    return {"url": url, "sha256": digest(path), "years": years,
            "keys": len(records), "unaddressed_blocks": unaddressed}, list(records.values())


def early_registrations() -> tuple[str, list[dict]]:
    return catalogue_registrations(EARLY_CATALOGUE, {"nisro"})


def catalogue_registrations(catalogue: Path, series: set[str]) -> tuple[str, list[dict]]:
    coverage = json.loads((catalogue / "coverage.json").read_bytes())
    ledger = catalogue / "registrations.jsonl.gz"
    sha = digest(ledger)
    if sha != coverage["ledgers"][ledger.name]:
        raise ValueError("The secondary archive ledger differs from its checked receipt")
    with gzip.open(ledger, "rt", encoding="utf-8") as stream:
        rows = [json.loads(line) for line in stream]
    ni = [row for row in rows if row["series"] in series]
    if len(ni) != sum(coverage["by_series"].get(name, 0) for name in series):
        raise ValueError("Northern Ireland registration count differs from the checked cohort")
    return sha, ni


READINGS = {
    "spent": ".spent",
    "expired": ".expired",
    "revocation_recorded": ".revocationRecorded",
    "local": ".local",
    "italic_without_classified_ending": ".italicWithoutClassifiedEnding",
    "no_classified_ending": ".noClassifiedEnding",
    "unmatched_number": ".unmatchedNumber",
    "year_missing": ".yearMissing",
}


def reading(entry: dict) -> str:
    if row := entry["table"]:
        return row["annotation"]
    return "unmatched_number" if entry["table_year_captured"] else "year_missing"


def quoted(text: str) -> str:
    return json.dumps(text, ensure_ascii=False)


def candidate_number(candidate: dict) -> str:
    return subject_number(candidate["act"].rsplit("/", 1)[1])


def proof_parts(entries, candidates, ordered):
    if not ordered:
        yield entries, candidates
        return
    entries = sorted(entries, key=lambda row: row["number"]) if entries is not None else None
    candidates = sorted(candidates, key=candidate_number)
    if entries is None:
        for offset in range(0, len(candidates), 40):
            yield None, candidates[offset:offset + 40]
        return
    start = end = 0
    for offset in range(0, len(candidates), 40):
        batch = candidates[offset:offset + 40]
        if offset + len(batch) == len(candidates):
            end = len(entries)
        else:
            maximum = candidate_number(batch[-1])
            while end < len(entries) and entries[end]["number"] <= maximum:
                end += 1
        yield entries[start:end], batch
        start = end


def annotation_excerpt(text: str, *, note: bool = False) -> str:
    # Classification uses short exact labels and the "rev. " prefix.
    # Preserve the leading dash and mark any truncation so a longer
    # note cannot reduce to a short exact label.
    text = text.strip()
    prefix = ""
    if note and text.startswith("-"):
        prefix, text = "- ", text[1:].lstrip()
    return prefix + (text if len(text) <= 8 else text[:8] + "…")


def verify_part(filename, entries, candidates, ordered):
    if entries is None:
        table = "none"
    else:
        encoded = []
        for entry in entries:
            title = annotation_excerpt(entry["title"]) if ordered else entry["title"]
            notes = entry["notes"]
            if ordered:
                notes = list(dict.fromkeys(annotation_excerpt(note, note=True) for note in notes))
            notes = ", ".join(map(quoted, notes))
            italic = "true" if entry["italic"] else "false"
            encoded.append(f"  ⟨{quoted(entry['number'])}, {quoted(title)}, {italic}, [{notes}]⟩")
        table = "some [\n" + ",\n".join(encoded) + "\n]"
    numbers = ", ".join(quoted(candidate_number(entry)) for entry in candidates)
    expected = ", ".join(READINGS[reading(entry)] for entry in candidates)
    compare = "orderedReadings" if ordered else "readings"
    order_proof = (
        "\nexample : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧\n"
        "    strictlyIncreasing catalogueNumbers = true := by decide +kernel\n"
        if ordered else ""
    )
    filename.write_text(f"""import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := {table}
private def catalogueNumbers : List String := [{numbers}]
{order_proof}
example : {compare} table catalogueNumbers = [{expected}] := by decide +kernel
""", encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(filename)], check=True)
    return digest(filename)


def write_proofs(directory: Path, by_year: dict[int, list[dict]], candidate_rows: dict[int, list[dict]],
                 ordered: bool = False) -> dict:
    directory.mkdir(parents=True, exist_ok=True)
    hashes = {}
    for year, candidates in sorted(candidate_rows.items()):
        parts = proof_parts(by_year.get(year), candidates, ordered)
        for index, (entries, batch) in enumerate(parts):
            suffix = f"_{index:02d}" if index else ""
            filename = directory / f"Table{year}{suffix}.lean"
            hashes[filename.name] = verify_part(filename, entries, batch, ordered)
    return hashes


def snapshot(work: Path, output: Path, years: tuple[int, int], catalogues: list[Path] | None = None) -> dict:
    if catalogues:
        candidates = []
        ledgers = {}
        for catalogue in catalogues:
            sha, records = catalogue_registrations(catalogue, {"nisr", "nisro"})
            ledgers[str(catalogue / "registrations.jsonl.gz")] = sha
            candidates.extend(records)
        catalogue_receipts = {
            "catalogue_ledgers": ledgers,
            "model_sha256": digest(Path("UKLaw/Interpretation/HistoricalRuleTables.lean")),
            "reconciler_sha256": digest(Path(__file__)),
        }
    else:
        catalogue_sha, candidates = early_registrations()
        catalogue_receipts = {"catalogue_ledger_sha256": catalogue_sha}
    by_id = {}
    sources = []
    by_year = defaultdict(list)
    contents, intro = work / "contents.html", work / "intro.html"
    index = parse(read_html(contents)).year_links
    coverage = re.search(r"Covering the Legislation to (\d{1,2} \w+ \d{4})\.", read_html(intro))
    if not index or coverage is None:
        raise ValueError("Incomplete official chronological table contents or scope statement")
    cutoff = datetime.strptime(coverage[1], "%d %B %Y").date()
    scoped = {number: year for number, year in index.items() if years[0] <= year <= years[1]}
    for number, year in sorted(scoped.items()):
        path = work / f"{number}.html"
        if not path.is_file():
            continue
        page, rows = page_rows(path)
        if page["years"] != [year]:
            raise ValueError(f"Table page {number} differs from its year in the official contents")
        sources.append(page)
        for row in rows:
            key = (row["year"], row["number"])
            if key in by_id:
                raise ValueError(f"Duplicate numbered rule across pages for {key}")
            by_id[key] = row
            by_year[row["year"]].append(row)
    if not sources:
        raise ValueError("No chronological tables are available for the requested period")
    checked_years = {year for page in sources for year in page["years"]}
    joined = []
    candidate_rows = defaultdict(list)
    identities: set[tuple[int, str]] = set()
    for candidate in candidates:
        _, year, number = candidate["act"].split("/")
        if not years[0] <= int(year) <= years[1]:
            continue
        key = (int(year), subject_number(number))
        if key in identities:
            raise ValueError(f"Two input registrations for the same Northern Ireland number: {key}")
        identities.add(key)
        row = by_id.get(key)
        record = {"act": candidate["act"], "catalogue_title": candidate["title"],
                  "catalogue_source_url": candidate["source_url"],
                  "table": row, "table_year_captured": key[0] in checked_years}
        joined.append(record)
        candidate_rows[key[0]].append(record)
    output.mkdir(parents=True, exist_ok=True)
    manifest_write(output / "registrations-with-table-notes.json", joined)
    summary = {"requested_years": list(years), "table_years": sorted(checked_years), "sources": sources,
               "publisher_cutoff": str(cutoff),
               "publisher_contents": {"url": ROOT, "sha256": digest(contents), "annual_parts": len(index)},
               "publisher_introduction": {"url": f"{ROOT}/intro", "sha256": digest(intro)},
               "missing_listed_years": sorted(set(scoped.values()) - checked_years),
               **catalogue_receipts,
               "table_notes_sha256": digest(output / "registrations-with-table-notes.json"),
               "candidate_registrations": len(joined),
               "annotation_counts": dict(sorted(Counter(map(reading, joined)).items())),
               "lean_proofs": write_proofs(output / "proofs", by_year, candidate_rows, ordered=bool(catalogues))}
    return summary


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("--download", action="store_true")
    mode.add_argument("--snapshot", type=Path)
    parser.add_argument("--years", nargs=2, type=int, default=(1922, 1947))
    parser.add_argument("--work", type=Path, default=WORK)
    parser.add_argument("--catalogue", type=Path, action="append", help="verified secondary catalogue directory")
    args = parser.parse_args()
    if args.download:
        capture(args.work)
        return
    summary = snapshot(args.work, args.snapshot, tuple(args.years), args.catalogue)
    manifest_write(args.snapshot / "coverage.json", summary)
    print(json.dumps({key: value for key, value in summary.items() if key != "sources"}, indent=2))


if __name__ == "__main__":
    main()
