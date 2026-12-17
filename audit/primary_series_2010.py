"""Reconcile the 2010 primary assessment with the verified 2011–2025 series."""

import argparse
import json
import subprocess
from collections import Counter
from dataclasses import asdict
from pathlib import Path
from tempfile import TemporaryDirectory

from . import assessment_2010 as assessment
from . import extended_series as previous
from . import primary_span as span
from .bulk import json_file
from .bulk_inputs import digest
from .originals_2010 import AS_OF, ROOT, read
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

OUTPUT = span.ROOT / "primary-series-2010"
PRIOR = previous.OUTPUT / "coverage.json"
PRIOR_SHA = "48d5716ceb47feddfb6bfeec5d5410b2f1fb3ed9928acc3e86ef3a855480a9fd"
ANNUAL = assessment.OUTPUT
ANNUAL_RECEIPT = ANNUAL / "coverage.json"
BEFORE = previous.AFTER
AFTER = (1097, 687110, 2748440)


def rederive_rules(key, act, original, manifest, controls, policy, timing, sources):
    """Start from the incoming effects, independently of the reported Act list."""
    annual = assessment.annual
    index = annual.provisions(original)
    direct, _, _, _, review = policy.reviewed_start_rules(key, timing, original, None, index, {}, sources)
    feed = manifest["acts"][key]["effects"]
    starts = annual.effect_evidence(sources, feed)
    linked, entire, bindings = annual.appointment_bindings(policy, sources, key, original, index, starts,
                                                         manifest, controls)
    seen = {"/".join(a.clause.split("/")[:3]) for a, _ in policy.replacement}
    review["order_scopes"] = dict(Counter(a.quality for a, _ in policy.replacement))
    assessment.validate_appointments(key, {"orders": linked, "review": review}, seen)
    selected = list(direct)
    for group in bindings.values():
        for authority, ref in group:
            if authority.quality in ("whole", "remainder"):
                selected.append(annual.life.SourceRule(authority, "appointmentWithOrderChangesChecked", ref["url"]))
    actual = {"orders": linked, "whole_act_appointments": entire, "review": review,
              "direct_authorities": [asdict(r) for r in dict.fromkeys(selected)]}
    compare_order_review(key, act, actual)


def compare_order_review(key, act, verified):
    for name in ("orders", "review", "direct_authorities", "whole_act_appointments"):
        require(act[name] == json.loads(json.dumps(verified[name])), f"Reconstructed {name} differs at {key}")


def verify_inputs(directory, result):
    expected = {str(p.relative_to(ROOT)) for p in assessment.PRIOR}
    deps = {str(p) for p in (*assessment.annual.DEPENDENCIES, *assessment.dependencies())}
    require(result["capture_hashes"].keys() == previous.CAPTURES and result["prior_hashes"].keys() == expected
            and result["model_and_parser_hashes"].keys() == deps, "Missing annual dependency")
    for base, key in ((ROOT, "prior_hashes"), (Path("."), "model_and_parser_hashes")):
        for path, sha in result[key].items():
            require(digest(base / path) == sha, f"Annual input changed at {path}")
    require(digest(directory / "captures.json") == result["order_capture_sha256"], "Order inputs have changed")
    sources = OfficialSources(CACHE / "official", offline=True)
    originals = assessment.intake.collect(directory, sources)
    for name, capture in zip(assessment.annual.SOURCES, originals, strict=True):
        require(read(directory / name) == capture and digest(directory / name) == result["capture_hashes"][name],
                f"Different material at {name}")
    manifest, changes, welsh = originals
    texts = read(assessment.intake.DATES)
    acts = {r["act"]: r for r in result["acts"]}
    require(len(acts) == len(result["acts"]) == result["catalogue_registrations"] == 91
            and manifest["acts"].keys() == acts.keys() == texts["address_counts"].keys()
            and result["year"] == 2010 and result["as_of"] == str(AS_OF)
            and result["in_force_denominator"] is None and result["language_for_totals"] == "en"
            and len(welsh["acts"]) == result["welsh_pairs"] == 8,
            "Different annual roster, language or snapshot")
    require(result["instrument_searches_complete"] == result["instruments_received"] == len(changes["orders"]) == 161
            and not result["unreviewed_order_changes"], "Incomplete order review")
    ledger = read(assessment.scope.DIRECT)["acts"]
    readers = assessment.scope.readers(ledger)
    rules = read(assessment.effects.TIMING)["acts"]
    for key, act in acts.items():
        require(act["counts"]["distinct_provisions"] == texts["address_counts"][key]["distinct"],
                f"Address totals differ at {key}")
        original = assessment.audit.pinned(sources, manifest["acts"][key]["original"])
        policy = assessment.scope.ActPolicy(ledger, readers)
        rederive_rules(key, act, original, manifest, changes["orders"], policy, rules[key], sources)
    return acts


def annual_2010():
    summary = read(ANNUAL_RECEIPT)
    acts = verify_inputs(ANNUAL, summary)
    proofs = span.check_artifacts(ANNUAL, summary)
    addresses, counts, flagged = previous.check_year_ledgers(ANNUAL, acts)
    require(addresses == summary["counts"]["distinct_provisions"] == 71949
            and dict(counts) == summary["lifecycle_counts"]
            and sum(p["rows"] for p in summary["proofs"] if p["file"].startswith("AuthorityEvidence"))
            == summary["case_counts"]["authority_evidence"]["rows"] == 4 * addresses,
            "Independent annual counts differ")
    return {"year": 2010, "receipt": str(ANNUAL_RECEIPT.relative_to(span.ROOT)),
            "receipt_sha256": digest(ANNUAL_RECEIPT), "source": str((ANNUAL / "sources.json").relative_to(span.ROOT)),
            "source_sha256": summary["capture_hashes"]["sources.json"], "ledger_hashes": summary["ledger_hashes"],
            "registrations": len(acts), "addresses": addresses, "territory_rows": sum(counts.values()),
            "classifications": dict(counts), "proof_files": proofs, "resolved": 0, **span.partition(counts)}, flagged


def aggregate(rows):
    before, classes = previous.aggregate(rows[1:])
    first = rows[0]
    split = span.partition(first["classifications"])
    require(first["year"] == 2010 and first["resolved"] == 0
            and all(type(first[k]) is int and first[k] >= 0 for k in span.METRICS)
            and all(first[k] == v for k, v in split.items())
            and 4 * first["addresses"] == first["territory_rows"] == sum(split.values()),
            "Wrong 2010 partition")
    total = {k: before[k] + first[k] for k in span.METRICS}
    outcomes = Counter(classes)
    outcomes.update(first["classifications"])
    require(tuple(total[k] for k in previous.IDENTITIES) == AFTER, "Unexpected combined totals")
    return total, dict(outcomes)


def collect(work):
    require(digest(PRIOR) == PRIOR_SHA, "Earlier proof receipt differs")
    history = previous.run(work / "prior", PRIOR)
    require(history["in_force_denominator"] is None and history["as_of"] == str(AS_OF)
            and not history["remaining_conflicts"], "Review the previous series")
    row, flagged = annual_2010()
    rows = [row, *history["annual"]]
    totals, classes = aggregate(rows)
    decisions = previous.check_bundle(previous.REVIEW)["conflicts"]
    # Reapply only the recorded conflict decisions to the per-Act open index.
    # Their annual totals have already been adjusted by the earlier proof.
    _, selected = previous.courts_adjustment(previous.check_bundle(previous.BASE)["annual"],
                                              decisions, history["further_resolutions"])
    unresolved, pending = previous.remaining(rows, selected, flagged, expected_resolved=34)
    require(sum(sum(r.values()) for r in unresolved.values()) == totals["unresolved"]
            and len(pending) == sum(classes.get(k, 0) for k in previous.CONFLICTS)
            and {k: v for k, v in unresolved.items() if k.split("/")[1] != "2010"}
            == history["unresolved_by_registration"], "A previously reviewed open count has changed")
    inputs = (PRIOR, ANNUAL_RECEIPT, previous.BASE, previous.REVIEW, span.CATALOGUE, Path("audit/extended_series.py"),
              Path("audit/primary_span.py"), Path("audit/primary_series_2010.py"))
    return {"as_of": str(AS_OF), "annual": rows, "totals": totals, "classifications": classes,
            "earlier_resolutions": 34, "remaining_conflicts": pending, "unresolved_by_registration": unresolved,
            "in_force_denominator": None, "sources": {str(p): digest(p) for p in inputs}}


def proof(data):
    base = span.proof(data).replace("UKLaw.PrimarySpan", "UKLaw.PrimarySeries2010")
    checks = ["years.length = 16", "(years.take 1 |>.map (·.registrations)).sum = 83 + 8"]
    for key, n in zip(previous.IDENTITIES, BEFORE, strict=True):
        checks.append(f"((years.drop 1).map (·.{key})).sum = {n}")
    for key in span.GROUPS["unresolved"]:
        total = sum(v.get(key, 0) for v in data["unresolved_by_registration"].values())
        checks.append(f"(years.map (·.{key})).sum = {total}")
    theorem = "theorem extensionAndOpenRows :\n    " + " ∧\n    ".join(checks) + " := by decide +kernel\n\n"
    return base.replace("end UKLaw.PrimarySeries2010", theorem + "end UKLaw.PrimarySeries2010")


def report(data):
    totals, classes = data["totals"], data["classifications"]
    table = []
    for row in data["annual"]:
        table.append(f"| [{row['year']}](../{row['receipt']}) | " +
                     " | ".join(f"{row[k]:,}" for k in span.METRICS) + " |")
    table.append("| **Total** | " + " | ".join(f"**{totals[k]:,}**" for k in span.METRICS) + " |")
    qualifier = " The table groups identical candidates across territories." if data["remaining_conflicts"] else ""
    table_text = "\n".join(table)
    return f"""# Commencement evidence for UK primary legislation, 2010–2025

The series covers **{totals['registrations']:,} registrations** and **{totals['addresses']:,} distinct provision addresses** as of 11 December 2026. Each address has four results, one each for England, Wales, Scotland and Northern Ireland. [The 2010 intake](../primary-2010/REPORT.md) adds 83 registrations and eight Welsh Measures. Five local Acts have no dated comparison. English addresses supply the counts. Welsh counterparts are checked separately and add no duplicate registrations.

**{totals['whole_started']:,} territory rows have an exact whole start** and **{totals['started_by']:,} have an upper bound**. The second group covers the remainder of an already partly commenced provision. A start may have been followed by amendment, expiry, repeal or a saving for earlier cases. These counts cannot establish a proportion of UK law currently in force.

| Year | Registrations | Addresses | Territory rows | Whole start | Started by | Future | Outside extent | Unresolved | Annual proof files |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
{table_text}

The future column combines {classes.get('wholeStartScheduled', 0):,} scheduled whole dates and {classes.get('remainderScheduled', 0):,} later bounds after the snapshot. Outside extent excludes the territory on the recorded evidence. An unresolved row cannot establish that the provision is dormant.

## Evidence still needed

* {classes.get('noWholeAuthorityLocated', 0):,} rows lack enough authority for a whole date or bound.
* {classes.get('extentUnresolved', 0):,} lack a resolved territorial extent.
* {len(data['remaining_conflicts']):,} have competing dates.{qualifier}

{previous.conflict_table(data['remaining_conflicts'])}

The [receipt](coverage.json) lists unresolved counts for {len(data['unresolved_by_registration']):,} registrations by reason and identifies each remaining conflict separately. Each annual receipt links to its assessment directory. The lifecycle ledger in that directory retains each original result. The [prior review](../primary-span-conflicts/REPORT.md) resolved five rows in 2015 and 25 in 2017. The 2013 follow-up resolves the other four. Each adjustment is counted once.

## Verification and limits

The [reader](../../../audit/primary_series_2010.py) replays the pinned [2011–2025 series](../primary-series-2011/REPORT.md), including the earlier review. For 2010 it checks the combined registration inventory, [dated editions](../primary-2010/editions/dated-sources.json), annual inputs, proofs and ledger hashes. It pairs each publication row with its lifecycle row and checks all four territories once per address. The [Lean proof](Checked.lean) checks partitions, sums, prior totals and the remaining conflict count. Annual proof files are counted within their assessments and checked by hash here. Running their kernel checks again requires the individual annual replays.

The results concern these primary registrations and the commencement evidence examined for them. They leave individual legal effects, savings, factual conditions, earlier primary law, the full body of secondary law and case law outside the aggregate. Separate case studies add no addresses.

With the cached official sources in place, an independent replay compares the receipt, report and proof byte for byte.

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.primary_series_2010 --expect {OUTPUT}/coverage.json --output .audit-cache/series-2010-replay
~~~
"""


def run(output=OUTPUT, expected=None):
    if expected is not None:
        previous.check_bundle(expected)
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(prefix="extended-", dir=output.parent) as temp:
        work = Path(temp)
        result = collect(work)
        lean = work / "Checked.lean"
        lean.write_text(proof(result), encoding="utf-8")
        subprocess.run(["lake", "env", "lean", str(lean)], check=True)
        summary = work / "REPORT.md"
        summary.write_text(report(result), encoding="utf-8")
        result.update(proof_sha256=digest(lean), report_sha256=digest(summary))
        coverage = work / "coverage.json"
        json_file(coverage, result)
        if expected is not None:
            require(expected.read_bytes() == coverage.read_bytes() and
                    all((expected.parent / p.name).read_bytes() == p.read_bytes() for p in (summary, lean)),
                    "Extended series differs from expected outputs")
            if output.resolve() == expected.parent.resolve():
                return result
        output.mkdir(exist_ok=True)
        for file in (lean, summary, coverage):
            file.replace(output / file.name)
        return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    print(json.dumps(run(args.output, args.expect)["totals"], indent=2))


if __name__ == "__main__":
    main()
