"""Capture the UK Supreme Court's public case docket and judgment links."""

import argparse
import json
import re
import time
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
from html.parser import HTMLParser
from pathlib import Path
from tempfile import NamedTemporaryFile
from threading import Lock
from urllib.error import HTTPError
from urllib.parse import urljoin, urlsplit
from urllib.request import Request, urlopen
from xml.etree import ElementTree as ET

COURT = "https://supremecourt.uk"
SOURCE = Path(".audit-cache/uksc-catalogue")
RESULT = Path("results/2026-12-11/supreme-court-catalogue")
CASE_ID = r"uksc-\d{4}-\d{4}(?:-[a-z])?"
SITEMAP = "{http://www.sitemaps.org/schemas/sitemap/0.9}"
FIELDS = {"case-id": "p", "case-title": "h1", "case-status": "div", "date-of-issue": "p",
          "judgment-date": "p", "neutral-citation-number": "p", "pta-decision-date": "p", "pta-outcome": "p"}
JUDGMENT_LINKS = {"judgment-pdf", "judgment-on-bailii-link", "judgment-on-tna-link", "judgment-html"}


def sitemap_paths(raw: bytes) -> tuple[list[str], list[str]]:
    root = ET.fromstring(raw)
    if root.tag != f"{SITEMAP}urlset":
        raise ValueError("Expected a URL sitemap from the Supreme Court")
    paths = [location.text.removeprefix(COURT) for location in root.iter(f"{SITEMAP}loc")
             if location.text and location.text.startswith(COURT + "/cases/")]
    dockets = sorted(path for path in paths if re.fullmatch(f"/cases/{CASE_ID}", path))
    judgments = sorted(path for path in paths if re.fullmatch(f"/cases/judgments/{CASE_ID}", path))
    if not dockets or len(set(dockets)) != len(dockets) or len(set(judgments)) != len(judgments):
        raise ValueError("Empty or duplicate case listings in the court sitemap")
    return dockets, judgments


class CourtCapture:
    def __init__(self) -> None:
        self.lock = Lock()
        self.next_request = 0.0
        self.stopped = False

    def read(self, url: str, destination: Path) -> bytes:
        if destination.exists():
            return destination.read_bytes()
        with self.lock:
            if self.stopped:
                raise RuntimeError("Stopped after the court declined a request")
            time.sleep(max(0, self.next_request - time.monotonic()))
            self.next_request = time.monotonic() + 0.6
        request = Request(url, headers={"User-Agent": "UK-Legislation-Lean-Audit/0.1"})
        try:
            with urlopen(request, timeout=16) as response:
                if response.geturl() != url:
                    raise ValueError(f"Unexpected destination {response.geturl()}")
                raw = response.read()
        except HTTPError as error:
            if error.code in (403, 429):
                with self.lock:
                    self.stopped = True
                raise RuntimeError(f"Court returned HTTP {error.code} for {url}") from error
            raise
        destination.parent.mkdir(parents=True, exist_ok=True)
        with NamedTemporaryFile(dir=destination.parent, delete=False) as temp:
            temp.write(raw)
        Path(temp.name).replace(destination)
        return raw


def download(directory: Path) -> None:
    capture = CourtCapture()
    paths, _ = sitemap_paths(capture.read(COURT + "/sitemap.xml", directory / "sitemap.xml"))
    capture.read(COURT + "/cases", directory / "catalogue-1.html")
    capture.read(COURT + "/robots.txt", directory / "robots.txt")
    pending = [path for path in paths if not docket_capture(directory, path).exists()]
    print(f"Capturing {len(pending)} outstanding pages from {len(paths)} case listings", flush=True)

    def read_docket(path: str) -> str | None:
        try:
            capture.read(COURT + path, docket_capture(directory, path))
        except (OSError, ValueError) as error:
            return f"{path}: {error}"
        return None

    failures = []
    with ThreadPoolExecutor(max_workers=4) as executor:
        for index, failure in enumerate(executor.map(read_docket, pending), 1):
            if failure:
                failures.append(failure)
                print(failure, flush=True)
            if index % 100 == 0:
                print(f"Processed {index} of {len(pending)} outstanding pages", flush=True)
    print(f"{len(paths) - len(failures)} captured case pages", flush=True)


def docket_capture(directory: Path, path: str) -> Path:
    return directory / "dockets" / (path.rsplit("/", 1)[-1] + ".html")


def docket_key(path: str) -> str:
    return path.rsplit("/", 1)[-1]


def tidy(value: str) -> str:
    return " ".join(value.split())


class DocketHTML(HTMLParser):
    def __init__(self) -> None:
        super().__init__()
        self.fields: dict[str, list[str]] = {}
        self.field: tuple[str, str] | None = None
        self.parts: list[str] = []
        self.in_case = False
        self.judgments: list[dict[str, str]] = []
        self.related: list[str] = []

    def handle_starttag(self, tag, attrs):
        attributes = dict(attrs)
        identity = attributes.get("id", "")
        if tag == "main" and identity == "case-details":
            self.in_case = True
        if not self.in_case:
            return
        if FIELDS.get(identity) == tag:
            if self.field is not None:
                raise ValueError(f"Nested docket field {identity!r}")
            self.field = (identity, tag)
            self.parts = []
        if tag == "br" and self.field:
            self.parts.append("\n")
        if tag != "a" or not attributes.get("href"):
            return
        href = urljoin(COURT, attributes["href"])
        if identity in JUDGMENT_LINKS and urlsplit(href).scheme in {"http", "https"}:
            self.judgments.append({"label": identity, "url": href})
        if attributes.get("aria-label", "").startswith("Linked case."):
            path = urlsplit(href).path
            if re.fullmatch(f"/cases/{CASE_ID}", path):
                self.related.append(docket_key(path))

    def handle_endtag(self, tag):
        if self.field and self.field[1] == tag:
            key = self.field[0]
            value = tidy("".join(self.parts))
            previous = self.fields.setdefault(key, [])
            if value and value not in previous:
                previous.append(value)
            self.field = None
        if tag == "main":
            self.in_case = False

    def handle_data(self, data):
        if self.field:
            self.parts.append(data)


def citations_in(label: str) -> tuple[list[str], list[str]]:
    """Resolve explicit citations and conjunct numerals with one stated year."""
    citations, unresolved = [], []
    year = None
    for token in re.split(r"\s*(?:\band\b|[&,;/])\s*", label, flags=re.IGNORECASE):
        token = token.strip()
        if not token:
            continue
        full = re.fullmatch(r"\[(\d{4})\]\s*UKSC\s+(\d+)", token)
        if full:
            year, number = full.groups()
        elif year and re.fullmatch(r"\d{1,3}", token):
            number = token
        else:
            unresolved.append(token)
            year = None
            continue
        citations.append(f"[{year}] UKSC {int(number)}")
    return sorted(set(citations)), unresolved


def read_docket(directory: Path, path: str, html_paths: set[str]) -> dict:
    key = docket_key(path)
    row: dict = {"key": key, "url": COURT + path}
    html_path = "/cases/judgments/" + key
    row["court_judgment_page"] = COURT + html_path if html_path in html_paths else None
    try:
        raw = docket_capture(directory, path).read_bytes()
    except FileNotFoundError:
        return row | {"unread": "No cached official docket page"}
    row["sha256"] = sha256(raw).hexdigest()
    parser = DocketHTML()
    try:
        parser.feed(raw.decode("utf-8"))
        parser.close()
    except ValueError as error:
        return row | {"unread": str(error)}
    fields = parser.fields
    for field in ("case-id", "case-title", "case-status", "date-of-issue"):
        if len(fields.get(field, [])) > 1:
            return row | {"unread": f"Conflicting readings for docket field {field!r}"}
    docket_id = next(iter(fields.get("case-id", [])), "")
    if docket_id.casefold().replace("/", "-") != key:
        return row | {"unread": f"Unexpected published case ID {docket_id!r}"}
    if not fields.get("case-title"):
        return row | {"unread": "Missing the case title"}
    labels = fields.get("neutral-citation-number", [])
    parsed = [citations_in(label) for label in labels]
    return row | {
        "case_id": docket_id,
        "title": fields["case-title"][0],
        "case_status": next(iter(fields.get("case-status", [])), None),
        "issued": next(iter(fields.get("date-of-issue", [])), None),
        "judgment_dates": fields.get("judgment-date", []),
        "neutral_citation_labels": labels,
        "neutral_citations": sorted({citation for citations, _ in parsed for citation in citations}),
        "unparsed_citations": [token for _, tokens in parsed for token in tokens],
        "permission_to_appeal_dates": fields.get("pta-decision-date", []),
        "permission_to_appeal_outcomes": fields.get("pta-outcome", []),
        "judgment_links": parser.judgments,
        "linked_dockets": sorted(set(parser.related)),
    }


def catalogue(directory: Path) -> dict:
    sitemap = (directory / "sitemap.xml").read_bytes()
    listing = (directory / "catalogue-1.html").read_bytes()
    counts = re.findall(r"\b([\d,]+) Cases</h2>", listing.decode("utf-8"))
    if len(counts) != 1:
        raise ValueError("Missing or ambiguous docket count on the court's listing")
    advertised = int(counts[0].replace(",", ""))
    paths, judgments = sitemap_paths(sitemap)
    html_paths = set(judgments)
    rows = [read_docket(directory, path, html_paths) for path in paths]
    citation_dockets = defaultdict(list)
    pdf_dockets = defaultdict(set)
    for row in rows:
        for citation in row.get("neutral_citations", []):
            citation_dockets[citation].append(row["key"])
        for pdf in court_pdfs(row):
            pdf_dockets[pdf].add(row["key"])
    decided = [row for row in rows if row.get("case_status") == "Judgment given"]
    all_keys = {row["key"] for row in rows}
    return {
        "listing": {"url": COURT + "/cases", "sha256": sha256(listing).hexdigest(), "count": advertised},
        "sitemap": {"url": COURT + "/sitemap.xml", "sha256": sha256(sitemap).hexdigest(),
                    "judgment_paths": judgments},
        "summary": {
            "docket_paths": len(paths),
            "unread": [row["key"] for row in rows if "unread" in row],
            "statuses": dict(sorted(Counter(row["case_status"] for row in rows if row.get("case_status")).items())),
            "dockets_without_status_label": [row["key"] for row in rows if "case_status" in row and not row["case_status"]],
            "distinct_court_pdf_urls": len(pdf_dockets),
            "unique_citations": len(citation_dockets),
            "citations_with_multiple_dockets": sum(len(keys) > 1 for keys in citation_dockets.values()),
            "dockets_with_multiple_citations": sum(len(row.get("neutral_citations", [])) > 1 for row in rows),
            "unparsed_citation_labels": [row["key"] for row in rows if row.get("unparsed_citations")],
            "decided_without_citation": [row["key"] for row in decided if not row["neutral_citations"]],
            "decided_without_date": [row["key"] for row in decided if not row["judgment_dates"]],
            "decided_without_court_copy": [row["key"] for row in decided if not has_court_copy(row)],
            "judgment_paths_without_docket": [path for path in judgments if docket_key(path) not in all_keys],
            "linked_keys_outside_sitemap": sorted({key for row in rows for key in row.get("linked_dockets", [])}
                                                 - all_keys),
        },
        "court_pdf_dockets": {url: sorted(keys) for url, keys in sorted(pdf_dockets.items())},
        "dockets": rows,
    }


def has_court_copy(row: dict) -> bool:
    return bool(row["court_judgment_page"]) or has_court_pdf(row)


def has_court_pdf(row: dict) -> bool:
    return bool(court_pdfs(row))


def court_pdfs(row: dict) -> list[str]:
    return [link["url"] for link in row.get("judgment_links", []) if link["label"] == "judgment-pdf"
            and urlsplit(link["url"]).hostname in {"supremecourt.uk", "www.supremecourt.uk"}]


def docket_code(key: str) -> int:
    prefix, year, number, *suffix = key.casefold().replace("/", "-").split("-")
    if prefix != "uksc":
        raise ValueError(f"Not a Supreme Court docket key: {key!r}")
    suffix_code = ord(suffix[0]) - ord("a") + 1 if suffix else 0
    return int(year) * 1000000 + int(number) * 100 + suffix_code


def citation_code(citation: str) -> int:
    year, _, number = citation.split()
    if not 1 <= int(number) < 1000:
        raise ValueError(f"Citation number cannot be encoded: {citation!r}")
    return int(year[1:-1]) * 1000 + int(number)


def lean_list(values) -> str:
    return "[" + ", ".join(str(value) for value in values) + "]"


def lean_bool(value: bool) -> str:
    return "true" if value else "false"


def lean_docket(row: dict) -> str:
    printed = "none" if "unread" in row else f"(some {docket_code(row['case_id'])})"
    citations = sorted(citation_code(citation) for citation in row.get("neutral_citations", []))
    label = json.dumps(row.get("case_status") or "", ensure_ascii=False)
    return (
        f"  ⟨{docket_code(row['key'])}, {printed}, {label}, {lean_bool(bool(row.get('judgment_dates')))}, "
        f"{lean_bool(has_court_pdf(row))}, {lean_list(citations)}, {lean_bool(bool(row.get('unparsed_citations')))}⟩"
    )


def lean_certificate(record: dict) -> str:
    summary = record["summary"]
    status_counts = summary["statuses"]
    rows = ",\n".join(lean_docket(row) for row in record["dockets"])
    html_codes = sorted(docket_code(docket_key(path)) for path in record["sitemap"]["judgment_paths"])
    expected_counts = lean_list(f"({json.dumps(status)}, {count})" for status, count in status_counts.items())
    expected_totals = [
        status_counts.get("Judgment given", 0), summary["unique_citations"],
        summary["citations_with_multiple_dockets"], summary["dockets_with_multiple_citations"],
        len(summary["unparsed_citation_labels"]), len(summary["decided_without_citation"]),
        len(summary["decided_without_date"]), len(summary["decided_without_court_copy"]),
    ]
    return (
        "-- Generated by python -m audit.uksc_catalogue --write.\n"
        "import UKLaw.Judgments.SupremeCourtCatalogue\n\n"
        "namespace UKLaw.Judgments.SupremeCourtCatalogue.December2026\n\n"
        "set_option maxRecDepth 15000\nset_option maxHeartbeats 0\n\n"
        f"def dockets : List Docket := [\n{rows}\n]\n\n"
        f"def htmlPages : Array Nat := #{lean_list(html_codes)}\n\n"
        "theorem publishedDocketsReconcile :\n"
        f"    reconcile {record['listing']['count']} dockets htmlPages = true := by decide +kernel\n\n"
        "theorem publishedStatusesReconcile :\n"
        f"    statusCountsAgree dockets {expected_counts} {len(summary['dockets_without_status_label'])} = true := by decide +kernel\n\n"
        "theorem neutralCitationsAreValid :\n"
        "    citationListsValid dockets 2009 2026 = true := by decide +kernel\n\n"
        "theorem citationAndJudgmentCountsReconcile :\n"
        f"    totals dockets htmlPages = ⟨{', '.join(map(str, expected_totals))}⟩ := by decide +kernel\n\n"
        "end UKLaw.Judgments.SupremeCourtCatalogue.December2026\n"
    )


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--download", action="store_true", help="capture missing docket pages")
    parser.add_argument("--write", action="store_true", help="write the inventory and generate the Lean inputs")
    parser.add_argument("--check", action="store_true", help="check existing results against the offline cache")
    parser.add_argument("--cache", type=Path, default=SOURCE)
    parser.add_argument("--result", type=Path, default=RESULT)
    args = parser.parse_args()
    if args.download:
        download(args.cache)
    if args.check or args.write:
        record = catalogue(args.cache)
        serialized = json.dumps(record, ensure_ascii=False, indent=2) + "\n"
        certificate = lean_certificate(record)
        if record["summary"]["unread"]:
            raise ValueError(f"Unreconciled court dockets: {record['summary']['unread']}")
        if args.write:
            args.result.mkdir(parents=True, exist_ok=True)
            (args.result / "catalogue.json").write_text(serialized, encoding="utf-8")
            (args.result / "Catalogue.lean").write_text(certificate, encoding="utf-8")
        if args.check:
            if (args.result / "catalogue.json").read_text(encoding="utf-8") != serialized:
                raise ValueError("The archived court pages and docket inventory differ")
            if (args.result / "Catalogue.lean").read_text(encoding="utf-8") != certificate:
                raise ValueError("The Lean catalogue certificate is out of date")
        print(json.dumps(record["summary"], ensure_ascii=False))


if __name__ == "__main__":
    main()
