"""Capture the court-hosted judgments listed in the archived UKSC catalogue."""

import argparse
import json
import re
import subprocess
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
from dataclasses import dataclass
from hashlib import sha256
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import urlsplit

from .uksc_catalogue import CASE_ID, COURT, CourtCapture, docket_key, tidy
from .uksc_catalogue import RESULT as CATALOGUE_DIR

SOURCE = Path(".audit-cache/uksc-judgments")
RESULT = Path("results/2026-12-11/supreme-court-judgments")
INVENTORY = Path("results/2026-12-11/published-inventory")
TITLES = [INVENTORY / cohort / "registrations.jsonl" for cohort in ("", "expanded", "historical")]
NEUTRAL = re.compile(
    r"\[\s*(\d{4})\s*\]\s*(UKSC|UKHL|UKPC|EWCA\s+(?:Civ|Crim)|EWHC|NICA|NIQB|NIKB|"
    r"CSIH|CSOH|HCJAC|SAC\s+(?:Civ|Crim)|EAT|UKUT)\s+(\d{1,5})\b"
)
WORD = re.compile(r"[^\W_]+")
YEAR = re.compile(r"[12]\d{3}\Z")
LETTERED_PARAGRAPH = re.compile(r"^(\d{1,4})\.\s+\S")
UKSC_CAPTION = re.compile(r"\[\d{4}\]\s*UKSC\s+\d{1,5}\Z")
HTML_BLOCKS = {"p", "h1", "h2", "h3", "h4", "h5", "h6", "li", "td", "th", "br", "blockquote"}


@dataclass(frozen=True)
class Publication:
    url: str
    format: str
    dockets: tuple[str, ...]

    def path(self, directory: Path) -> Path:
        return directory / (sha256(self.url.encode()).hexdigest() + "." + self.format)


def publications(catalogue: dict) -> list[Publication]:
    result = []
    for path in catalogue["sitemap"]["judgment_paths"]:
        if not re.fullmatch(f"/cases/judgments/{CASE_ID}", path):
            raise ValueError(f"Invalid court judgment path {path!r}")
        result.append(Publication(COURT + path, "html", (docket_key(path),)))
    for url, dockets in catalogue["court_pdf_dockets"].items():
        parsed = urlsplit(url)
        if (parsed.scheme != "https" or parsed.netloc != "supremecourt.uk" or parsed.query or parsed.fragment
                or not re.fullmatch(r"/uploads/[^/]+\.pdf", parsed.path, re.IGNORECASE)):
            raise ValueError(f"Unexpected court PDF URL {url!r}")
        result.append(Publication(url, "pdf", tuple(dockets)))
    if len({record.url for record in result}) != len(result):
        raise ValueError("Duplicated judgment publication URL")
    return result


def download(records: list[Publication], directory: Path) -> None:
    pending = [record for record in records if not record.path(directory).exists()]
    capture = CourtCapture()
    print(f"Capturing {len(pending)} outstanding court publications of {len(records)}", flush=True)

    def fetch(record: Publication) -> str | None:
        try:
            capture.read(record.url, record.path(directory))
        except (OSError, ValueError) as error:
            return f"{record.url}: {error}"
        return None

    failures = 0
    with ThreadPoolExecutor(max_workers=4) as executor:
        for index, failure in enumerate(executor.map(fetch, pending), 1):
            if failure:
                failures += 1
                print(failure, flush=True)
            if index % 100 == 0:
                print(f"Processed {index} of {len(pending)} outstanding publications", flush=True)
    print(f"{len(records) - failures} captured court publications", flush=True)


def neutral_mentions(text: str):
    for year, court, number in NEUTRAL.findall(text):
        yield f"[{year}] {tidy(court)} {int(number)}"


class TitleIndex:
    """Resolve the longest matching title ending in the written year."""

    def __init__(self, registrations: list[Path]):
        titles: dict[tuple[str, ...], set[str]] = defaultdict(set)
        self.receipts = []
        for path in registrations:
            data = path.read_bytes()
            self.receipts.append({"path": str(path), "sha256": sha256(data).hexdigest()})
            for line in data.splitlines():
                row = json.loads(line)
                title = tuple(WORD.findall(row["title"].casefold()))
                if len(title) > 2 and YEAR.fullmatch(title[-1]):
                    titles[title].add(row["act"])
        self.endings = defaultdict(list)
        for title, identifiers in titles.items():
            self.endings[title[-2:]].append((title, sorted(identifiers)))
        for ending in self.endings.values():
            ending.sort(key=lambda pair: (-len(pair[0]), pair[0]))
        self.titles = len(titles)

    def mentions(self, text: str):
        terms = list(WORD.finditer(text))
        words = [term[0].casefold() for term in terms]
        for position, word in enumerate(words[1:], 1):
            if not YEAR.fullmatch(word):
                continue
            for title, identifiers in self.endings.get((words[position - 1], word), ()):
                start = position + 1 - len(title)
                if start >= 0 and tuple(words[start:position + 1]) == title:
                    yield text[terms[start].start():terms[position].end()], identifiers
                    break


class JudgmentHTML(HTMLParser):
    def __init__(self) -> None:
        super().__init__()
        self.in_article = False
        self.in_body = False
        self.in_heading = False
        self.in_citation = False
        self.citation: list[str] = []
        self.blocks: list[str] = []
        self.current: list[str] = []

    def flush(self) -> None:
        value = tidy("".join(self.current))
        if value:
            self.blocks.append(value)
        self.current = []

    def handle_starttag(self, tag, attrs):
        identity = dict(attrs).get("id", "")
        if tag == "article" and identity == "article":
            self.in_article = True
        if not self.in_article:
            return
        if tag == "p" and identity == "neutral-citation-number" and not self.in_body:
            self.in_citation = True
        if tag == "h3" and identity == "judgment-details":
            self.in_heading = True
        if self.in_body and tag in HTML_BLOCKS:
            self.flush()

    def handle_endtag(self, tag):
        if tag == "h3" and self.in_heading:
            self.in_heading = False
            self.in_body = True
        if tag == "p":
            self.in_citation = False
        if self.in_body and tag in HTML_BLOCKS:
            self.flush()
        if tag == "article" and self.in_article:
            self.flush()
            self.in_article = False
            self.in_body = False

    def handle_data(self, data):
        if self.in_citation:
            self.citation.append(data)
        if self.in_body:
            self.current.append(data)


def pdf_units(raw: bytes) -> tuple[list[tuple[int, str]], list[str]]:
    if not raw.startswith(b"%PDF-"):
        raise ValueError("Court upload has no PDF header")
    process = subprocess.run(["pdftotext", "-layout", "-enc", "UTF-8", "-", "-"], input=raw,
                             capture_output=True, check=True, timeout=30)
    pages = process.stdout.decode("utf-8").split("\f")
    if pages[-1] == "" or not pages[-1].strip():
        pages.pop()
    if not pages:
        raise ValueError("The PDF yielded no text pages")
    first_page = re.split(r"^\s*(?:on appeal from\b|on a reference from\b|judgment\s*$)",
                          pages[0], maxsplit=1, flags=re.MULTILINE | re.IGNORECASE)[0]
    headings = [(1, first_page)]
    for number, page in enumerate(pages[1:], 2):
        front = [line.strip() for line in page.splitlines() if line.strip()][:8]
        if "JUDGMENT" in front:
            headings.extend((number, line) for line in front[:front.index("JUDGMENT")] if UKSC_CAPTION.fullmatch(line))
    units = [tidy(page.replace("\u00ad", "")) for page in pages]
    if not any(units):
        raise ValueError("The PDF has no machine-readable text")
    return headings, units


def html_units(raw: bytes) -> tuple[str, list[str]]:
    parser = JudgmentHTML()
    parser.feed(raw.decode("utf-8"))
    parser.close()
    if not parser.blocks:
        raise ValueError("No judgment text blocks inside the published judgment section")
    return tidy("".join(parser.citation)), parser.blocks


def read_publication(record: Publication, directory: Path, expected: set[str], titles: TitleIndex) -> dict:
    result = {"url": record.url, "format": record.format, "dockets": list(record.dockets),
              "expected_uksc": sorted(expected)}
    try:
        raw = record.path(directory).read_bytes()
    except FileNotFoundError:
        return result | {"unread": "Publication bytes unavailable"}
    result["sha256"] = sha256(raw).hexdigest()
    try:
        if record.format == "pdf":
            headings, units = pdf_units(raw)
        else:
            header, units = html_units(raw)
            headings = [(None, header)]
    except (ValueError, subprocess.SubprocessError) as error:
        return result | {"unread": str(error)}
    heading_locations = [
        {"page": page, "citation": citation}
        for page, heading in headings for citation in neutral_mentions(heading) if "] UKSC " in citation
    ]
    header_citations = sorted({location["citation"] for location in heading_locations})
    sightings, statutes = [], []
    for ordinal, unit in enumerate(units, 1):
        location = {"page" if record.format == "pdf" else "block": ordinal}
        if record.format == "html" and (match := LETTERED_PARAGRAPH.match(unit)):
            location["printed_number"] = int(match[1])
        mentions = Counter(neutral_mentions(unit))
        sightings.extend(location | {"citation": citation, "occurrences": count} for citation, count in sorted(mentions.items()))
        statutes.extend(location | {"title": text, "candidate_registrations": ids} for text, ids in titles.mentions(unit))
    return result | {
        "header_uksc": header_citations,
        "heading_locations": heading_locations,
        "matching_uksc": sorted(expected.intersection(header_citations)),
        "text_units": len(units),
        "empty_text_units": sum(not unit for unit in units),
        "case_citations": sightings,
        "legislative_titles": statutes,
    }


def study(catalogue: dict, directory: Path, titles: TitleIndex) -> dict:
    by_docket = {row["key"]: set(row["neutral_citations"]) for row in catalogue["dockets"]}
    recorded_citations = set().union(*by_docket.values())
    records = publications(catalogue)

    def read(pub: Publication) -> dict:
        expected = set().union(*(by_docket[key] for key in pub.dockets))
        return read_publication(pub, directory, expected, titles)

    with ThreadPoolExecutor(max_workers=4) as executor:
        rows = list(executor.map(read, records))
    confirmed_citations = {citation for row in rows for citation in row.get("matching_uksc", ())}
    mentions = Counter()
    statutes = Counter()
    for row in rows:
        for evidence in row.get("case_citations", []):
            mentions[evidence["citation"]] += evidence["occurrences"]
        statutes.update(tuple(evidence["candidate_registrations"]) for evidence in row.get("legislative_titles", []))
    linked = {cite: count for cite, count in mentions.items() if cite in recorded_citations}
    absent_from_catalogue = sorted(cite for cite in mentions if "] UKSC " in cite and cite not in recorded_citations)
    summary = {
        "publications": len(rows),
        "read_html": sum(row["format"] == "html" and "unread" not in row for row in rows),
        "read_pdf": sum(row["format"] == "pdf" and "unread" not in row for row in rows),
        "uncaptured": [row["url"] for row in rows if "sha256" not in row],
        "unread": [row["url"] for row in rows if "unread" in row],
        "publications_with_matching_heading": sum(bool(row.get("matching_uksc")) for row in rows),
        "distinct_catalogue_citations_identified": len(confirmed_citations),
        "catalogue_citations_without_matching_heading": sorted(recorded_citations - confirmed_citations),
        "neutral_citation_occurrences": sum(mentions.values()),
        "catalogued_uksc_citation_occurrences": sum(linked.values()),
        "distinct_uksc_citation_targets_absent_from_catalogue": absent_from_catalogue,
        "legislative_title_occurrences": sum(statutes.values()),
        "unambiguous_title_occurrences": sum(count for ids, count in statutes.items() if len(ids) == 1),
        "distinct_identified_legislative_registrations": sum(len(ids) == 1 for ids in statutes),
    }
    return {"summary": summary, "title_source_receipts": titles.receipts, "title_keys": titles.titles,
            "publication_index_citations": sorted(recorded_citations), "publications": rows}


def lean_list(values) -> str:
    return "[" + ", ".join(map(str, values)) + "]"


def uksc_mentions(row: dict) -> Counter:
    result = Counter()
    for sighting in row.get("case_citations", []):
        if "] UKSC " in sighting["citation"]:
            result[sighting["citation"]] += sighting["occurrences"]
    return result


def verify_reviewed_citations(findings: list[dict], rows: list[dict]) -> None:
    by_url = {row["url"]: row for row in rows}
    for finding in findings:
        source = by_url[finding["citing_url"]]
        if finding["citing_judgment"] not in source["matching_uksc"] or not any(
            mention.get("page") == finding["page"] and mention["citation"] == finding["printed"]
            for mention in source["case_citations"]
        ):
            raise ValueError(f"Reviewed citation absent from {finding['citing_url']}")
        target = by_url.get(finding["official_target_url"])
        if target is not None and finding["correct_citation"] not in target["matching_uksc"]:
            raise ValueError(f"The reviewed target has a different heading at {finding['official_target_url']}")


def certificate(study_record: dict) -> str:
    known = set(study_record["publication_index_citations"])
    sources = study_record["publications"]
    mentions = [uksc_mentions(row) for row in sources]
    all_citations = sorted(known | {value for row in sources for value in row.get("header_uksc", [])}
                           | {value for cited in mentions for value in cited})
    rank = {citation: number for number, citation in enumerate(all_citations)}
    mask = sum(1 << rank[citation] for citation in known)
    batches = []
    for start in range(0, len(sources), 64):
        lines, totals = [], [0, 0, 0, 0, 0]
        cohort = sources[start:start + 64]
        for index, row in enumerate(cohort, start):
            by_citation = mentions[index]
            printed = lean_list(f"({rank[citation]}, {count})" for citation, count in sorted(by_citation.items()))
            expected = lean_list(rank[citation] for citation in row["expected_uksc"])
            heading = lean_list(rank[citation] for citation in row.get("header_uksc", []))
            html = row["format"] == "html"
            units = f"(some {row['text_units']})" if "text_units" in row else "none"
            lines.append(f"  ⟨{index}, {str(html).lower()}, {units}, {expected}, {heading}, {printed}⟩")
            totals[0 if html else 1] += "unread" not in row
            totals[2] += bool(row.get("matching_uksc"))
            totals[3] += sum(by_citation.values())
            totals[4] += sum(count for citation, count in by_citation.items() if citation in known)
        name = f"group{len(batches)}"
        rows = ",\n".join(lines)
        code = (
            f"def {name} : List Publication := [\n{rows}\n]\n\n"
            f"theorem {name}Checks : valid catalogue {name} = true ∧\n"
            f"    counts catalogue {name} = ⟨{', '.join(map(str, totals))}⟩ := by decide +kernel\n"
        )
        batches.append((name, code))
    checks = "\n".join(code for _, code in batches)
    groups = lean_list(name for name, _ in batches)
    identified = study_record["summary"]["distinct_catalogue_citations_identified"]
    return (
        "-- Generated by python -m audit.uksc_judgments --write.\n"
        "import UKLaw.Judgments.SupremeCourtJudgments\n\n"
        "namespace UKLaw.Judgments.SupremeCourtJudgments.December2026\n\n"
        "set_option maxRecDepth 15000\nset_option maxHeartbeats 0\n\n"
        f"def catalogue : Nat := {mask}\n\n{checks}\n"
        f"def sources : List Publication := {groups}.flatten\n\n"
        f"theorem everyPublicationCovered : (sources.map (·.index)) = List.range {len(sources)} := by decide +kernel\n\n"
        f"theorem headingsCoverCatalogueCitations : confirmedIdentities sources = {identified} := by decide +kernel\n\n"
        "end UKLaw.Judgments.SupremeCourtJudgments.December2026\n"
    )


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--download", action="store_true")
    parser.add_argument("--write", action="store_true")
    parser.add_argument("--check", action="store_true")
    parser.add_argument("--cache", type=Path, default=SOURCE)
    parser.add_argument("--catalogue", type=Path, default=CATALOGUE_DIR / "catalogue.json")
    parser.add_argument("--result", type=Path, default=RESULT)
    args = parser.parse_args()
    raw_catalogue = args.catalogue.read_bytes()
    record = json.loads(raw_catalogue)
    if args.download:
        download(publications(record), args.cache)
    if args.write or args.check:
        result = study(record, args.cache, TitleIndex(TITLES))
        result["catalogue_sha256"] = sha256(raw_catalogue).hexdigest()
        reviewed = args.result / "reviewed-citations.json"
        if reviewed.exists():
            findings = reviewed.read_bytes()
            verify_reviewed_citations(json.loads(findings), result["publications"])
            result["reviewed_citations_sha256"] = sha256(findings).hexdigest()
        index = {key: value for key, value in result.items() if key != "publications"}
        artifacts = {
            "coverage.json": json.dumps(index, ensure_ascii=False, indent=2) + "\n",
            "publications.jsonl": "".join(json.dumps(row, ensure_ascii=False) + "\n" for row in result["publications"]),
            "Judgments.lean": certificate(result),
        }
        for name, value in artifacts.items():
            path = args.result / name
            if args.write:
                args.result.mkdir(parents=True, exist_ok=True)
                path.write_text(value, encoding="utf-8")
            elif path.read_text(encoding="utf-8") != value:
                raise ValueError(f"Archived sources differ from the record at {path}")
        preview = {key: len(value) if isinstance(value, list) else value for key, value in result["summary"].items()}
        print(json.dumps(preview), flush=True)


if __name__ == "__main__":
    main()
