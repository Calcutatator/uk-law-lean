"""Append 2011 to the pinned 2012–25 primary commencement series and preserve its conflict review."""

import argparse
import gzip
import json
import subprocess
import sys
from collections import Counter, defaultdict
from pathlib import Path
from tempfile import TemporaryDirectory

from . import annual_timing_2011 as timing
from . import primary_series as prior
from . import primary_span as span
from . import primary_span_conflicts as conflicts
from .bulk import json_file
from .bulk_inputs import digest
from .primary_commencement import AS_OF
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

OUTPUT = span.ROOT / "primary-series-2011"
BASE = prior.OUTPUT / "coverage.json"
BASE_SHA = "0b8667293bde3634b3d33f130d0e5262416e3984ff042390a80daf9ea1abc6f7"
REVIEW = conflicts.OUTPUT / "coverage.json"
ANNUAL = timing.ROOT / "provision-assessment"
DATES = timing.ROOT / "editions/dated-sources.json"
CAPTURES = {"sources.json", "order-changes.json", "welsh-editions.json"}
CONFLICTS = ("conflictingWholeDates", "conflictingWholeAndRemainderDates")
IDENTITIES = ("registrations", "addresses", "territory_rows")
BEFORE = (926, 556985, 2227940)
AFTER = (1006, 615161, 2460644)


def check_bundle(path):
    data = span.read(path)
    for name, key in (("Checked.lean", "proof_sha256"), ("REPORT.md", "report_sha256")):
        require(digest(path.parent / name) == data[key], f"{name} differs from {path}")
    return data


def roster_2011(manifest, summary, dates, bilingual, sources):
    regular, extra, measures, _ = timing.inventory(sources)
    owners = regular.keys() | extra.keys()
    acts = {r["act"]: r for r in summary["acts"]}
    require(summary["year"] == manifest["year"] == 2011 and
            summary["as_of"] == manifest["audit_date"] == dates["as_of"] == bilingual["as_of"] == str(AS_OF)
            and manifest["catalogue_sha256"] == digest(span.CATALOGUE)
            and summary["language_for_totals"] == dates["language_for_totals"] == "en"
            and summary["in_force_denominator"] is None and dates["in_force_denominator"] is None,
            "Wrong 2011 identity, language or snapshot")
    require(len(regular) == 73 and extra.keys() == measures.keys() == bilingual["acts"].keys()
            == {f"mwa/2011/{n}" for n in range(1, 8)} and summary["welsh_pairs"] == 7
            and len(owners) == len(summary["acts"]) == summary["catalogue_registrations"] == 80
            and owners == acts.keys() == manifest["acts"].keys() == dates["by_act"].keys()
            == dates["address_counts"].keys(), "2011 roster or language pairs differ")
    for owner in sorted(owners):
        entry = manifest["acts"][owner]
        expected = regular[owner] if owner in regular else measures[owner]
        dated = dates["by_act"][owner]
        require(entry["original"] == expected["original"] and entry["dated"] ==
                {k: dated[k] for k in ("url", "sha256")} and entry["effects"]["complete"]
                and acts[owner]["counts"]["distinct_provisions"] == dates["address_counts"][owner]["distinct"],
                f"Different original, dated text, feed or address count at {owner}")
        if owner in measures:
            require(bilingual["acts"][owner] == {k: expected[k + "_cy"] for k in ("original", "dated")},
                    f"Welsh counterparts changed at {owner}")
    return acts


def annual_hashes(directory, summary):
    from . import assessment_2011 as assessment

    require(summary["capture_hashes"].keys() == CAPTURES and
            summary["prior_hashes"].keys() == {str(p.relative_to(timing.ROOT)) for p in assessment.PRIOR}
            and {"audit/assessment_2011.py", "audit/annual_timing_2011.py", "audit/annual_scope_2011.py",
                 "audit/annual_provisions.py", "audit/authority_evidence.py"} <= summary["model_and_parser_hashes"].keys(),
            "Missing annual source, dependency or prior receipt")
    for base, key in ((directory, "capture_hashes"), (timing.ROOT, "prior_hashes"), (Path("."), "model_and_parser_hashes")):
        for name, sha in summary[key].items():
            require(not Path(name).is_absolute() and ".." not in Path(name).parts and digest(base / name) == sha,
                    f"Changed annual input at {name}")
    controls = span.read(directory / "order-changes.json")
    original = span.read(directory / "sources.json")
    require(controls["as_of"] == str(AS_OF) and controls["orders"].keys() == original["orders"].keys()
            and len(controls["orders"]) == summary["instrument_searches_complete"] == summary["instruments_received"]
            and all(c["complete"] and original["orders"][k].get("sha256") for k, c in controls["orders"].items()),
            "Incomplete 2011 order intake or change search")
    proof_files = span.check_artifacts(directory, summary)
    pairs = 4 * summary["counts"]["distinct_provisions"]
    require(sum(p["rows"] for p in summary["proofs"] if p["file"].startswith("AuthorityEvidence")) ==
            summary["case_counts"]["authority_evidence"]["rows"] == pairs,
            "The 2011 authority evidence does not cover every pair")
    return proof_files


def conflict(row):
    return {k: row[k] for k in ("act", "path", "territory", "start", "whole_days", "remainder_days")}


def check_year_ledgers(directory, acts):
    flagged = []

    def timeline(stream):
        for row in map(json.loads, stream):
            if row["start"][0] in CONFLICTS:
                flagged.append(conflict(row))
            yield row

    with gzip.open(directory / "provisions.jsonl.gz") as pub, gzip.open(directory / "lifecycle.jsonl.gz") as life:
        addresses, counts = span.check_ledgers(map(json.loads, pub), timeline(life), acts, AS_OF)
    return addresses, counts, flagged


def annual_2011():
    path = ANNUAL / "coverage.json"
    summary = span.read(path)
    proofs = annual_hashes(ANNUAL, summary)
    dates = span.read(DATES)
    acts = roster_2011(span.read(ANNUAL / "sources.json"), summary, dates, span.read(ANNUAL / "welsh-editions.json"),
                       OfficialSources(CACHE / "official", offline=True))
    addresses, counts, flagged = check_year_ledgers(ANNUAL, acts)
    require(dict(counts) == summary["lifecycle_counts"] and
            addresses == summary["counts"]["distinct_provisions"] == dates["totals"]["distinct"],
            "Annual counts differ from the 2011 ledgers")
    row = {"year": 2011, "receipt": str(path.relative_to(span.ROOT)), "receipt_sha256": digest(path),
           "source": str((ANNUAL / "sources.json").relative_to(span.ROOT)),
           "source_sha256": summary["capture_hashes"]["sources.json"], "ledger_hashes": summary["ledger_hashes"],
           "registrations": len(acts), "addresses": addresses, "territory_rows": sum(counts.values()),
           "classifications": dict(counts), "proof_files": proofs, "resolved": 0, **span.partition(counts)}
    return row, flagged


def aggregate(rows):
    classes = Counter()
    require([r["year"] for r in rows] == list(range(2011, 2026)), "Missing, unordered or duplicate year")
    for row in rows:
        partition = span.partition(row["classifications"])
        require(all(type(row[k]) is int and row[k] >= 0 for k in span.METRICS)
                and all(partition[k] == row[k] for k in partition)
                and row["territory_rows"] == 4 * row["addresses"] == sum(partition.values()),
                f"Invalid partition for {row['year']}")
        classes.update(row["classifications"])
    totals = {metric: sum(row[metric] for row in rows) for metric in span.METRICS}
    require(tuple(totals[k] for k in IDENTITIES) == AFTER and
            tuple(totals[k] - rows[0][k] for k in IDENTITIES) == BEFORE, "Registration or address totals changed")
    return totals, dict(classes)


def courts_adjustment(rows, decisions, reviewed):
    """Match the four raw unresolved results before allowing one historical reassessment."""
    target = "ukpga/2013/22/schedule/8/paragraph/13"
    original = [d for d in decisions if d["reviewed_start"] == conflicts.UNRESOLVED]
    require(len(original) == len(reviewed) == 4 and {d["territory"] for d in original} == set(span.TERRITORIES)
            and all(d["path"] == target and d["act"] == "ukpga/2013/22"
                    and d["whole_days"] == ["2013-05-08", "2013-10-07"] and not d["remainder_days"]
                    and {**d, "first_start": "2013-05-08"} in reviewed for d in original),
            "Different evidence for the 2013 conflict")
    changed = [r for r in rows if r["year"] == 2013]
    require(len(changed) == 1 and changed[0]["resolved"] == 0, "Duplicate or missing adjustment for 2013")
    result = [prior.adjusted(r, len(original)) if r["year"] == 2013 else r for r in rows]
    return result, [d | {"reviewed_start": "2013-05-08"} if d in original else d for d in decisions]


def remaining(rows, decisions, new_conflicts, *, expected_resolved=30):
    """Keep annual counts unchanged. Apply earlier decisions only to the per-registration unresolved index."""
    resolutions = Counter()
    pending = [*new_conflicts]
    identities = set()
    for row in decisions:
        key = row["path"], row["territory"]
        require(key not in identities and row["start"] == ["conflictingWholeDates"]
                and row["path"].startswith(row["act"] + "/") and row["territory"] in span.TERRITORIES,
                "Invalid or duplicate conflict decision")
        identities.add(key)
        if row["reviewed_start"] == conflicts.UNRESOLVED:
            pending.append(conflict(row))
        else:
            resolutions[row["act"]] += 1
    require(len(identities) == 34 and sum(resolutions.values()) == expected_resolved, "Prior conflict review changed")
    require(len({(r["path"], r["territory"]) for r in pending}) == len(pending)
            and all(r["path"].startswith(r["act"] + "/") and r["territory"] in span.TERRITORIES
                    and r["start"][0] in CONFLICTS for r in pending), "Invalid or duplicate remaining conflict")
    by_act = Counter((r["act"], r["start"][0]) for r in pending)
    outstanding = {}
    seen = set()
    for row in rows:
        receipt = span.ROOT / row["receipt"]
        require(digest(receipt) == row["receipt_sha256"], f"Annual receipt changed at {receipt}")
        acts = span.read(receipt)["acts"]
        observed = Counter()
        resolved = 0
        for act in acts:
            key = act["act"]
            require(key not in seen and int(key.split("/")[1]) == row["year"], f"Invalid series identity {key}")
            seen.add(key)
            counts = Counter(act["lifecycle_counts"])
            n = resolutions[key]
            if n:
                require(n <= counts["conflictingWholeDates"], "Unmatched earlier decision")
                counts["conflictingWholeDates"] -= n
                counts["wholeStarted"] += n
                resolved += n
            require(all(counts[k] == by_act[key, k] for k in CONFLICTS), f"Conflicts disagree at {key}")
            observed.update(counts)
            open_counts = {k: counts[k] for k in span.GROUPS["unresolved"] if counts[k]}
            if open_counts:
                outstanding[key] = open_counts
        require(len(acts) == row["registrations"] and resolved == row["resolved"]
                and observed == Counter(row["classifications"]), f"Reviewed annual totals differ at {row['year']}")
    require(resolutions.keys() <= seen and all(r["act"] in seen for r in pending),
            "Conflict concerns an unregistered Act")
    return outstanding, pending


def collect(work):
    require(digest(BASE) == BASE_SHA, "Earlier published series changed")
    check_bundle(BASE)
    row, flagged = annual_2011()
    history = prior.run(work / "prior", BASE)
    require(history["in_force_denominator"] is None and history["as_of"] == str(AS_OF)
            and history["sources"][str(REVIEW)] == digest(REVIEW)
            and history["prior_conflicts_resolved"] == 30, "Wrong prior series or conflict review")
    from . import courts_repetition_2013 as courts

    court_receipt = courts.OUTPUT / "coverage.json"
    subprocess.run([sys.executable, "-m", "audit.courts_repetition_2013", "--output", str(work / "courts"),
                    "--expect", str(court_receipt)], check=True)
    evidence = span.read(court_receipt)
    rows, decisions = courts_adjustment([row, *history["annual"]], check_bundle(REVIEW)["conflicts"], evidence["decisions"])
    totals, classes = aggregate(rows)
    unresolved, pending = remaining(rows, decisions, flagged, expected_resolved=34)
    require(sum(sum(v.values()) for v in unresolved.values()) == totals["unresolved"]
            and len(pending) == sum(classes.get(k, 0) for k in CONFLICTS), "Incomplete unresolved inventory")
    inputs = (BASE, REVIEW, court_receipt, Path("audit/courts_repetition_2013.py"), span.CATALOGUE, DATES, ANNUAL / "coverage.json", Path("audit/primary_series.py"),
              Path("audit/extended_series.py"), Path("audit/annual_timing_2011.py"))
    return {"as_of": str(AS_OF), "annual": rows, "totals": totals, "classifications": classes,
            "prior_conflicts_resolved": 30, "further_resolutions": evidence["decisions"],
            "remaining_conflicts": pending, "unresolved_by_registration": unresolved,
            "in_force_denominator": None, "sources": {str(p): digest(p) for p in inputs}}


def proof(data):
    base = span.proof(data).replace("UKLaw.PrimarySpan", "UKLaw.ExtendedSeries")
    corrected = ", ".join(str(row["resolved"]) for row in data["annual"])
    checks = [
        "years.length = 15", "73 + 7 = (years.take 1 |>.map (·.registrations)).sum",
        f"([{corrected}] : List Nat).sum = {data['prior_conflicts_resolved']} + {len(data.get('further_resolutions', ()))}",
        ("(years.map (·.conflictingWholeDates)).sum + (years.map (·.conflictingWholeAndRemainderDates)).sum"
         f" = {len(data['remaining_conflicts'])}"),
    ]
    for key, n in zip(IDENTITIES, BEFORE, strict=True):
        checks.append(f"((years.drop 1).map (·.{key})).sum = {n}")
    for key in span.GROUPS["unresolved"]:
        total = sum(v.get(key, 0) for v in data["unresolved_by_registration"].values())
        checks.append(f"(years.map (·.{key})).sum = {total}")
    theorem = "theorem extensionAndOpenRows :\n    " + " ∧\n    ".join(checks) + " := by decide +kernel\n\n"
    return base.replace("end UKLaw.ExtendedSeries", theorem + "end UKLaw.ExtendedSeries")


def conflict_table(rows):
    if not rows:
        return ("All 34 originally conflicting territory rows now have a reviewed first commencement date. "
                "The [2013 follow-up](../primary-2013/courts-repetition/REPORT.md) supports 8 May 2013 for "
                "Schedule 8 paragraph 13 of the Crime and Courts Act 2013 in all four territories. "
                "It preserves the October reference and distinguishes commencement from the changeover event.")
    grouped = defaultdict(list)
    for row in rows:
        key = row["path"], tuple(row["whole_days"]), tuple(row["remainder_days"])
        grouped[key].append(row["territory"])
    names = dict(zip(span.TERRITORIES, ("England", "Wales", "Scotland", "Northern Ireland"), strict=True))
    lines = ["| Provision | Territories | Whole dates | Remainder bounds |",
             "| --- | --- | --- | --- |"]
    for (path, whole, bounds), territories in sorted(grouped.items()):
        areas = ", ".join(names[k] for k in span.TERRITORIES if k in territories)
        lines.append(f"| [{path}](https://www.legislation.gov.uk/{path}) | {areas} | "
                     f"{', '.join(whole) or '—'} | {', '.join(bounds) or '—'} |")
    return "\n".join(lines)


def report(data):
    totals, classes = data["totals"], data["classifications"]
    table = []
    for row in data["annual"]:
        table.append(f"| [{row['year']}](../{row['receipt']}) | " +
                     " | ".join(f"{row[k]:,}" for k in span.METRICS) + " |")
    table.append("| **Total** | " + " | ".join(f"**{totals[k]:,}**" for k in span.METRICS) + " |")
    qualifier = " The table groups identical candidates across territories." if data["remaining_conflicts"] else ""
    table_text = "\n".join(table)
    return f"""# Commencement evidence for UK primary legislation, 2011–2025

The series covers **{totals['registrations']:,} registrations** and **{totals['addresses']:,} distinct provision addresses** as of 11 December 2026. Each address has four results, one each for England, Wales, Scotland and Northern Ireland. The 2011 intake adds 73 registrations and [seven Welsh Measures](../primary-2011/welsh-measures/coverage.json). English addresses supply the counts. Welsh counterparts are checked separately and add no duplicate registrations.

**{totals['whole_started']:,} territory rows have an exact whole start** and **{totals['started_by']:,} have an upper bound**. The second group covers the remainder of an already partly commenced provision. A start may have been followed by amendment, expiry, repeal or a saving for earlier cases. These counts cannot establish a proportion of UK law currently in force.

| Year | Registrations | Addresses | Territory rows | Whole start | Started by | Future | Outside extent | Unresolved | Annual proof files |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
{table_text}

The future column combines {classes.get('wholeStartScheduled', 0):,} scheduled whole dates and {classes.get('remainderScheduled', 0):,} later bounds after the snapshot. Outside extent excludes the territory on the recorded evidence. An unresolved row cannot establish that the provision is dormant.

## Evidence still needed

* {classes.get('noWholeAuthorityLocated', 0):,} rows lack enough authority for a whole date or bound.
* {classes.get('extentUnresolved', 0):,} lack a resolved territorial extent.
* {len(data['remaining_conflicts']):,} have competing dates.{qualifier}

{conflict_table(data['remaining_conflicts'])}

The [receipt](coverage.json) lists unresolved counts for {len(data['unresolved_by_registration']):,} registrations by reason and identifies each remaining conflict separately. Each annual receipt links to its assessment directory. The lifecycle ledger in that directory retains each original result. The [prior review](../primary-span-conflicts/REPORT.md) resolved five rows in 2015 and 25 in 2017. The 2013 follow-up resolves the other four. Each adjustment is counted once.

## Verification and limits

The [reader](../../../audit/extended_series.py) replays the pinned [2012–2025 series](../primary-series/REPORT.md), including the earlier review. For 2011 it checks the combined registration inventory, [dated editions](../primary-2011/editions/dated-sources.json), annual inputs, proofs and ledger hashes. It pairs each publication row with its lifecycle row and checks all four territories once per address. The [Lean proof](Checked.lean) checks partitions, sums, prior totals and the remaining conflict count. Annual proof files are counted within their assessments and checked by hash here. Running their kernel checks again requires the individual annual replays.

The results concern these primary registrations and the commencement evidence examined for them. They leave individual legal effects, savings, factual conditions, earlier primary law, the full body of secondary law and case law outside the aggregate. Separate case studies add no addresses.

With the cached official sources in place, an independent replay compares the receipt, report and proof byte for byte.

~~~sh
uv run --python 3.12 --with 'duckdb==1.4.4' python -m audit.extended_series --expect {OUTPUT}/coverage.json --output .audit-cache/extended-series-replay
~~~
"""


def run(output=OUTPUT, expected=None):
    if expected is not None:
        check_bundle(expected)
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
