"""Combine earlier annual ledgers with the reviewed 2013–2025 commencement series."""

import argparse
import gzip
import json
import subprocess
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

from . import primary_span as span
from . import primary_span_conflicts as conflicts
from .bulk import json_file
from .bulk_inputs import digest
from .primary_commencement import AS_OF
from .recovered_appointments import require

OUTPUT = span.ROOT / "primary-series"
FIRST = 2012


def additional_year(year, roster):
    root = span.ROOT / f"primary-{year}"
    directory = root / "provision-assessment"
    path = directory / "coverage.json"
    summary = span.read(path)
    manifest = span.read(directory / "sources.json")
    require(manifest["year"] == summary["year"] == year and summary["as_of"] == manifest["audit_date"] == str(AS_OF)
            and manifest["catalogue_sha256"] == digest(span.CATALOGUE) and summary["in_force_denominator"] is None,
            f"Wrong cohort at {year}")
    for base, key in ((directory, "capture_hashes"), (root, "prior_hashes"), (Path("."), "model_and_parser_hashes")):
        for name, sha in summary[key].items():
            require(digest(base / name) == sha, f"Annual provenance mismatch at {name}")
    acts = {r["act"]: r for r in summary["acts"]}
    require(acts.keys() == manifest["acts"].keys() == roster and len(acts) == len(summary["acts"])
            == summary["catalogue_registrations"], f"Registration mismatch at {year}")
    proofs = span.check_artifacts(directory, summary)
    with gzip.open(directory / "provisions.jsonl.gz") as pub, gzip.open(directory / "lifecycle.jsonl.gz") as life:
        addresses, counts = span.check_ledgers(map(json.loads, pub), map(json.loads, life), acts, AS_OF)
    require(dict(counts) == summary["lifecycle_counts"] and addresses == summary["counts"]["distinct_provisions"]
            and addresses == span.read(root / "dated-sources.json")["totals"]["distinct"], "Annual count mismatch")
    return {"year": year, "receipt": str(path.relative_to(span.ROOT)), "receipt_sha256": digest(path),
            "registrations": len(acts), "addresses": addresses, "territory_rows": sum(counts.values()),
            "classifications": dict(counts), "proof_files": proofs, **span.partition(counts)}


def adjusted(row, n):
    counts = dict(row["classifications"])
    require(type(n) is int and 0 <= n <= counts.get("conflictingWholeDates", 0), "Unmatched conflict adjustment")
    if n:
        counts["conflictingWholeDates"] -= n
        counts["wholeStarted"] = counts.get("wholeStarted", 0) + n
    revised = span.partition(counts)
    require(row["territory_rows"] == row["addresses"] * 4 == sum(revised.values())
            and row["unresolved"] == revised["unresolved"] + n
            and row["whole_started"] + n == revised["whole_started"], "Invalid reclassification")
    return {**row, "classifications": counts, "resolved": n, **revised}


def collect(work):
    base = span.OUTPUT / "coverage.json"
    amended = conflicts.OUTPUT / "coverage.json"
    history = span.run(2013, work / "history", base)
    review = conflicts.run(work / "review", amended)
    changes = Counter(int(r["act"].split("/")[1]) for r in review["conflicts"]
                      if r["reviewed_start"] != conflicts.UNRESOLVED)
    rows = [adjusted(r, changes[r["year"]]) for r in history["annual"]]
    require(sum(changes.values()) == review["resolved"] == sum(r["resolved"] for r in rows)
            and all(sum(r[key] for r in rows) == review["after_conflict_review"][key] for key in span.METRICS),
            "Reviewed totals disagree")
    roster = span.catalogue(range(FIRST, 2026))
    rows = [adjusted(additional_year(year, roster[year]), 0) for year in range(FIRST, 2013)] + rows
    require([r["year"] for r in rows] == list(range(FIRST, 2026))
            and all(row["registrations"] == len(roster[row["year"]]) for row in rows), "Missing or duplicate year")
    classes = Counter()
    for row in rows:
        classes.update(row["classifications"])
    totals = {key: sum(row[key] for row in rows) for key in span.METRICS}
    require(all(totals[k] == n for k, n in span.partition(classes).items()), "Wrong territory totals")
    return {"as_of": str(AS_OF), "annual": rows, "totals": totals, "classifications": dict(classes),
            "prior_conflicts_resolved": review["resolved"], "in_force_denominator": None,
            "sources": {str(p): digest(p) for p in (base, amended, span.CATALOGUE, Path("audit/primary_series.py"),
                                                     Path("audit/primary_span.py"), Path("audit/primary_span_conflicts.py"))}}


def report(result):
    first, last = result["annual"][0]["year"], result["annual"][-1]["year"]
    line = []
    for row in result["annual"]:
        line.append(f"| [{row['year']}](../{row['receipt']}) | " +
                    " | ".join(f"{row[k]:,}" for k in span.METRICS) + " |")
    totals, classes = result["totals"], result["classifications"]
    line.append("| **Total** | " + " | ".join(f"**{totals[k]:,}**" for k in span.METRICS) + " |")
    table = "\n".join(line)
    count = classes.get("conflictingWholeDates", 0) + classes.get("conflictingWholeAndRemainderDates", 0)
    return f"""# Commencement of UK primary legislation, {first}–{last}

As of 11 December 2026 the assessment covers **{totals['registrations']:,} registrations** and **{totals['addresses']:,} distinct provision addresses**. Each address has separate results for England, Wales, Scotland and Northern Ireland. The four results describe evidence of commencement in the relevant territory. A provision that commenced may have been repealed, superseded or saved for particular cases.

| Year | Registrations | Addresses | Territory rows | Whole start | Started by | Future | Outside extent | Unresolved | Annual proof files |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
{table}

A **whole start** has a specific day. **Started by** records an upper bound where a later instrument commenced the remainder. **Future** records starts or bounds after the review date. **Outside extent** means the territory falls outside the recorded territorial scope. An address can be inside scope and still have no verified start.

The unresolved rows include {classes.get('noWholeAuthorityLocated', 0):,} without sufficient commencement authority, {classes.get('extentUnresolved', 0):,} without a resolved territorial scope and {count:,} conflicting dates. An unresolved row cannot establish that the provision is dormant.

The [reader](../../../audit/primary_series.py) replays the [2013–2025 comparison](../primary-span/REPORT.md) and its [conflict review](../primary-span-conflicts/REPORT.md). It moves {result['prior_conflicts_resolved']} previously conflicting rows to whole starts exactly once. It checks each earlier year's roster, evidence hashes, proof inventory and the two complete address and territory ledgers. Annual proof files are counted within the provision assessments. Separate case studies add no addresses. The [Lean proof](Checked.lean) checks partitions and sums. The [receipt](coverage.json) identifies the annual inputs. This comparison checks the published annual proof hashes. Full kernel replays for the individual years have separate instructions.

No UK-wide percentage of currently operative law follows from these counts. The current series covers primary registrations for these years. A legal answer may also depend on earlier Acts, later amendments, secondary rules, transitional provisions, the relevant facts and binding judgments.

```sh
python -m audit.primary_series --expect results/2026-12-11/primary-series/coverage.json --output .audit-cache/series-replay
```
"""


def run(output, expected):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        work = Path(temp)
        result = collect(work)
        proof = work / "Checked.lean"
        proof.write_text(span.proof(result).replace("UKLaw.PrimarySpan", "UKLaw.PrimarySeries"))
        subprocess.run(["lake", "env", "lean", str(proof)], check=True)
        summary = work / "REPORT.md"
        summary.write_text(report(result))
        result.update(proof_sha256=digest(proof), report_sha256=digest(summary))
        coverage = work / "coverage.json"
        json_file(coverage, result)
        if expected:
            require(expected.read_bytes() == coverage.read_bytes() and
                    all((expected.parent / f.name).read_bytes() == f.read_bytes() for f in (proof, summary)),
                    "Annual comparison differs from published files")
        output.mkdir(exist_ok=True)
        for file in (proof, summary, coverage):
            file.replace(output / file.name)
        return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    print(run(args.output, args.expect)["totals"])
