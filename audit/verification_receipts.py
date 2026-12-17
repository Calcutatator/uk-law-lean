"""Verify and collect local proof receipts for a dated report."""

import argparse
import csv
import gzip
import json
import os
from collections import Counter
from pathlib import Path
from subprocess import run

from .bulk import json_file
from .bulk_inputs import digest
from .bulk_proofs import LEAN_ROOT, VERSION


def load(path: Path):
    return json.loads(path.read_bytes())


def same(actual, expected, description):
    if actual != expected:
        raise ValueError(f"{description} differs from its receipt")


def verify_hash(path: Path, expected: str) -> None:
    same(digest(path), expected, str(path))


def verify_modules(folder: Path, hashes: dict[str, str]) -> None:
    for name, checksum in hashes.items():
        verify_hash(folder / name, checksum)


def verify_ledger(path: Path, fields: list[str], expected_count: int) -> None:
    with gzip.open(path, "rt", encoding="utf-8", newline="") as stream:
        reader = csv.reader(stream)
        if not set(fields).issubset(next(reader)):
            raise ValueError(f"Missing columns in {path}")
        same(sum(1 for _ in reader), expected_count, f"Number of rows in {path}")


def collect(bulk: Path, dated_folders: list[Path], review: Path) -> None:
    proof = load(bulk / "proof-coverage.json")
    verify_hash(bulk / "scan-coverage.json", proof["scan_sha256"])
    verify_hash(bulk / "stage-sources.json", proof["inputs_sha256"])
    verify_hash(LEAN_ROOT / f"{proof['rules_module']}.lean", proof["rules_sha256"])
    verify_hash(bulk / "lean/keys.csv.gz", proof["keys_sha256"])
    verify_modules(bulk / "lean", proof["modules_sha256"])
    scan = load(bulk / "scan-coverage.json")
    same(sum(row["targets"] for row in scan["classified_targets"]), proof["targets_checked"], "Target count")
    same(sum(row["occurrences"] for row in scan["classified_targets"]),
         proof["occurrences_represented"], "Classified occurrence count")
    same(scan["reference_occurrences"] - scan["unresolved_occurrences"], proof["occurrences_represented"],
         "Resolved occurrence count")

    text_folder = bulk / "text-check"
    text_rules = load(text_folder / "coverage.json")
    text_ledger = text_folder / "all-text-leads.csv.gz"
    verify_hash(text_ledger, text_rules["ledger_sha256"])
    verify_hash(LEAN_ROOT / "ReviewedRules.lean", text_rules["rules_sha256"])
    verify_modules(text_folder / "lean", text_rules["proof_modules_sha256"])
    same(sum(text_rules["counts"].values()), text_rules["occurrences_checked"], "Text match count")
    verify_ledger(text_ledger, ["batch", "position", "kind", "source"], text_rules["occurrences_checked"])

    cohorts = {}
    for folder in dated_folders:
        cohort = load(folder / "coverage.json")
        verify_hash(folder / "official-sources.json", cohort["sources_sha256"])
        verify_hash(folder / "inventory.csv", cohort["inventory_sha256"])
        ledger = folder / "all-endpoints.csv.gz"
        verify_hash(ledger, cohort["endpoint_ledger_sha256"])
        verify_modules(LEAN_ROOT, cohort["rule_modules_sha256"])
        verify_modules(folder / "lean", cohort["proof_modules_sha256"])
        same(len(load(folder / "official-sources.json")), cohort["records_checked"], "Captured document count")
        same(sum(row["endpoints"] for row in cohort["counts"]), cohort["endpoint_occurrences"], "Endpoint count")
        verify_ledger(ledger, ["batch", "position", "disposition", "source_url"], cohort["endpoint_occurrences"])
        if cohort["as_of"] in cohorts:
            raise ValueError(f"Multiple supplied cohorts for {cohort['as_of']}")
        cohorts[cohort["as_of"]] = cohort

    reviewed = review / "Reviewed.lean"
    evidence = load(review / "reviewed-evidence.json")
    cases = load(review / "review-cases.json")
    sources = load(review / "official-sources.json")
    same([row["id"] for row in evidence], [row["id"] for row in cases], "Reviewed case identifiers")
    same(reviewed.read_text().count("theorem checked :"), len(evidence), "Reviewed witness count")
    for row in evidence:
        same(row["sha256"], sources.get(row["evidence_url"]), row["evidence_url"])
        for comparison in row.get("comparison_sources", []):
            same(comparison["sha256"], sources.get(comparison["url"]), comparison["url"])
    run(["lean", VERSION, str(reviewed)], env=os.environ | {"LEAN_NUM_THREADS": "1"}, check=True)
    (review / "bulk-sources.json").write_bytes((bulk / "stage-sources.json").read_bytes())
    json_file(review / "coverage.json", {
        "in_force_denominator": None,
        "bulk_text": load(bulk / "text-coverage.json"),
        "bulk_scan": scan,
        "bulk_citation_proofs": proof,
        "bulk_text_proofs": text_rules,
        "official_xml_proofs": cohorts,
        "reviewed": {"witnesses": len(evidence),
                     "groups": dict(sorted(Counter(row["group"] for row in evidence).items())),
                     "lean_sha256": digest(reviewed),
                     "cases_sha256": digest(review / "review-cases.json"),
                     "evidence_sha256": digest(review / "reviewed-evidence.json"),
                     "sources_sha256": digest(review / "official-sources.json")},
    })
    print(f"Verified proof and input receipts for {len(cohorts)} dated cohorts and {len(evidence)} reviewed witnesses.")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--run", required=True, type=Path)
    parser.add_argument("--dated", required=True, action="append", type=Path)
    parser.add_argument("--review", required=True, type=Path)
    args = parser.parse_args()
    collect(args.run, args.dated, args.review)


if __name__ == "__main__":
    main()
