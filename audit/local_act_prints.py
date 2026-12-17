"""Recover official original prints for named gaps in the modern primary catalogue."""

import argparse
import csv
import fcntl
import json
import re
import subprocess
import time
from pathlib import Path
from shutil import copyfileobj
from tempfile import NamedTemporaryFile
from urllib.parse import urlsplit
from urllib.request import Request, urlopen

from .bulk_inputs import digest
from .clml_bulk import document_record
from .published_inventory import AS_OF, OUTPUT, REPLAY
from .sources import ATOM, CACHE, META, TNA, OfficialSources


def original_link(sources: OfficialSources, act: str):
    capture = sources.document(act, "enacted")
    metadata = capture.root.find(META + "Metadata")
    records = document_record(capture.root, AS_OF)
    if metadata is None or records["scope"] != "pdf_link_only" or records["edition_kind"] != "original":
        raise ValueError(f"Expected a PDF-only original registration at {capture.url}")
    pdfs = [link.get("href", "").replace("http:", "https:", 1) for link in metadata.findall(ATOM + "link")
            if link.get("type") == "application/pdf" and link.get("rel") == "alternate"]
    prefix = f"{TNA}/{act}/pdfs/"
    if len(pdfs) != 1 or not pdfs[0].startswith(prefix) or not re.fullmatch(r"ukla_[0-9]{8}_en\.pdf", pdfs[0][len(prefix):]):
        raise ValueError(f"Expected one original King's Printer PDF at {capture.url}")
    return capture, pdfs[0]


def download_pdf(url: str, path: Path, sources: OfficialSources) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    sources.directory.mkdir(parents=True, exist_ok=True)
    with (sources.directory / "request-clock").open("a+", encoding="utf-8") as clock:
        fcntl.flock(clock.fileno(), fcntl.LOCK_EX)
        if path.is_file():
            return
        clock.seek(0)
        time.sleep(max(0, 5 - (time.time() - float(clock.read() or 0))))
        clock.seek(0)
        clock.truncate()
        clock.write(str(time.time()))
        clock.flush()
        request = Request(url, headers={"User-Agent": "UK-Legislation-Lean-Audit/0.1"})
        with urlopen(request, timeout=40) as response:
            # The source locator comes from an official metadata response.
            if not response.geturl().startswith(TNA + "/") or response.read(5) != b"%PDF-":
                raise ValueError(f"Expected an official PDF at {url}")
            temporary = None
            try:
                with NamedTemporaryFile(dir=path.parent, delete=False) as temp:
                    temporary = Path(temp.name)
                    temp.write(b"%PDF-")
                    copyfileobj(response, temp)
                temporary.replace(path)
            finally:
                if temporary is not None:
                    temporary.unlink(missing_ok=True)


def pdf_page_count(path: Path) -> int:
    metadata = subprocess.check_output(["pdfinfo", str(path)], text=True, timeout=180)
    if not (match := re.search(r"^Pages:\s+([1-9][0-9]*)$", metadata, re.MULTILINE)):
        raise ValueError(f"No usable pages in {path}")
    return int(match[1])


def inspect_pdf(path: Path) -> tuple[int, int]:
    count = pdf_page_count(path)
    embedded = subprocess.check_output(["pdftotext", "-layout", str(path), "-"], text=True)
    return count, sum(char.isalnum() for char in embedded)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--missing", type=Path, default=OUTPUT / "without-screened-text.csv")
    parser.add_argument("--output", type=Path, default=OUTPUT / "original-local-acts.json")
    parser.add_argument("--download", action="store_true")
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    sources = OfficialSources(CACHE / "official", offline=not args.download)
    with args.missing.open(newline="", encoding="utf-8") as stream:
        candidates = [row for row in csv.DictReader(stream)
                      if re.fullmatch(r"ukla/[0-9]{4}/[0-9]+", row["act"]) and row["text_evidence"] == "no_captured_text"]
    if not candidates:
        raise ValueError("No local Acts with missing text in the checked catalogue")
    receipts = []
    for row in candidates:
        act = row["act"]
        capture, url = original_link(sources, act)
        path = REPLAY / "original-prints" / urlsplit(url).path.rsplit("/", 1)[-1]
        if args.download and not path.is_file():
            download_pdf(url, path, sources)
        pages, embedded_characters = inspect_pdf(path)
        receipts.append({"act": act, "title": row["title"], "edition": "enacted",
                         "metadata_url": capture.url, "metadata_sha256": capture.digest, "print_url": url,
                         "print_filename": path.name, "print_sha256": digest(path), "pages": pages,
                         "embedded_characters": embedded_characters, "in_force_status_established": False})
        print(f"Verified original print for {act} ({pages} pages)", flush=True)
    payload = {"as_of": str(AS_OF), "provision_text_reviewed": False, "original_prints": receipts}
    if args.expect and payload != json.loads(args.expect.read_bytes()):
        raise ValueError("Original prints differ from their checked receipts")
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(payload, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
