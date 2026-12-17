"""Produce searchable drafts from pinned official prints."""

import argparse
import json
import os
import subprocess
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .gap_recovery import official_print_path
from .published_inventory import OUTPUT, REPLAY

DPI = 300
PRINTS = REPLAY / "original-prints"
OUTPUT_DIR = REPLAY / "original-ocr"


def recognise_page(image: Path, output: Path) -> dict:
    number = int(image.stem.rsplit("-", 1)[-1])
    path = output / f"page-{number:03d}.txt"
    text = subprocess.check_output(["tesseract", str(image), "stdout", "-l", "eng", "--psm", "3"],
                                   env={**os.environ, "OMP_THREAD_LIMIT": "1"}, stderr=subprocess.DEVNULL)
    path.write_bytes(text)
    return {"page": number, "filename": path.name, "sha256": digest(path),
            "alphanumeric_characters": sum(char.isalnum() for char in text.decode("utf-8"))}


def recognise_print(record: dict, output: Path, workers: ThreadPoolExecutor, source: Path,
                    dpi: int = DPI) -> dict:
    if digest(source) != record["print_sha256"]:
        raise ValueError(f"Original print differs from its receipt for {record['act']}")
    output.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory() as work:
        prefix = Path(work) / "page"
        subprocess.run(["pdftoppm", "-gray", "-r", str(dpi), "-png", str(source), str(prefix)], check=True)
        pages = sorted(prefix.parent.glob("page-*.png"), key=lambda path: int(path.stem.split("-")[-1]))
        if len(pages) != record["pages"]:
            raise ValueError(f"Unexpected number of rendered pages for {record['act']}")
        receipts = list(workers.map(lambda page: recognise_page(page, output), pages))
    if [row["page"] for row in receipts] != list(range(1, record["pages"] + 1)):
        raise ValueError(f"Missing or duplicate page for {record['act']}")
    combined = output / "draft.txt"
    combined.write_text("\f\n".join((output / row["filename"]).read_text() for row in receipts), encoding="utf-8")
    return {"act": record["act"], "original_url": record["print_url"], "original_sha256": record["print_sha256"],
            "directory": output.name, "pages": receipts, "draft_sha256": digest(combined)}


def recovered_scans(receipt: dict) -> list[tuple[dict, Path, str]]:
    scans = []
    for row in receipt["items"]:
        act = row["act"]
        pdfs = [asset for asset in row["assets"] if asset["kind"] == "official_pdf_scan"]
        for asset in pdfs:
            path = official_print_path(act, asset["url"])
            name = act.replace("/", "-")
            if len(pdfs) > 1:
                name += "--" + path.stem
            scans.append(({"act": act, "print_url": asset["url"], "print_sha256": asset["sha256"],
                           "pages": asset["pages"]}, path, name))
    if len(scans) != len({name for _, _, name in scans}):
        raise ValueError("Duplicate output paths in the recovered scans")
    return scans


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    receipts = parser.add_mutually_exclusive_group()
    receipts.add_argument("--originals", type=Path, help="receipt of original public prints")
    receipts.add_argument("--recovered", type=Path, help="receipt containing recovered official scans")
    parser.add_argument("--output", type=Path)
    parser.add_argument("--workers", type=int, default=4)
    parser.add_argument("--dpi", type=int, default=DPI)
    args = parser.parse_args()
    receipt = args.recovered or args.originals or OUTPUT / "original-local-acts.json"
    captured = json.loads(receipt.read_bytes())
    if args.recovered:
        output = args.output or REPLAY / "recovered-ocr" / receipt.stem
        scans = recovered_scans(captured)
    else:
        output = args.output or OUTPUT_DIR
        scans = [(row, PRINTS / row["print_filename"], row["act"].replace("/", "-")) for row in captured["original_prints"]]
    output.mkdir(parents=True, exist_ok=True)
    with ThreadPoolExecutor(max_workers=args.workers) as workers:
        records = []
        for record, path, name in scans:
            result = recognise_print(record, output / name, workers, path, args.dpi)
            records.append(result)
            print(f"OCR draft for {result['act']} has {len(result['pages'])} pages", flush=True)
    json_file(output / "ocr-receipt.json", {"mode": "unreviewed_ocr", "dpi": args.dpi,
              "pdf_tool": subprocess.check_output(["pdftoppm", "-v"], stderr=subprocess.STDOUT, text=True).splitlines()[0],
              "ocr_tool": subprocess.check_output(["tesseract", "--version"], text=True).splitlines()[0],
              "original_receipt_sha256": digest(receipt), "items": records})


if __name__ == "__main__":
    main()
