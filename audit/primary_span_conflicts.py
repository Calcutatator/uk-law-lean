"""Reconcile conflicting primary commencement rows without rewriting annual ledgers."""

import argparse
import gzip
import json
import subprocess
from collections import Counter
from datetime import date, timedelta
from pathlib import Path
from tempfile import TemporaryDirectory

from . import crime_appointments_2013 as crime
from . import criminal_finances_commencement as finance
from . import primary_2015_review as justice
from . import primary_span as span
from .bulk_inputs import digest
from .primary_commencement import AS_OF, effect_evidence
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

OUTPUT = span.ROOT / "primary-span-conflicts"
CRIME = span.ROOT / "primary-2013/provision-assessment"
DATES = {crime.ACT: ["2013-05-08", "2013-10-07"], justice.JUSTICE: ["2015-07-25", "2016-10-31"],
         finance.ACT: ["2017-10-31", "2018-01-31"]}
UNRESOLVED = "unresolved"


def original_rows(baseline):
    require(baseline["as_of"] == str(AS_OF) and baseline["reader_sha256"] == digest(Path(span.__file__))
            and baseline["proof_sha256"] == digest(span.OUTPUT / "Checked.lean")
            and span.proof(baseline) == (span.OUTPUT / "Checked.lean").read_text()
            and [r["year"] for r in baseline["annual"]] == list(range(2013, 2026)),
            "Baseline provenance changed")
    result = []
    for year in baseline["annual"]:
        path = span.ROOT / year["receipt"]
        ledger = path.parent / "lifecycle.jsonl.gz"
        require(year["receipt_sha256"] == digest(path) and year["ledger_hashes"][ledger.name] ==
                span.read(path)["ledger_hashes"][ledger.name] == digest(ledger), "Annual lifecycle digest differs")
        with gzip.open(ledger) as file:
            rows = [json.loads(line) for line in file if b"conflictingWhole" in line]
        require(len(rows) == year["classifications"].get("conflictingWholeDates", 0)
                and all(r["start"] == ["conflictingWholeDates"] and int(r["act"].split("/")[1]) == year["year"]
                        for r in rows), "Annual conflict inventory changed")
        result.extend(rows)
    require(len(result) == baseline["classifications"]["conflictingWholeDates"] == 34, "Review baseline conflicts")
    return result


def reviewed_sources(sources):
    capture = span.read(CRIME / "sources.json")
    receipt = span.read(CRIME / "coverage.json")
    require(digest(CRIME / "sources.json") == receipt["capture_hashes"]["sources.json"], "2013 manifest changed")
    act, = (r for r in receipt["acts"] if r["act"] == crime.ACT)
    overlap = crime.compare(sources, capture, sources.document(crime.ACT, str(AS_OF)), act["orders"],
                            effect_evidence(sources, capture["acts"][crime.ACT]["effects"]))
    require(overlap == act["review"]["repeated_appointments"] and overlap["overlap"] == [13],
            "2013 review changed")
    ni = span.read(justice.OUTPUT / "sources.json")
    require(ni["as_of"] == str(AS_OF) and ni["model_sha256"] == digest(justice.MODEL) and
            justice.review_justice(sources) == ni["justice"], "2015 Justice evidence differs")
    for name in ("Cases.lean", "SourceDates.lean"):
        require(digest(justice.OUTPUT / name) == ni["lean_proofs"][name], "2015 proof changed")
    order_file = finance.ROOT / "order-changes.json"
    manifest = finance.ROOT / "source-capture.json"
    recorded = span.read(finance.OUTPUT / "sources.json")
    source = span.read(manifest)
    verified = finance.verify(sources, source["acts"][finance.ACT]["effects"], span.read(order_file), source,
                              finance.ROOT / "lifecycle.jsonl.gz")
    require(all(recorded[key] == value for key, value in json.loads(json.dumps(verified)).items())
            and recorded["capture_sha256"] == digest(manifest) and recorded["order_changes_sha256"] == digest(order_file)
            and recorded["model_sha256"] == digest(finance.MODEL) and recorded["script_sha256"] == digest(Path(finance.__file__))
            and recorded["proof"]["sha256"] == digest(finance.OUTPUT / "CriminalFinancesCases.lean"),
            "2017 review or proofs changed")
    return ni["justice"], recorded


def reconcile(rows, ni, finances):
    expected = {(crime.ACT + "/schedule/8/paragraph/13", t): UNRESOLVED for t in span.TERRITORIES}
    first = (date.fromisoformat(ni["assent"]) + timedelta(days=1)).isoformat()
    require([first, ni["order_day"]] == DATES[justice.JUSTICE] and len(ni["covered_conflict_rows"]) == 5,
            "Justice commencement changed")
    for path in ni["covered_conflict_rows"]:
        expected[path, "northernIreland"] = first
    originals = {}
    for case in finances["reviewed_ledger_rows"]:
        key = case["path"], case["territory"]
        require(key not in expected, "Repeated review identity")
        expected[key] = case["verified_whole_commencement"]
        originals[key] = {k: v for k, v in case.items() if k != "verified_whole_commencement"}
    require(len(expected) == 34 and len(originals) == 25, "Review identity count differs")
    decisions = []
    for row in rows:
        key = row["path"], row["territory"]
        require(key in expected and row["act"] in DATES and row["path"].startswith(row["act"] + "/")
                and row["whole_days"] == DATES[row["act"]] and row["start"] == ["conflictingWholeDates"]
                and row["extent_reading"] == "insidePublishedExtent" and row["remainder_days"] == []
                and row["ordinary"] == ["startNeedsReview"], f"Unexpected or duplicate conflict at {key}")
        if key in originals:
            require(row == originals[key], f"2017 source row differs at {key}")
        decisions.append({**row, "reviewed_start": expected.pop(key)})
    require(not expected, "Conflict left out of the replay")
    outcomes = dict(Counter(r["reviewed_start"] for r in decisions))
    require(outcomes == {UNRESOLVED: 4, "2015-07-25": 5, "2017-10-31": 19, "2021-06-28": 6},
            "Reviewed date partition changed")
    return decisions, outcomes


def evidence():
    path = span.OUTPUT / "coverage.json"
    baseline = span.read(path)
    rows = original_rows(baseline)
    sources = OfficialSources(CACHE / "official", offline=True)
    ni, finances = reviewed_sources(sources)
    decisions, outcomes = reconcile(rows, ni, finances)
    adjusted = baseline["totals"].copy()
    resolved = len(rows) - outcomes[UNRESOLVED]
    adjusted["whole_started"] += resolved
    adjusted["unresolved"] -= resolved
    files = [path, CRIME / "coverage.json", justice.OUTPUT / "sources.json", finance.OUTPUT / "sources.json",
             justice.MODEL, finance.MODEL, Path(crime.__file__), Path(justice.__file__), Path(finance.__file__),
             Path(__file__), Path("UKLaw/Interpretation/ProvisionLifecycle.lean")]
    return {"as_of": str(AS_OF), "baseline": baseline["totals"], "after_conflict_review": adjusted,
            "outcomes": outcomes, "resolved": resolved, "conflicts": decisions, "in_force_denominator": None,
            "inputs": {str(p.resolve().relative_to(Path.cwd())): digest(p) for p in files}}


def proof(result):
    tests = ["""import UKLaw.Legislation.NorthernIrelandJusticeCommencement
import UKLaw.Legislation.CriminalFinancesCommencement

open Std.Time UKLaw.Legislation.NorthernIrelandJusticeCommencement
open UKLaw.CriminalFinancesCommencement UKLaw.Interpretation.ProvisionLifecycle

private def reviewedDay : StartReading → Option PlainDate
  | .wholeStarted day => some day
  | _ => none
""", f"private def auditDay : PlainDate := {day_term(result['as_of'])}", ""]
    names = []
    for n, row in enumerate(result["conflicts"]):
        owner, territory = row["act"], row["territory"]
        relative = row["path"].removeprefix(owner + "/")
        days = ", ".join(day_term(d) for d in row["whole_days"])
        original = f"readStart auditDay .insidePublishedExtent [{days}] []"
        if owner == crime.ACT:
            value = f"reviewedDay ({original})"
        elif owner == justice.JUSTICE:
            value = f'reviewedDay (commencement auditDay "{relative}")'
        else:
            paragraph = finance.PARAGRAPHS[int(relative.split("/")[3])]
            value = f"wholeCommencement .{paragraph} .{territory}"
        expected = "none" if row["reviewed_start"] == UNRESOLVED else "some " + day_term(row["reviewed_start"])
        names.append(f"row{n}")
        tests.extend([f"-- {row['path']} in {territory}",
                      f"example : {original} = .conflictingWholeDates := by decide +kernel",
                      f"private def row{n} : Option PlainDate := {value}",
                      f"example : row{n} = {expected} := by decide +kernel", ""])
    tests.append("private def rows := [" + ", ".join(names) + "]")
    before, after = result["baseline"], result["after_conflict_review"]
    facts = [f"rows.length = {len(names)}", f"(rows.filter Option.isSome).length = {result['resolved']}",
             f"(rows.filter Option.isNone).length = {result['outcomes'][UNRESOLVED]}"]
    for day, count in result["outcomes"].items():
        if day != UNRESOLVED:
            facts.append(f"(rows.filter (· == some {day_term(day)})).length = {count}")
    facts.extend([f"{before['whole_started']} + (rows.filter Option.isSome).length = {after['whole_started']}",
                  f"{after['unresolved']} + (rows.filter Option.isSome).length = {before['unresolved']}",
                  " + ".join(str(after[k]) for k in span.GROUPS) + f" = {before['territory_rows']}"])
    tests.append("theorem reviewPartition :\n    " + " ∧\n    ".join(facts) + " := by decide +kernel\n")
    return "\n".join(tests)


def report(result):
    before, after = result["baseline"], result["after_conflict_review"]
    return f"""# Conflicting commencement dates in primary legislation, 2013–2025

The [original assessment](../primary-span/REPORT.md) flagged **34** provision and territory pairs at {result['as_of']}. Source review supplies a whole commencement date for **30** pairs. The four remaining pairs concern one paragraph.

| Act and provisions | Rows | Reviewed whole commencement |
| --- | ---: | --- |
| Crime and Courts Act 2013, Schedule 8 paragraph 13 | 4 | Unresolved in all four territories |
| Justice Act (Northern Ireland) 2015, Schedule 8 paragraphs 1–3 and children | 5 | 25 July 2015 in Northern Ireland |
| Criminal Finances Act 2017, Schedule 1 paragraphs 6, 14 and 24 and children | 19 | 31 October 2017 where applicable in Great Britain |
| Criminal Finances Act 2017, Schedule 1 paragraphs 14 and 24 and children | 6 | 28 June 2021 in Northern Ireland |

[Article 2(n) of S.I. 2013/1042](https://www.legislation.gov.uk/uksi/2013/1042/article/2/made) names paragraph 13 for 8 May 2013. [Article 3(v) of S.I. 2013/1682](https://www.legislation.gov.uk/uksi/2013/1682/article/3/made) includes it within a range for 7 October 2013. The [2013 review](../primary-2013/provision-assessment/coverage.json) verifies that the publisher attributes paragraph 13 to May and lists the other 180 of 181 paragraphs for October. The effect of the second appointment remains open in this model.

The [Justice Act review](../primary-2015/justice-commencement/REPORT.md) applies section 106(1)(d) directly. The appointment power covers other provisions. The [Criminal Finances review](../primary-2017/criminal-finances-commencement/REPORT.md) checks territorial qualifications. Neither the October 2017 nor the January 2018 order covers the six Northern Ireland rows. The [2021 order](https://www.legislation.gov.uk/uksi/2021/724/regulation/3/made) does.

## Effect on the assessment

Applying only these decisions moves the whole commencement count from {before['whole_started']:,} to **{after['whole_started']:,}** and the unresolved count from {before['unresolved']:,} to **{after['unresolved']:,}**. All {before['territory_rows']:,} rows remain accounted for. The original annual files are unchanged. A commencement date alone cannot establish continuing force, legal effect in a particular case or a drafting error.

The [reader](../../../audit/primary_span_conflicts.py) checks annual ledger hashes and matches every conflicting address, territory and date pair once. It reruns the three source reviews from the offline cache. The [receipt](coverage.json) lists each original row and decision. The [Lean proof](Checked.lean) checks the source models for 2015 and 2017, the generic conflicting date rule for 2013 and the resulting partition. Row matching and text extraction remain Python checks.

Replay from the repository root with the official source cache.

```sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_span_conflicts --expect {OUTPUT}/coverage.json --output .audit-cache/primary-span-conflicts-replay
```
"""


def run(output, expect=None):
    result = evidence()
    subprocess.run(["lake", "build", "UKLaw.Legislation.NorthernIrelandJusticeCommencement",
                    "UKLaw.Legislation.CriminalFinancesCommencement"], check=True)
    for dependency in (justice.OUTPUT / "Cases.lean", justice.OUTPUT / "SourceDates.lean",
                       finance.OUTPUT / "CriminalFinancesCases.lean"):
        subprocess.run(["lake", "env", "lean", str(dependency)], check=True)
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(prefix="conflicts-", dir=output.parent) as temp:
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
            require(receipt.read_bytes() == expect.read_bytes(), "The conflict receipt differs")
            for file in (lean, summary):
                require(file.read_bytes() == (expect.parent / file.name).read_bytes(),
                        f"Published {file.name} differs from the generated file")
        output.mkdir(exist_ok=True, parents=True)
        for file in (lean, summary, receipt):
            file.replace(output / file.name)
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    print(json.dumps(run(args.output, args.expect)["outcomes"], indent=2))


if __name__ == "__main__":
    main()
