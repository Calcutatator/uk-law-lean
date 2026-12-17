"""Recover page evidence from the original prints in the early secondary catalogue."""

import argparse
import fcntl
import gzip
import json
import subprocess
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from dataclasses import dataclass
from pathlib import Path
from shutil import copyfile
from tempfile import TemporaryDirectory
from urllib.error import HTTPError, URLError

from .bulk_inputs import digest
from .gap_recovery import official_print_path
from .local_act_ocr import DPI, recognise_page
from .local_act_prints import download_pdf, pdf_page_count
from .primary_cohort_sources import manifest_write
from .sources import CACHE, OfficialSources

ARCHIVE = Path("results/2026-12-11/published-inventory/secondary-archive")
CATALOGUE = ARCHIVE / "1200-1947"
PILOT = CACHE / "secondary-catalogue" / "early-prints"
WORK = CACHE / "secondary-catalogue" / "early-print-recovery"
MIN_LAYER_CHARACTERS = 80
LEAN_EVIDENCE = {
    "embedded_layer": "embeddedLayer",
    "ocr_draft": "ocrDraft",
    "sparse_embedded_layer": "sparseEmbeddedLayer",
    "no_detected_alphanumeric_text": "noDetectedAlphanumericText",
}


@dataclass(frozen=True)
class PrintTarget:
    act: str
    title: str
    url: str
    pdf: Path

    @property
    def key(self) -> str:
        return self.pdf.stem


def targets(work: Path) -> tuple[str, list[PrintTarget]]:
    coverage = json.loads((CATALOGUE / "coverage.json").read_bytes())
    ledger = CATALOGUE / "registrations.jsonl.gz"
    ledger_sha = digest(ledger)
    if ledger_sha != coverage["ledgers"][ledger.name]:
        raise ValueError(f"Catalogue bytes differ from the checked ledger at {ledger}")
    selected = []
    with gzip.open(ledger, "rt", encoding="utf-8") as stream:
        for line in stream:
            row = json.loads(line)
            if row["text_evidence"] != "no_captured_text":
                continue
            act = row["act"]
            links = row["publication_links"]["original_prints"]
            if not links:
                raise ValueError(f"No official original print link for {act}")
            selected.extend(PrintTarget(act, row["title"], url, official_print_path(act, url, work))
                            for url in links)
    if (len(selected) != len({target.key for target in selected}) or
            len({target.act for target in selected}) != coverage["without_captured_text"]):
        raise ValueError("Print targets differ from the checked catalogue gaps")
    return ledger_sha, sorted(selected, key=lambda row: (
        -int(row.act.split("/")[1]), row.act.split("/")[0], -int(row.act.split("/")[2]), row.url))


def seed_pilot(selected: list[PrintTarget], ledger_sha: str) -> None:
    known = json.loads((ARCHIVE / "early-print-readability.json").read_bytes())
    if known["ledger_sha256"] != ledger_sha:
        raise ValueError("Pilot receipts identify a different catalogue ledger")
    by_url = {target.url: target for target in selected}
    for row in known["samples"]:
        target = by_url[row["source"]]
        source = PILOT / (row["act"].replace("/", "-") + ".pdf")
        if target.pdf.is_file() or not source.is_file():
            continue
        if digest(source) != row["sha256"]:
            raise ValueError(f"Pilot print bytes differ from the receipt for {row['act']}")
        target.pdf.parent.mkdir(parents=True, exist_ok=True)
        temporary = target.pdf.with_suffix(".tmp")
        copyfile(source, temporary)
        temporary.replace(target.pdf)


def embedded_pages(pdf: Path, count: int) -> list[str]:
    extracted = subprocess.check_output(["pdftotext", "-layout", str(pdf), "-"], timeout=180)
    pages = extracted.decode("utf-8").split("\f")
    if len(pages) != count + 1 or pages[-1] != "":
        raise ValueError(f"Text layer page boundaries differ from the print at {pdf}")
    return pages[:-1]


def checked_page(number: int, embedded: str, pdf: Path, draft: Path) -> dict:
    layer = draft / f"layer-{number:03d}.txt"
    layer.write_text(embedded, encoding="utf-8")
    layer_characters = sum(char.isalnum() for char in embedded)
    row = {"page": number, "layer": {"filename": layer.name, "sha256": digest(layer),
                                    "alphanumeric_characters": layer_characters}}
    if layer_characters >= MIN_LAYER_CHARACTERS:
        row["text_evidence"] = "embedded_layer"
        return row
    with TemporaryDirectory() as raster:
        prefix = Path(raster) / f"page-{number}"
        subprocess.run(["pdftoppm", "-f", str(number), "-l", str(number), "-gray",
                        "-r", str(DPI), "-png", "-singlefile", str(pdf), str(prefix)],
                       timeout=180, check=True, stdout=subprocess.DEVNULL, stderr=subprocess.PIPE)
        row["ocr"] = recognise_page(prefix.with_suffix(".png"), draft)
    ocr_characters = row["ocr"]["alphanumeric_characters"]
    if ocr_characters > layer_characters:
        row["text_evidence"] = "ocr_draft"
    elif layer_characters:
        row["text_evidence"] = "sparse_embedded_layer"
    else:
        row["text_evidence"] = "no_detected_alphanumeric_text"
    return row


def extract(target: PrintTarget, work: Path, tool_versions: dict) -> dict:
    count = pdf_page_count(target.pdf)
    layers = embedded_pages(target.pdf, count)
    pages_path = work / "pages" / target.key
    pages_path.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=pages_path) as directory:
        draft = Path(directory)
        pages = [checked_page(number, layer, target.pdf, draft)
                 for number, layer in enumerate(layers, start=1)]
        for file in draft.iterdir():
            file.replace(pages_path / file.name)
    return {"act": target.act, "title": target.title, "key": target.key, "print_url": target.url,
            "print_sha256": digest(target.pdf), "bytes": target.pdf.stat().st_size,
            "page_count": count, "pages": pages, "tools": tool_versions}


def capture(selected: list[PrintTarget], work: Path, download: bool) -> None:
    (work / "receipts").mkdir(parents=True, exist_ok=True)
    (work / "failures").mkdir(parents=True, exist_ok=True)
    sources = OfficialSources(CACHE / "official", offline=not download)
    versions = {
        "poppler": subprocess.check_output(["pdftotext", "-v"], stderr=subprocess.STDOUT,
                                           text=True).splitlines()[0],
        "tesseract": subprocess.check_output(["tesseract", "--version"], text=True).splitlines()[0],
    }

    def failure(target: PrintTarget, error: Exception) -> None:
        message = str(error)
        if isinstance(error, subprocess.CalledProcessError) and error.stderr:
            message += ": " + error.stderr.decode("utf-8", errors="replace").strip()
        manifest_write(work / "failures" / (target.key + ".json"),
                       {"act": target.act, "url": target.url, "message": message})
        print(f"Print issue for {target.act}: {message}", flush=True)

    def finish(pending: list) -> None:
        target, future = pending.pop(0)
        try:
            receipt = future.result()
        except (OSError, ValueError, subprocess.SubprocessError) as error:
            failure(target, error)
            return
        manifest_write(work / "receipts" / (target.key + ".json"), receipt)
        (work / "failures" / (target.key + ".json")).unlink(missing_ok=True)
        pages = Counter(page["text_evidence"] for page in receipt["pages"])
        print(f"Recovered {target.act}, {receipt['page_count']} pages, {dict(pages)}", flush=True)

    pending = []
    with ThreadPoolExecutor(max_workers=2) as workers:
        for target in sorted(selected, key=lambda target: not target.pdf.is_file()):
            if (work / "receipts" / (target.key + ".json")).is_file():
                continue
            if not target.pdf.is_file():
                if not download:
                    continue
                try:
                    download_pdf(target.url, target.pdf, sources)
                except (URLError, OSError, ValueError) as error:
                    failure(target, error)
                    if isinstance(error, HTTPError) and error.code in {401, 403, 429}:
                        print("Stopped downloads after the official publisher denied access", flush=True)
                        break
                    continue
            pending.append((target, workers.submit(extract, target, work, versions)))
            if len(pending) == 2:
                finish(pending)
        while pending:
            finish(pending)


def check_receipt(target: PrintTarget, work: Path, receipt: dict) -> None:
    if (receipt["act"], receipt["key"], receipt["print_url"], receipt["print_sha256"]) != (
            target.act, target.key, target.url, digest(target.pdf)):
        raise ValueError(f"Print receipt differs from the official target for {target.act}")
    if (receipt["page_count"] != pdf_page_count(target.pdf) or
            [row["page"] for row in receipt["pages"]] != list(range(1, receipt["page_count"] + 1))):
        raise ValueError(f"Missing, duplicate or reordered page in {target.act}")
    for page in receipt["pages"]:
        for layer in ("layer", "ocr"):
            if layer in page:
                record = page[layer]
                filename = record["filename"]
                asset = work / "pages" / target.key / filename
                if Path(filename).name != filename or digest(asset) != record["sha256"]:
                    raise ValueError(f"Page bytes differ from the receipt at {asset}")
                characters = sum(char.isalnum() for char in asset.read_text(encoding="utf-8"))
                if characters != record["alphanumeric_characters"]:
                    raise ValueError(f"Page character count differs from the receipt at {asset}")


def check_proofs(receipts: list[dict], directory: Path) -> dict[str, str]:
    directory.mkdir(parents=True, exist_ok=True)
    proofs = {}
    for batch_start in range(0, len(receipts), 32):
        declarations = ["import UKLaw.Interpretation.PrintedTextEvidence",
                        "open UKLaw.Interpretation.PrintedTextEvidence",
                        "set_option maxRecDepth 8192"]
        for receipt in receipts[batch_start:batch_start + 32]:
            declarations.append(f"\n-- {receipt['key']} {receipt['print_sha256']}")
            declarations.append(
                f"example : validPrintEvidence {MIN_LAYER_CHARACTERS} {receipt['page_count']} [")
            page_terms = []
            for page in receipt["pages"]:
                layer = page["layer"]["alphanumeric_characters"]
                ocr = f"(some {page['ocr']['alphanumeric_characters']})" if "ocr" in page else "none"
                page_terms.append(f"  ⟨{page['page']}, {layer}, {ocr}, .{LEAN_EVIDENCE[page['text_evidence']]}⟩")
            declarations.append(",\n".join(page_terms))
            declarations.append("] = true := by decide")
        proof = directory / f"PageEvidence{batch_start // 32 + 1:04d}.lean"
        proof.write_text("\n".join(declarations) + "\n", encoding="utf-8")
        subprocess.run(["lake", "env", "lean", str(proof)], check=True)
        proofs[proof.name] = digest(proof)
    return proofs


def snapshot(ledger_sha: str, selected: list[PrintTarget], work: Path, path: Path,
             proof_directory: Path | None) -> None:
    receipts = []
    failure_count = 0
    for target in selected:
        receipt_path = work / "receipts" / (target.key + ".json")
        if receipt_path.is_file():
            receipt = json.loads(receipt_path.read_bytes())
            check_receipt(target, work, receipt)
            receipts.append(receipt)
        elif (work / "failures" / (target.key + ".json")).is_file():
            failure_count += 1
    by_page = Counter(page["text_evidence"] for receipt in receipts for page in receipt["pages"])
    path.parent.mkdir(parents=True, exist_ok=True)
    payload = {
        "catalogue_ledger_sha256": ledger_sha,
        "target_registrations": len({target.act for target in selected}),
        "target_prints": len(selected),
        "recovered_registrations": len({receipt["act"] for receipt in receipts}),
        "recovered_prints": len(receipts),
        "target_prints_with_recorded_failure": failure_count,
        "page_evidence": dict(sorted(by_page.items())),
        "alphanumeric_layer_threshold": MIN_LAYER_CHARACTERS,
        "ocr_dpi": DPI,
        "legal_text_reviewed": False,
        "force_assessed": False,
        "receipts": receipts,
    }
    if proof_directory:
        payload["lean_proofs"] = check_proofs(receipts, proof_directory)
    manifest_write(path, payload)
    print(f"Snapshot covers {len(receipts)} of {len(selected)} official prints", flush=True)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    operation = parser.add_mutually_exclusive_group()
    operation.add_argument("--download", action="store_true", help="capture every outstanding original print")
    operation.add_argument("--snapshot", type=Path, help="verify and seal currently completed receipts")
    parser.add_argument("--work", type=Path, default=WORK)
    parser.add_argument("--proof-directory", type=Path, help="generate and compile Lean page-evidence checks")
    args = parser.parse_args()
    if args.proof_directory and not args.snapshot:
        parser.error("--proof-directory requires --snapshot")
    ledger_sha, selected = targets(args.work)
    if args.snapshot:
        snapshot(ledger_sha, selected, args.work, args.snapshot, args.proof_directory)
        return
    args.work.mkdir(parents=True, exist_ok=True)
    with (args.work / "capture.lock").open("a") as lock:
        fcntl.flock(lock.fileno(), fcntl.LOCK_EX | fcntl.LOCK_NB)
        seed_pilot(selected, ledger_sha)
        capture(selected, args.work, args.download)


if __name__ == "__main__":
    main()
