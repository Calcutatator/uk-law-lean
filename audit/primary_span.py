"""Reconcile annual primary assessment receipts without counting later supplements twice."""

import argparse
import gzip
import json
import subprocess
from collections import Counter, defaultdict
from datetime import date
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk_inputs import digest
from .primary_cohort_sources import CATALOGUE
from .primary_commencement import AS_OF, MAKER
from .recovered_appointments import require

ROOT = CATALOGUE.parent.parent
OUTPUT = ROOT / "primary-span"
TERRITORIES = ("england", "wales", "scotland", "northernIreland")
BITS = {territory: 1 << n for n, territory in enumerate(TERRITORIES)}
LEDGERS = {"stages.jsonl.gz", "changes.jsonl.gz", "provisions.jsonl.gz", "lifecycle.jsonl.gz",
           "address-segments.json"}
GROUPS = {
    "whole_started": ("wholeStarted",),
    "started_by": ("fullyStartedBy",),
    "future": ("wholeStartScheduled", "remainderScheduled"),
    "outside_extent": ("outsidePublishedExtent",),
    "unresolved": ("noWholeAuthorityLocated", "extentUnresolved", "conflictingWholeDates",
                   "conflictingWholeAndRemainderDates"),
}
METRICS = ("registrations", "addresses", "territory_rows", *GROUPS, "proof_files")


def read(path):
    return json.loads(path.read_bytes())


def catalogue(years):
    roster = defaultdict(set)
    owners = set()
    with CATALOGUE.open(encoding="utf-8") as file:
        for record in map(json.loads, file):
            year = record["year"]
            if year not in years or record["series"] not in MAKER:
                continue
            owner = record["act"]
            require(owner.startswith(f"{record['series']}/{year}/") and owner not in owners,
                    f"Duplicate or misdated catalogue registration {owner}")
            roster[year].add(owner)
            owners.add(owner)
    require(set(roster) == set(years), "A catalogue year is missing")
    return roster


def check_artifacts(directory, receipt):
    ledgers = receipt["ledger_hashes"]
    require(LEDGERS <= ledgers.keys() <= LEDGERS | {"stage-address-segments.json"}, "Annual ledger set differs")
    for name, sha in ledgers.items():
        require(digest(directory / name) == sha, f"Annual ledger changed at {directory / name}")
    proofs = directory / "proofs"
    files = {str(p.relative_to(proofs)) for p in proofs.rglob("*.lean")}
    listed = receipt["proofs"]
    require(files == {p["file"] for p in listed} and len(files) == len(listed), "Missing, duplicate or unlisted proof")
    for p in listed:
        path = proofs / p["file"]
        require(digest(path) == p["sha256"], f"Annual proof changed at {path}")
    for family in ("Timeline", "Editions"):
        rows = sum(p["rows"] for p in listed if p["file"].startswith(family))
        require(rows == 4 * receipt["counts"]["distinct_provisions"], f"{family} proof row count differs")
    return len(files)


def partition(counts):
    keys = {key for statuses in GROUPS.values() for key in statuses}
    require(counts.keys() <= keys and all(type(n) is int and n >= 0 for n in counts.values()),
            "Unknown or invalid annual start classification")
    return {key: sum(counts.get(k, 0) for k in statuses) for key, statuses in GROUPS.items()}


def check_ledgers(published, lifecycle, roster, as_of):
    """Both ledgers use identical ordering. Track a territory bit per unique address."""
    observed = {}
    starts = defaultdict(Counter)
    dated = set(GROUPS["whole_started"] + GROUPS["started_by"] + GROUPS["future"])
    for pub, life in zip(published, lifecycle, strict=True):
        act, path, territory = life["act"], life["path"], life["territory"]
        if (pub["act"], pub["path"], pub["territory"]) != (act, path, territory):
            raise ValueError(f"Different ledger identities at {path} in {territory}")
        if act not in roster or not path.startswith(act + "/") or territory not in BITS:
            raise ValueError(f"Unexpected address or territory at {path} in {territory}")
        prior = observed.get(path, 0)
        if prior & BITS[territory]:
            raise ValueError(f"Duplicate territory row at {path} in {territory}")
        observed[path] = prior | BITS[territory]
        status, *values = life["start"]
        if status in dated:
            day, = values
            if (date.fromisoformat(day) > as_of) != (status in GROUPS["future"]):
                raise ValueError(f"Start date on the wrong side of the cutoff at {path}")
        elif values:
            raise ValueError(f"Unexpected date for {status} at {path}")
        starts[act][status] += 1
    require(all(bits == 15 for bits in observed.values()), "Missing territory row")
    require(starts.keys() == roster.keys(), "Catalogue registration missing from the ledgers")
    counts = Counter()
    for owner, row in roster.items():
        require(dict(starts[owner]) == row["lifecycle_counts"] and
                sum(starts[owner].values()) == 4 * row["counts"]["distinct_provisions"],
                f"Per-Act ledger counts differ at {owner}")
        counts.update(starts[owner])
    return len(observed), counts


def source_capture(directory, year, receipt):
    if year == 2013:
        candidates = [directory / "sources.json"]
        expected = receipt["capture_hashes"]["sources.json"]
    else:
        root = ROOT / f"primary-{year}"
        candidates = (directory / "source-capture.json", root / "source-capture.json",
                      root / "original-commencement-capture.json")
        expected = receipt["capture_sha256"]
    source = next((p for p in candidates if p.is_file() and digest(p) == expected), None)
    require(source is not None, f"Missing annual source capture for {year}")
    return source, expected


def annual(year, registrations, catalogue_sha):
    root = ROOT / f"primary-{year}"
    directory = root / "provision-assessment" if year <= 2016 else root
    path = directory / "coverage.json"
    receipt = read(path)
    source, source_sha = source_capture(directory, year, receipt)
    manifest = read(source)
    require(receipt["year"] == manifest["year"] == year and receipt["as_of"] == manifest["audit_date"] == str(AS_OF)
            and manifest["catalogue_sha256"] == catalogue_sha and receipt["in_force_denominator"] is None,
            f"Annual review or catalogue identity mismatch at {year}")
    acts = {r["act"]: r for r in receipt["acts"]}
    require(acts.keys() == registrations == manifest["acts"].keys()
            and len(acts) == len(receipt["acts"]) == receipt["catalogue_registrations"],
            f"Annual registration set differs for {year}")
    proof_count = check_artifacts(directory, receipt)
    with gzip.open(directory / "provisions.jsonl.gz") as pub, gzip.open(directory / "lifecycle.jsonl.gz") as life:
        addresses, counts = check_ledgers(map(json.loads, pub), map(json.loads, life), acts, AS_OF)
    require(dict(counts) == receipt["lifecycle_counts"] and addresses == receipt["counts"]["distinct_provisions"],
            f"Annual totals differ for {year}")
    return {"year": year, "receipt": str(path.relative_to(ROOT)), "receipt_sha256": digest(path),
            "source": str(source.relative_to(ROOT)), "source_sha256": source_sha,
            "ledger_hashes": receipt["ledger_hashes"], "proof_files": proof_count,
            "registrations": len(acts), "addresses": addresses, "territory_rows": sum(counts.values()),
            "classifications": dict(counts), **partition(counts)}


def collect(first_year):
    years = range(first_year, 2026)
    owners = catalogue(years)
    catalogue_sha = digest(CATALOGUE)
    rows = [annual(year, owners[year], catalogue_sha) for year in years]
    starts = Counter()
    for row in rows:
        starts.update(row["classifications"])
    totals = {metric: sum(row[metric] for row in rows) for metric in METRICS}
    require(totals["territory_rows"] == totals["addresses"] * 4 == sum(partition(starts).values()),
            "Overall territory totals differ")
    return {"as_of": str(AS_OF), "catalogue_sha256": catalogue_sha, "reader_sha256": digest(Path(__file__)),
            "annual": rows, "totals": totals, "classifications": dict(starts), "in_force_denominator": None}


def proof(result):
    fields = (*METRICS, *(k for keys in GROUPS.values() for k in keys))
    lines = ["import Std", "", "namespace UKLaw.PrimarySpan", "", "private structure Counts where"]
    lines.extend(f"  {field} : Nat" for field in fields)
    lines += ["", "private def years : List Counts := ["]
    for i, row in enumerate(result["annual"]):
        numbers = {**row, **row["classifications"]}
        comma = "," if i + 1 != len(result["annual"]) else ""
        lines.append("  ⟨" + ", ".join(str(numbers.get(key, 0)) for key in fields) + "⟩" +
                     comma + f" -- {row['year']}")
    lines += ["]", "", "private def partition (r : Counts) : Bool :="]
    for name, statuses in GROUPS.items():
        lines.append(f"  r.{name} == " + " + ".join(f"r.{s}" for s in statuses) + " &&")
    lines += ["  r.territory_rows == 4 * r.addresses &&",
              "  r.territory_rows == " + " + ".join(f"r.{name}" for name in GROUPS),
              "", "theorem annualPartitions : years.all partition = true := by decide +kernel", "",
              "theorem summedReceipts :"]
    facts = [f"(years.map (·.{field})).sum = {result['totals'][field]}" for field in METRICS]
    totals = result["totals"]
    facts.extend([f"{totals['territory_rows']} = 4 * {totals['addresses']}",
                  f"{totals['territory_rows']} = " + " + ".join(str(totals[name]) for name in GROUPS)])
    lines.extend(["    " + " ∧\n    ".join(facts) + " := by decide +kernel", "", "end UKLaw.PrimarySpan", ""])
    return "\n".join(lines)


def report(result):
    totals = result["totals"]
    rows = result["annual"]
    start, end = rows[0]["year"], rows[-1]["year"]
    expected = "results/2026-12-11/primary-span" if start == 2013 else ".audit-cache/primary-span-trial"
    classes = result["classifications"]
    table = []
    for row in rows:
        link = f"[{row['year']}](../{row['receipt']})"
        table.append("| " + link + " | " + " | ".join(f"{row[key]:,}" for key in METRICS) + " |")
    table.append("| **Total** | " + " | ".join(f"**{totals[key]:,}**" for key in METRICS) + " |")
    table_text = "\n".join(table)
    return f"""# UK primary legislation, {start}–{end}

The annual assessments cover **{totals['registrations']:,} distinct catalogue registrations** for these years. The two annual ledgers agree on **{totals['addresses']:,} distinct provision addresses**. Each address occurs exactly once for England, Wales, Scotland and Northern Ireland, giving {totals['territory_rows']:,} rows in each ledger. The review date is 11 December 2026.

These counts describe commencement evidence. A start date alone cannot establish that wording remains in force. Repeals, expiry, savings, qualifications and later amendments may affect the result. No denominator for law currently in force is established.

## Annual checks

Each linked receipt records its own proof and ledger hashes. The five classification columns count address and territory pairs.

| Year | Registrations | Addresses | Rows | Whole start | Started by | Future | Outside extent | Unresolved | Proof files |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
{table_text}

* **Whole start** means a whole commencement date on or before the review date. **Started by** records a date by which the whole provision had begun, based on a remainder appointment.
* **Future** comprises {classes.get('wholeStartScheduled', 0):,} whole dates and {classes.get('remainderScheduled', 0):,} remainder dates scheduled after the review date.
* **Outside extent** records a territory excluded by the published extent. It says nothing about whether the same address operates elsewhere.
* **Unresolved** comprises {classes.get('noWholeAuthorityLocated', 0):,} rows without a whole commencement authority, {classes.get('extentUnresolved', 0):,} with unresolved extent and {classes.get('conflictingWholeDates', 0) + classes.get('conflictingWholeAndRemainderDates', 0):,} with conflicting dates. A missing authority is insufficient evidence of non-commencement.

## Evidence and limits

The [reader](../../../audit/primary_span.py) compares each annual roster with the [primary series in the captured catalogue](../published-inventory/registrations.jsonl), verifies each source manifest, each listed annual ledger digest and the complete annual Lean file inventory. It checks matching identities in the provision and lifecycle ledgers, reconstructs the territory counts and reconciles every Act or Measure with the annual totals. Separate case studies and overlapping later reviews do not add rows here.

The [aggregate Lean proof](Checked.lean) checks every annual partition, the sums and the four-territory identity. The [coverage receipt](coverage.json) pins its inputs. This run verifies annual proof files against their recorded hashes without rerunning the individual annual proofs. It does not prove that the extraction captured every legally significant provision, or that each interpretation of the law is correct.

Replay from the repository root with the annual files and Lean available.

```sh
python -m audit.primary_span --first-year {start} --expect {expected}/coverage.json --output .audit-cache/primary-span-replay
```
"""


def run(first_year, output, expect=None):
    result = collect(first_year)
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(prefix="span-", dir=output.parent) as temp:
        work = Path(temp)
        lean = work / "Checked.lean"
        lean.write_text(proof(result), encoding="utf-8")
        subprocess.run(["lake", "env", "lean", str(lean)], check=True)
        summary = work / "REPORT.md"
        summary.write_text(report(result), encoding="utf-8")
        result["proof_sha256"] = digest(lean)
        result["report_sha256"] = digest(summary)
        receipt = work / "coverage.json"
        receipt.write_text(json.dumps(result, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        if expect is not None:
            require(receipt.read_bytes() == expect.read_bytes(), "The cross-year receipt differs")
            for file in (lean, summary):
                require(file.read_bytes() == (expect.parent / file.name).read_bytes(),
                        f"Published {file.name} differs from the generated file")
        output.mkdir(exist_ok=True, parents=True)
        for file in (lean, summary, receipt):
            file.replace(output / file.name)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--first-year", type=int, choices=(2013, 2014), default=2013)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    if args.first_year != 2013 and args.output.resolve() == OUTPUT.resolve():
        parser.error("Use a scratch --output directory for a partial span")
    result = run(args.first_year, args.output, args.expect)
    print(json.dumps(result["totals"], indent=2))


if __name__ == "__main__":
    main()
