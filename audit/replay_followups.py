"""Recompile the selected 2009, follow-up and wording evidence against the checked Lean library."""

import argparse
import subprocess
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from tempfile import TemporaryDirectory

from . import additional_followups as additional
from . import (
    library_axioms,
    territory_extensions,
    territory_orders,
    territory_profiles,
    territory_reopenings,
    territory_reviews,
    worker_protection,
)
from .bulk import json_file
from .bulk_inputs import digest
from .editions_2009 import AS_OF, read
from .recovered_appointments import require

ROOT = Path("results") / str(AS_OF)
OUTPUT = ROOT / "followup-replay"
FIRST = str(additional.earlier.OUTPUT.relative_to(ROOT))
SECOND = str(additional.OUTPUT.relative_to(ROOT))
STUDIES = tuple(
    str(p.relative_to(ROOT))
    for p in (*sorted(additional.earlier.STUDIES), *(m.OUTPUT for m in additional.STUDIES))
)
PROFILES = "territory-profiles"
TARGETED = tuple(folder for folder, _ in territory_profiles.FINAL.values())
BATCHES = (territory_extensions.ORIGINAL, territory_extensions.FOLLOWING, territory_reviews.BATCH)
EXTENDED, DECISIONS, REVIEWS = (batch.output.name for batch in BATCHES)
NEW_STUDIES = tuple(folder for batch in BATCHES for folder, *_ in batch.studies.values())
WORKERS = worker_protection.OUTPUT.name
REOPENED = territory_reopenings.OUTPUT.name
LATER = territory_orders.BATCH
ORDERS = LATER.output.name
LATER_STUDIES = tuple(folder for folder, *_ in LATER.studies.values())
SUPPLEMENTS = (PROFILES, *TARGETED, EXTENDED, DECISIONS, REVIEWS, REOPENED, ORDERS, *NEW_STUDIES, *LATER_STUDIES, WORKERS,
               "tax-publications", "primary-2017/marketing-wording", "income-tax-rates")
SCOPE = ("primary-2009", *STUDIES, FIRST, SECOND, *SUPPLEMENTS, "wording-register", "wording-editions")
EXAMPLES = ("ConstructionPaymentCases", "CorporateInterestCases", "PerpetuitiesCases", "Territory2009",
            "TaxPartCases", worker_protection.CASES.stem)
LIBRARY = ROOT / "library-axioms/coverage.json"


def verify_files(root, files):
    for path, sha in files.items():
        require(digest(root / path) == sha, f"Source changed at {root / path}")


def verify_supplement(folder, record):
    require(record["as_of"] == str(AS_OF), f"Unexpected review date for {folder}")
    dependencies = [record[k] for k in ("inputs", "dependencies") if k in record]
    require(dependencies and all(dependencies), f"No source hashes for {folder}")
    for hashes in dependencies:
        verify_files(Path("."), hashes)
    verify_files(folder, record["outputs"])
    proofs = {str(p.relative_to(folder)) for p in folder.rglob("*.lean")}
    require(proofs and proofs == {k for k in record["outputs"] if k.endswith(".lean")},
            f"Missing or unlisted proof at {folder}")


def cumulative_answers(first, series):
    require(first["totals"] == series["before"] and first["resolved"] == series["earlier_resolved"],
            "Follow-up baselines differ")
    total = series["resolved"] + series["earlier_resolved"]
    require(series["before"]["unresolved"] - series["totals"]["unresolved"] == series["resolved"]
            and first["before"]["unresolved"] - series["totals"]["unresolved"] == total,
            "Cumulative answer count differs from the fall in unresolved rows")
    return total


def verify_extension(batch, records, receipts, earlier):
    """Reconcile a batch against its own input, consuming only previously open pairs."""
    previous, current = records[batch.base.name], records[batch.output.name]
    changes = {src: records[folder]["resolved"] for src, (folder, *_) in batch.studies.items()}
    inputs = [batch.base.name, *(folder for folder, *_ in batch.studies.values())]
    require(all(current["dependencies"].get(str(receipts[k])) == digest(receipts[k])
                and records[k]["in_force_denominator"] is None for k in inputs),
            "Missing baseline or study dependency")
    total = sum(changes.values())
    counts = current["addresses_by_unresolved_territories"]
    before, after = previous["totals"], current["totals"]
    require(current["in_force_denominator"] is None and current["before_final"] == before
            and current["changes"] == changes and current["earlier_resolved"] == earlier
            and current["resolved"] == total == before["unresolved"] - after["unresolved"]
            and current["addresses"] == sum(counts) == previous["addresses"] == after["addresses"]
            and len(counts) == 5 and sum(i * n for i, n in enumerate(counts)) == after["unresolved"]
            and sum(current["ordinary"].values()) == sum(current["provenance"].values())
            == after["territory_rows"] == before["territory_rows"],
            "Extended territory and study totals disagree")
    provenance = previous["provenance"].copy()
    require(not changes.keys() & provenance.keys(), "Repeated study code")
    provenance["annual"] -= total
    ordinary = Counter(previous["ordinary"])
    ordinary["startNeedsReview"] -= total
    ordinary.update(current["changed_ordinary"])
    require(current["provenance"] == provenance | changes and ordinary == Counter(current["ordinary"])
            and sum(current["changed_ordinary"].values()) == total, "Review history differs from prior batch")
    moved = Counter()
    classes = Counter(previous["classifications"])
    for row in current["movements"]:
        old, new, n = row["old"], row["new"], row["pairs"]
        require(old in territory_profiles.OPEN and n > 0
                and (new in additional.earlier.DESTINATION or new == territory_profiles.UNSTARTED),
                "Only transitions from open to reviewed results can count as answers")
        moved[row["study"]] += n
        classes[old] -= n
        classes[new] += n
    ahead = (*territory_profiles.span.GROUPS["future"], territory_profiles.UNSTARTED)
    require(moved == changes and classes == Counter(current["classifications"])
            and all(classes[k] == after[v] for k, v in additional.earlier.DESTINATION.items())
            and sum(classes[k] for k in ahead) == after["future"],
            "Study movements do not explain the new classifications")
    return earlier + total


def verify_reopening(previous, current, receipt, answers):
    """Withdrawn annual dates add open questions. They never change the count of answers."""
    total = current["reopened"]
    code = territory_reopenings.CODE
    before, after = previous["totals"], current["totals"]
    counts = current["addresses_by_unresolved_territories"]
    require(current["in_force_denominator"] is None and current["before_final"] == before
            and current["dependencies"].get(str(receipt)) == digest(receipt)
            and current["resolved"] == 0 and current["earlier_resolved"] == answers and total > 0
            and after["unresolved"] == before["unresolved"] + total
            and current["addresses"] == sum(counts) == previous["addresses"] == after["addresses"]
            and sum(i * n for i, n in enumerate(counts)) == after["unresolved"]
            and after["territory_rows"] == before["territory_rows"], "Reopened totals disagree")
    provenance = previous["provenance"].copy()
    require(code not in provenance, "Repeated study code")
    provenance["annual"] -= total
    ordinary = Counter(previous["ordinary"])
    ordinary.subtract(current["reopened_ordinary"])
    ordinary["startNeedsReview"] += total
    classes = Counter(previous["classifications"])
    for row in current["movements"]:
        old, new, n = row["old"], row["new"], row["pairs"]
        require(row["study"] == code and old in territory_profiles.POSITIVE and new in territory_profiles.OPEN
                and n > 0, "Only dated annual results can be reopened")
        classes[old] -= n
        classes[new] += n
    require(current["provenance"] == provenance | {code: total} and +ordinary == Counter(current["ordinary"])
            and sum(current["reopened_ordinary"].values()) == total == sum(r["pairs"] for r in current["movements"])
            and classes == Counter(current["classifications"])
            and all(classes[k] == after[v] for k, v in additional.earlier.DESTINATION.items()),
            "Reopened history differs from the prior comparison")
    return total


def verify_workers(record):
    """Bind the standalone cases and checked dates to the worker evidence, outside pair totals."""
    manifest = read(worker_protection.MANIFEST)
    require(record["in_force_denominator"] is None and record["dates"]["snapshot"] == str(AS_OF)
            and all(record["dependencies"].get(str(path)) == digest(path)
                    for path in (worker_protection.CASES, worker_protection.MANIFEST))
            and record["sources"] == manifest["statutes_and_feeds"]
            and record["judgments"].keys() == manifest["cases"].keys() == worker_protection.ANCHORS.keys(),
            "Worker case evidence differs from the review scope")
    for key, spec in manifest["cases"].items():
        decision = record["judgments"][key]
        _, pins = worker_protection.ANCHORS[key]
        require(all(decision[k] == v for k, v in spec.items())
                and decision["locations"] == [{"pdf_page": p, "paragraph": n} for p, n, _ in pins],
                f"Worker judgment differs at {key}")


def evidence():
    library = read(LIBRARY)
    files = library_axioms.modules()
    require(library["modules"].keys() == files.keys() and library["module_count"] == len(files)
            and not library["unexpected_axioms"] and library["unsafe_declarations"] == 0,
            "The library receipt has a different scope or unreviewed declarations")
    verify_files(Path("."), library["inputs"])
    verify_files(Path("."), {str(p): library["modules"][k]["source_sha256"] for k, p in files.items()})
    sources = {}
    counts = {}
    for folder in SCOPE:
        paths = sorted((ROOT / folder).rglob("*.lean"))
        require(paths, f"No proof sources in {folder}")
        counts[folder] = len(paths)
        sources.update({str(f): digest(f) for f in paths})
    for name in EXAMPLES:
        path = Path("audit") / (name + ".lean")
        sources[str(path)] = digest(path)
    counts["audit"] = len(EXAMPLES)
    require(len(sources) == sum(counts.values()), "Overlapping proof scopes")
    return sources, counts


def receipt():
    folders = (FIRST, SECOND, "primary-2009/original-timing", "primary-2009/territory-review",
               "wording-register", "wording-editions", *SUPPLEMENTS)
    receipts = {name: ROOT / name / "coverage.json" for name in folders}
    first, series, annual, areas, register, versions, *extra = map(read, receipts.values())
    for d in (first, series, annual, areas):
        require(d["in_force_denominator"] is None and d["as_of"] == str(AS_OF), "Check the snapshot and scope")
    for d, folder in [(first, FIRST), (series, SECOND), (annual, "primary-2009/original-timing"),
                      (areas, "primary-2009/territory-review")]:
        verify_files(ROOT / folder, d["outputs"])
    require(first["sources"].items() <= series["sources"].items()
            and series["sources"].get(str(receipts[FIRST])) == digest(receipts[FIRST])
            and "audit/TaxPartCases.lean" in series["sources"]
            and all(str(p) in series["sources"] for name in STUDIES for p in (ROOT / name).rglob("*.lean")),
            "Missing proof or changed baseline in the combined sources")
    verify_files(Path("."), series["sources"])
    records_by_folder = dict(zip(SUPPLEMENTS, extra, strict=True))
    for name, record in records_by_folder.items():
        verify_supplement(ROOT / name, record)
    verify_workers(records_by_folder[WORKERS])
    profiles = records_by_folder[PROFILES]
    counts = profiles["addresses_by_unresolved_territories"]
    changes, records = territory_profiles.adjusted()
    require(profiles["before_final"] == series["totals"]
            and all(profiles[k] == changes[k] for k in ("totals", "annual", "classifications", "movements"))
            and sum(profiles["provenance"][k] for k in territory_profiles.FINAL) == len(records),
            "Final adjustments differ from the source decisions")
    resolved = series["totals"]["unresolved"] - profiles["totals"]["unresolved"]
    require(resolved == sum(r["prior"][0] in territory_profiles.OPEN for _, r in records.values()),
            "Only previously open questions count as answers")
    require(profiles["in_force_denominator"] is None and len(counts) == 5
            and profiles["addresses"] == sum(counts) == series["totals"]["addresses"]
            and sum(i * n for i, n in enumerate(counts)) == profiles["totals"]["unresolved"]
            and sum(profiles["ordinary"].values()) == sum(profiles["provenance"].values()) == series["totals"]["territory_rows"]
            and profiles["dependencies"][str(receipts[SECOND])] == digest(receipts[SECOND]),
            "Address comparison differs from combined pair counts")
    cumulative = cumulative_answers(first, series) + resolved
    for batch in BATCHES:
        cumulative = verify_extension(batch, records_by_folder, receipts, cumulative)
    reopened = verify_reopening(records_by_folder[REVIEWS], records_by_folder[REOPENED], receipts[REVIEWS], cumulative)
    cumulative = verify_extension(LATER, records_by_folder, receipts, cumulative)
    profiles = records_by_folder[ORDERS]
    counts = profiles["addresses_by_unresolved_territories"]
    require(cumulative - reopened == first["before"]["unresolved"] - profiles["totals"]["unresolved"],
            "Cumulative answer count differs from the original baseline")
    verify_files(Path("."), versions["dependencies"])
    verify_files(ROOT, register["source_sha256"])
    require(versions["register_sha256"] == digest(ROOT / "wording-register/occurrences.json")
            == register["register_sha256"] and register["occurrences"] == len(versions["rows"])
            and Counter(r["kind"] for r in versions["rows"]) == versions["counts"], "Mismatched wording evidence")
    for group, d in (("wording-register", register), ("wording-editions", versions)):
        verify_files(ROOT / group, {"Checked.lean": d["proof_sha256"], "REPORT.md": d["report_sha256"]})
    require(digest(ROOT / "wording-editions/index.html") == versions["html_sha256"], "Search page differs")
    t, a = profiles["totals"], areas["starts"]
    classes = ("whole_started", "started_by", "future", "outside_extent", "unresolved")
    require(all(sum(row[k] for k in classes) == row["territory_rows"] == row["addresses"] * 4
                for row in (t, *profiles["annual"].values()))
            and set(profiles["annual"]) == {str(y) for y in range(2010, 2026)}
            and all(sum(row[k] for row in profiles["annual"].values()) == v
                    for k, v in t.items() if k != "proof_files"), "2010–2025 partition mismatch")
    require(sum(annual["counts"].values()) == annual["addresses"] and
            sum(a.values()) == areas["pairs"] == sum(areas["follow_up"].values()) and
            areas["pairs"] - areas["follow_up"]["noDate"] == a["exact"] + a["bound"], "2009 partition mismatch")
    return {"as_of": str(AS_OF), "in_force_denominator": None,
            "2009_original": annual["counts"], "2009_territory": a, "2009_follow_up": areas["follow_up"],
            "address_findings": profiles["addresses_by_finding"], "addresses_by_unresolved_territories": counts,
            "2010_to_2025": t, "follow_up_answers": cumulative,
            "wording_editions": versions["counts"],
            "occurrences": register["occurrences"], "instruments": register["instruments"],
            "inputs": {str(p): digest(p) for p in (LIBRARY, Path("audit/replay_followups.py"), *receipts.values())}}


def check(path):
    subprocess.run(["lake", "env", "lean", "-j1", "-DwarningAsError=true", path], check=True)


def run(output=OUTPUT, expected=None, jobs=3):
    previous = receipt()
    sources, counts = evidence()
    if expected is not None:
        baseline = read(expected / "coverage.json")
        require(baseline["sources"] == sources, "Changed set of Lean files or different proof source")
    subprocess.run(["lake", "build", "UKLaw", "UKLawTests"], check=True)
    with ThreadPoolExecutor(max_workers=jobs) as pool:
        list(pool.map(check, sources))
    require(evidence() == (sources, counts) and receipt() == previous, "Evidence changed during replay")
    result = previous | {"sources": sources, "file_counts": counts, "proof_sources_checked": len(sources)}
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(dir=output.parent) as temp:
        path = Path(temp) / "coverage.json"
        json_file(path, result)
        if expected is not None:
            require(path.read_bytes() == (expected / path.name).read_bytes(), "Different evidence receipt")
        if expected is None or expected.resolve() != output.resolve():
            output.mkdir(exist_ok=True)
            path.replace(output / path.name)
    print(len(sources), counts)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    parser.add_argument("--jobs", type=int, default=3)
    args = parser.parse_args()
    run(args.output, args.expect, args.jobs)
