"""Verify the entry classifications and explicit revocation links in all NI annual tables."""

import argparse
import gzip
import json
import subprocess
from collections import Counter, defaultdict
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

from .bulk_inputs import digest
from .ni_chronological_tables import READINGS, ROOT, WORK, annotation_excerpt, page_rows, quoted
from .primary_cohort_sources import manifest_write

BASE = Path("results/2026-12-11/published-inventory/secondary-archive")
INDEX = BASE / "ni-chronological-tables" / "annual-table-source-index.json"
OUTPUT = BASE / "ni-annual-register"
MODEL = Path("UKLaw/Interpretation/HistoricalRuleRegister.lean")
TABLE_MODEL = Path("UKLaw/Interpretation/HistoricalRuleTables.lean")
PARSER = Path("audit/ni_chronological_tables.py")


def batches(records, width):
    for offset in range(0, len(records), width):
        yield records[offset:offset + width]


def archive(index_path, work):
    index = json.loads(index_path.read_bytes())
    for label, file in (("contents", "contents.html"), ("introduction", "intro.html")):
        if digest(work / file) != index[label]["sha256"]:
            raise ValueError(f"The Northern Ireland {label} differs from its capture")
    by_year = {}
    for receipt in index["sources"]:
        suffix = receipt["url"].removeprefix(ROOT + "/")
        if not suffix.isdecimal():
            raise ValueError(f"Unexpected chronological page URI {receipt['url']}")
        current, rows = page_rows(work / f"{suffix}.html")
        if any(current[key] != value for key, value in receipt.items()):
            raise ValueError(f"The published table differs from its capture at {receipt['url']}")
        if current["unaddressed_blocks"]:
            raise ValueError(f"The annual table has unresolved row boundaries at {receipt['url']}")
        year, = current["years"]
        if year in by_year:
            raise ValueError(f"Duplicate annual page for {year}")
        by_year[year] = sorted(rows, key=lambda row: row["number"])
    if len(by_year) != index["annual_parts"] or sum(map(len, by_year.values())) != index["total_numbered_rows"]:
        raise ValueError("The reconciled archive does not match the pinned annual index")
    return by_year


def explicit_links(rows):
    keys = {(r["year"], r["number"]) for r in rows}
    for entry in rows:
        subject = (entry["year"], entry["number"])
        for target in entry["cited_revoking_rules"]:
            cited = (target["year"], target["number"])
            if subject == cited:
                relation = "sameRule"
            elif cited[0] < subject[0]:
                relation = "earlierYear"
            elif cited[0] == subject[0]:
                relation = "sameYear"
            else:
                relation = "laterYear"
            yield {"subject": subject, "cited": cited, "target_present": cited in keys, "year_relation": relation}


def write_ledger(path, records):
    with path.open("wb") as stream, gzip.GzipFile(fileobj=stream, mtime=0, filename="") as zipped:
        for record in records:
            zipped.write((json.dumps(record, ensure_ascii=False, sort_keys=True) + "\n").encode())
    return digest(path)


def entry_term(row):
    title = annotation_excerpt(row["title"])
    notes = dict.fromkeys(annotation_excerpt(note, note=True) for note in row["notes"])
    return f'⟨{quoted(row["number"])}, {quoted(title)}, {str(row["italic"]).lower()}, [{", ".join(map(quoted, notes))}]⟩'


def row_proofs(by_year):
    for year, rows in sorted(by_year.items()):
        previous = None
        for index, batch in enumerate(batches(rows, 40)):
            entries = ",\n  ".join(map(entry_term, batch))
            expected = ", ".join(READINGS[row["annotation"]] for row in batch)
            boundary = f"\nexample : compare {quoted(previous)} {quoted(batch[0]['number'])} = .lt := by decide +kernel\n" if previous else ""
            previous = batch[-1]["number"]
            yield f"Entries{year}_{index:02}.lean", f"""
private def entries : List Entry := [
  {entries}
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [{expected}] := by decide +kernel
{boundary}
"""


def membership_proofs(by_year, links):
    queries_by_year = defaultdict(dict)
    for link in links:
        year, number = link["cited"]
        queries_by_year[year][number] = link["target_present"]
    for year, queries in sorted(queries_by_year.items()):
        known = [row["number"] for row in by_year.get(year, ())]
        offset = 0
        for i, batch in enumerate(batches(sorted(queries), 40)):
            last = batch[-1]
            start = offset
            while offset < len(known) and known[offset] <= last:
                offset += 1
            numbers = ", ".join(map(quoted, known[start:offset]))
            expected = ", ".join(str(queries[number]).lower() for number in batch)
            yield f"Targets{year}_{i:02}.lean", f"""
private def annualKeys : List String := [{numbers}]
private def citedKeys : List String := [{", ".join(map(quoted, batch))}]

example : strictlyIncreasing annualKeys = true ∧ strictlyIncreasing citedKeys = true := by decide +kernel
example : annualMembership annualKeys citedKeys = [{expected}] := by decide +kernel
"""


def relation_proofs(links):
    for index, batch in enumerate(batches(links, 256)):
        terms = ",\n  ".join(
            f'⟨⟨{r["subject"][0]}, {quoted(r["subject"][1])}⟩, ⟨{r["cited"][0]}, {quoted(r["cited"][1])}⟩⟩'
            for r in batch
        )
        expected = ", ".join(f'.{r["year_relation"]}' for r in batch)
        yield f"LinkYears{index:04}.lean", f"""
private def links : List (RuleNumber × RuleNumber) := [
  {terms}
]

example : links.map (fun (subject, cited) => yearRelation subject cited) = [{expected}] := by decide +kernel
"""


def verify(directory, name_and_body):
    name, body = name_and_body
    path = directory / name
    path.write_text(
        "import UKLaw.Interpretation.HistoricalRuleRegister\n\n"
        "open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister\n"
        "set_option maxRecDepth 8192\nset_option maxHeartbeats 0\n" + body,
        encoding="utf-8",
    )
    subprocess.run(["lake", "env", "lean", str(path)], check=True)
    return name, digest(path)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--index", type=Path, default=INDEX)
    parser.add_argument("--work", type=Path, default=WORK)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    annual = archive(args.index, args.work)
    rows = [row for year, entries in sorted(annual.items()) for row in entries]
    links = list(explicit_links(rows))
    expected = len({(tuple(r["subject"]), tuple(r["cited"])) for r in links})
    if expected != len(links):
        raise ValueError("Duplicated explicit revocation reference")
    proofs = args.output / "proofs"
    proofs.mkdir(parents=True, exist_ok=True)
    receipt = {
        "annual_index_sha256": digest(args.index),
        "annual_parts": len(annual), "numbered_rows": len(rows),
        "editorial_readings": dict(Counter(r["annotation"] for r in rows)),
        "explicit_links": len(links), "distinct_targets": len({tuple(r["cited"]) for r in links}),
        "target_present": sum(r["target_present"] for r in links),
        "year_relations": dict(Counter(r["year_relation"] for r in links)),
        "ledger_sha256": {
            "rows.jsonl.gz": write_ledger(args.output / "rows.jsonl.gz", rows),
            "revocation-links.jsonl.gz": write_ledger(args.output / "revocation-links.jsonl.gz", links),
        },
        "models_and_parsers_sha256": {
            path.as_posix(): digest(path)
            for path in (MODEL, TABLE_MODEL, PARSER, Path("audit/ni_annual_register.py"))
        },
    }
    subprocess.run(["lake", "build", "UKLaw.Interpretation.HistoricalRuleRegister"], check=True)
    proof_hashes = {}
    with ThreadPoolExecutor(max_workers=3) as pool:
        for stage, tasks in (("entries", row_proofs(annual)), ("targets", membership_proofs(annual, links)),
                             ("link chronology", relation_proofs(links))):
            proof_hashes.update(pool.map(lambda proof: verify(proofs, proof), tasks))
            print(f"Checked {stage}. {len(proof_hashes)} proof files verified.", flush=True)
    receipt["proofs"] = proof_hashes
    if args.expect and receipt != json.loads(args.expect.read_bytes()):
        raise ValueError("The annual-register replay differs from the accepted receipt")
    manifest_write(args.output / "coverage.json", receipt)


if __name__ == "__main__":
    main()
