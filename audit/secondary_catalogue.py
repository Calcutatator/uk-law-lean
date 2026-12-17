"""Reconcile a pinned secondary legislation listing against acquired text."""

import argparse
import csv
import gzip
import io
import json
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .published_inventory import (
    AS_OF,
    CORPUS,
    OUTPUT,
    PROOF_BATCH,
    catalogue_entries,
    check_proof_parts,
    facet_counts,
    official_texts,
    read_pages,
    registration_evidence,
    screened_rows,
)
from .recovered_appointments import require
from .sources import CACHE, TNA, OfficialSources

SECONDARY = f"{TNA}/secondary/data.feed?results-count=1"
MODEL = Path("UKLaw/Interpretation/PublishedInventory.lean")


def acquire_inputs(sources, note):
    years = tuple(note["range"])
    starting_page = next(iter(note["pages"]), "")
    require(len(years) == 2 and years[0] <= years[1] and starting_page,
            "The secondary legislation page capture is incomplete")
    pages = read_pages(sources, starting_page)
    require({page.url: page.digest for page in pages} == note["pages"], "The captured catalogue pages differ")
    registrations = catalogue_entries(pages, "secondary", years, AS_OF)
    current_by_type = Counter(r.series for r in registrations.values())
    require(len(registrations) == note["registrations"] and current_by_type == note["series"],
            "The catalogue does not match the capture counts")
    return registrations


def ledger_artifacts(directory, records):
    ledger = directory / "registrations.jsonl.gz"
    with ledger.open("wb") as file, gzip.GzipFile(filename="", fileobj=file, mode="wb", mtime=0) as zipped:
        with io.TextIOWrapper(zipped, encoding="utf-8") as text:
            for record in records:
                text.write(json.dumps(record, ensure_ascii=False) + "\n")
    missing = directory / "without-screened-text.csv"
    with missing.open("w", newline="", encoding="utf-8") as file:
        fields = ("act", "title", "date", "text_evidence", "official_listing", "official_document")
        writer = csv.DictWriter(file, fieldnames=fields)
        writer.writeheader()
        for row in records:
            if not row["screened"]["rows"]:
                writer.writerow({**{field: row[field] for field in fields[:4]}, "official_listing": row["source_url"],
                                 "official_document": f"{TNA}/{row['act']}"})
    return {path.name: digest(path) for path in (ledger, missing)}


def batch_totals_source(batches, expected_total):
    lengths = ", ".join(str(len(batch)) for batch in batches)
    bounds = ", ".join(
        f"({json.dumps(batch[0]['act'])}, {json.dumps(batch[-1]['act'])})" for batch in batches
    )
    return f"""import UKLaw.Interpretation.PublishedInventory

private def bounds : List (String × String) := [{bounds}]

theorem registrationsByBatch :
    ([{lengths}] : List Nat).sum = {expected_total} ∧
    ((bounds.zip (bounds.drop 1)).all fun (a, b) => compare a.2 b.1 == .lt) = true := by decide +kernel
"""


def verify(sources, manifest, corpus, output, expected):
    note = json.loads(manifest.read_bytes())
    registrations = acquire_inputs(sources, note)
    aggregate = sources.read(SECONDARY)
    facets = facet_counts(aggregate)
    official, official_receipts = official_texts(sources.directory, registrations,
                                                expected["official_text"] if expected is not None else None)
    screened, shards = screened_rows(corpus, registrations)
    group = "-".join(map(str, note["range"]))
    records = [registration_evidence(row, group, screened, official) for row in registrations.values()]
    batches = [records[offset:offset + PROOF_BATCH] for offset in range(0, len(records), PROOF_BATCH)]
    report = {
        "as_of": str(AS_OF), "registration_years": note["range"], "registrations": len(records),
        "by_series": note["series"], "by_year": dict(Counter(record["year"] for record in records)),
        "text_evidence": dict(Counter(record["text_evidence"] for record in records)),
        "advertised_text": dict(Counter(record["advertised_text"] for record in records)),
        "without_screened_rows": sum(not row["screened"]["rows"] for row in records),
        "without_captured_text": sum(row["text_evidence"] == "no_captured_text" for row in records),
        "publisher_secondary_facet": {"url": aggregate.url, "sha256": aggregate.digest,
                                      "by_series": {k: v.count for k, v in facets.items()},
                                      "registrations": sum(v.count for v in facets.values())},
        "in_force_denominator": None,
        "catalogue_pages": note["pages"], "official_text": official_receipts,
        "screened_shards": {str(path.relative_to(corpus)): digest(path) for path in shards},
        "capture_sha256": digest(manifest), "model_sha256": digest(MODEL),
        "script_sha256": digest(Path(__file__)),
        "catalogue_reader_sha256": digest(Path("audit/published_inventory.py")),
    }
    untitled = [row["act"] for row in records if not row["title"]]
    if untitled:
        report["missing_catalogue_titles"] = untitled
    output.parent.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(prefix="secondary-", dir=output.parent) as temp:
        work = Path(temp)
        proofs = work / "proofs"
        check_proof_parts(proofs, batches)
        total = proofs / "Total.lean"
        total.write_text(batch_totals_source(batches, len(records)), encoding="utf-8")
        subprocess.run(["lake", "env", "lean", str(total)], check=True)
        report["proofs"] = {path.name: digest(path) for path in sorted(proofs.glob("*.lean"))}
        report["proof_batches"] = len(batches)
        report["ledgers"] = ledger_artifacts(work, records)
        report = json.loads(json.dumps(report))
        require(expected is None or expected == report, "The secondary catalogue replay differs")
        json_file(work / "coverage.json", report)
        (work / "catalogue-capture.json").write_bytes(manifest.read_bytes())
        output.mkdir(exist_ok=True)
        (output / "proofs").mkdir(exist_ok=True)
        for path in proofs.glob("*.lean"):
            path.replace(output / "proofs" / path.name)
        for name in (*report["ledgers"], "catalogue-capture.json", "coverage.json"):
            (work / name).replace(output / name)
    print(f"Lean checked {len(records)} registrations from {group}", flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, required=True)
    parser.add_argument("--corpus", type=Path, default=CORPUS)
    parser.add_argument("--output", type=Path)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    expected = json.loads(args.expect.read_bytes()) if args.expect else None
    output = args.output or OUTPUT / "secondary-archive" / args.capture.stem
    verify(OfficialSources(CACHE / "official", offline=True), args.capture, args.corpus, output, expected)


if __name__ == "__main__":
    main()
