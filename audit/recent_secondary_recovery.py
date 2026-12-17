"""Verify the official text recovered for the measured 2024–2025 catalogue gaps."""

import argparse
import csv
import json
import subprocess
from collections import Counter
from datetime import date
from pathlib import Path

from .bulk_inputs import digest
from .clml import plain, read_document
from .clml_bulk import WHOLE_SCOPES, document_record
from .gap_recovery import WORK, official_print_path, pdf_receipt
from .instrument_date_audit import ledger, official_evidence, prove
from .primary_cohort_sources import manifest_write
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

CACHE_INPUT = CACHE / "secondary-catalogue/recovery/2024-2025"
BASE = Path("results/2026-12-11/published-inventory/secondary-archive")
CATALOGUE = BASE / "2024-2025"
OUTPUT = BASE / "2024-2025-recovered"
AS_OF = date(2026, 12, 11)
MODEL = Path("UKLaw/Interpretation/RecoveredInstrumentTexts.lean")


def acquisition(first_path, retry_path, request_path):
    first = json.loads(first_path.read_bytes())
    with (CATALOGUE / "without-screened-text.csv").open(newline="", encoding="utf-8") as file:
        gaps = {row["act"]: row for row in csv.DictReader(file) if row["text_evidence"] == "no_captured_text"}
    require(len(gaps) == first["total_gaps"] == len(first["items"]), "The recovery has a different gap denominator")
    require(digest(request_path) == first["gap_list_sha256"], "The direct request ledger changed")
    rows = {r["act"]: r for r in first["items"]}
    require(rows.keys() == gaps.keys(), "The recovery covers a different set of registrations")
    retries = {r["act"]: r for r in json.loads(retry_path.read_bytes())}
    require(retries.keys() == {act for act, row in rows.items() if not row["assets"]},
            "The retry covers different unresolved registrations")
    for act, item in rows.items():
        require(item["title"] == gaps[act]["title"], f"The registered title changed for {act}")
        if act in retries:
            retry = retries[act]
            require(retry["assets"] and retry["original_issue"] == item["issues"], f"Recovery is unresolved for {act}")
            item["assets"] = retry["assets"]
            item["sources"]["official"] = retry["source"]
    return rows


def verify_original(sources, item, asset):
    captured = sources.document(item["act"], "made")
    require(captured.digest == asset["sha256"] and captured.url == asset["url"],
            f"The recovered original XML changed for {item['act']}")
    info = document_record(captured.root, AS_OF)
    require(info["scope"] in WHOLE_SCOPES and info["edition_kind"] == "original" and not info["extent_selector"],
            f"The capture is not whole original XML for {item['act']}")
    passages = [p for p in read_document(captured, AS_OF.isoformat(), include_prospective=True).passages if plain(p.text)]
    require(len(passages) == asset["passages"] and bool(passages), f"The source text changed for {item['act']}")
    return asset


def verify_print(item, asset):
    title = item["title"]
    file = official_print_path(item["act"], asset["url"], WORK)
    # Welsh prints in the official bilingual listing require the Welsh
    # half of the title for the same title-and-number identity check.
    printed_title = title.rsplit(" / ", 1)[-1] if file.name.endswith("_we.pdf") else title.split(" / ", 1)[0]
    verified = pdf_receipt(item["act"], printed_title, file, asset["url"], asset["source_url"],
                           asset["language"], "official")
    require(verified["first_page_identity"] == "title_and_number_match"
            and all(verified[key] == value for key, value in asset.items() if key != "first_page_identity")
            and verified["text_characters"] > 0, f"The recovered print changed or lacks identity for {item['act']}")
    return verified


def verify_text(sources, rows):
    all_assets = []
    for item in rows.values():
        approved = []
        for asset in item["assets"]:
            if asset["kind"] == "official_original_xml":
                checked = verify_original(sources, item, asset)
            elif asset["kind"] == "official_pdf_text":
                checked = verify_print(item, asset)
            else:
                raise ValueError(f"Unknown text source for {item['act']}: {asset['kind']}")
            approved.append(checked)
        require(approved, f"No verified original source for {item['act']}")
        all_assets.append({"act": item["act"], "title": item["title"], "assets": approved,
                           "original_delivery_issues": item["issues"]})
    return all_assets


def recovery_proof(directory, rows):
    proof = directory / "RecoveredOriginals.lean"
    terms, verdicts = [], []
    for row in rows:
        xml = str(any(a["kind"] == "official_original_xml" for a in row["assets"])).lower()
        printed = str(any(a["kind"] == "official_pdf_text" for a in row["assets"])).lower()
        terms.append(f"  ⟨{xml}, {printed}⟩")
        verdicts.append(".wholeOriginalXml" if xml == "true" else ".identifiedOriginalPrint")
    entries = ",\n".join(terms)
    expected = ", ".join(verdicts)
    proof.write_text(f"""import UKLaw.Interpretation.RecoveredInstrumentTexts

open UKLaw.Interpretation.RecoveredInstrumentTexts

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def recoveredInputs : List Facts := [
{entries}
]

example : recoveredInputs.map classify = [{expected}] ∧
    recoveredInputs.all recovered = true := by decide +kernel
""", encoding="utf-8")
    subprocess.run(["lake", "build", "UKLaw.Interpretation.RecoveredInstrumentTexts"], check=True)
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    return digest(proof)


def date_audit(sources, rows, out):
    xml = {a["url"]: a["sha256"] for row in rows for a in row["assets"] if a["kind"] == "official_original_xml"}
    records, anchors = official_evidence(sources, xml, AS_OF)
    instrument_catalogue = {row["act"]: (row["title"], "made") for row in rows if row["act"] in anchors}
    items, checks = ledger(instrument_catalogue, {}, records, anchors, AS_OF)
    manifest_write(out / "commencement-readings.json", items)
    manifest_write(out / "date-claims.json", checks)
    subprocess.run(["lake", "build", "UKLaw.Interpretation.InstrumentDates"], check=True)
    return {"readings": len(checks), "instruments": len(instrument_catalogue),
            "proofs": prove(checks, AS_OF, out / "date-proofs", jobs=2)}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=OUTPUT / "capture.json")
    parser.add_argument("--retry", type=Path, default=OUTPUT / "retry-capture.json")
    parser.add_argument("--gap-request", type=Path, default=OUTPUT / "gap-request.csv")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    rows = acquisition(args.capture, args.retry, args.gap_request)
    sources = OfficialSources(CACHE / "official", offline=True)
    checked = verify_text(sources, rows)
    args.output.mkdir(parents=True, exist_ok=True)
    manifest_write(args.output / "texts.json", checked)
    xml_count = sum(any(a["kind"] == "official_original_xml" for a in row["assets"]) for row in checked)
    receipt = {"count": len(checked), "whole_original_xml": xml_count, "identified_original_print": len(checked) - xml_count,
               "assets": dict(Counter(a["kind"] for row in checked for a in row["assets"])),
               "source_capture_sha256": digest(args.capture), "retry_capture_sha256": digest(args.retry),
               "texts_sha256": digest(args.output / "texts.json"), "model_sha256": digest(MODEL),
               "recovery_proof_sha256": recovery_proof(args.output, checked),
               "commencement": date_audit(sources, checked, args.output)}
    for name in ("commencement-readings.json", "date-claims.json"):
        receipt[name] = digest(args.output / name)
    if args.expect:
        require(receipt == json.loads(args.expect.read_bytes()), "The recovered text and date checks differ")
    manifest_write(args.output / "coverage.json", receipt)
    print(f"Verified the original text of {len(checked)} previously missing instruments.", flush=True)


if __name__ == "__main__":
    main()
