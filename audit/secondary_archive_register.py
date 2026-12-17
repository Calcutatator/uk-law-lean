"""Reconcile the dated secondary catalogue cohorts with the publisher's total."""

import argparse
import json
import re
import subprocess
from collections import Counter
from itertools import chain
from pathlib import Path

from .bulk_inputs import digest
from .primary_cohort_sources import manifest_write
from .published_inventory import AS_OF, catalogue_entries, facet_counts, read_pages
from .recovered_appointments import require
from .secondary_catalogue import SECONDARY, acquire_inputs
from .secondary_effects import BASE, CURRENT_CATALOGUE, cohort_registrations, json_gzip
from .sources import ATOM, CACHE, TNA, OfficialSources

OUTPUT = BASE / "complete-register"
COHORT_NAME = re.compile(r"[0-9]{4}-[0-9]{4}")


def reconcile_ledger(published, ledger, item):
    observed = {row["act"]: row for row in ledger}
    require(len(observed) == len(ledger) and published.keys() == observed.keys(),
            f"The checked ledger and official identities differ for {item}")
    for key, row in published.items():
        evidence = observed[key]
        require((row.series, row.year, row.title, row.source_url, row.source_sha256) == (
            evidence["series"], evidence["year"], evidence["title"], evidence["source_url"], evidence["source_sha256"]),
            f"The checked registration or its catalogue locator differs for {key}")
    return Counter(row.series for row in published.values())


def historical(sources, directory):
    coverage = directory / "coverage.json"
    capture = directory / "catalogue-capture.json"
    ledger = directory / "registrations.jsonl.gz"
    receipt = json.loads(coverage.read_bytes())
    years = list(map(int, directory.name.split("-")))
    require(receipt["as_of"] == str(AS_OF) and receipt["registration_years"] == years
            and receipt["capture_sha256"] == digest(capture) and receipt["ledgers"][ledger.name] == digest(ledger),
            f"The pinned historical catalogue evidence differs for {directory.name}")
    published = acquire_inputs(sources, json.loads(capture.read_bytes()))
    rows = list(json_gzip(ledger))
    counts = reconcile_ledger(published, rows, directory.name)
    text_evidence = dict(Counter(row["text_evidence"] for row in rows))
    require(sum(counts.values()) == receipt["registrations"] and counts == receipt["by_series"],
            f"The recorded series totals differ for {directory.name}")
    return published.keys(), {"years": years, "count": len(published), "by_series": dict(sorted(counts.items())),
                              "text_evidence": text_evidence, "coverage_sha256": digest(coverage), "ledger_sha256": digest(ledger),
                              "catalogue_pages": len(receipt["catalogue_pages"])}


def current_year(sources):
    coverage = CURRENT_CATALOGUE.parent / "coverage.json"
    receipt = json.loads(coverage.read_bytes())
    year = AS_OF.year
    require(receipt["as_of"] == str(AS_OF) and receipt["registration_ledger_sha256"] == digest(CURRENT_CATALOGUE),
            "The current-year checked ledger differs")
    urls = {key: value for key, value in receipt["inputs"]["catalogue_pages"].items()
            if key.startswith(f"{TNA}/secondary/{year}/data.feed?")}
    first, = (u for u in urls if "&page=" not in u)
    pages = read_pages(sources, first)
    require({page.url: page.digest for page in pages} == urls, "The current-year catalogue pages differ")
    official = catalogue_entries(pages, "secondary", year, AS_OF)
    rows = list(cohort_registrations(str(year)).values())
    counts = reconcile_ledger(official, rows, str(year))
    require(receipt["by_catalogue_group"][f"secondary-{year}"] == len(official), "The current-year count differs")
    return official.keys(), {"years": [year, year], "count": len(official), "by_series": dict(sorted(counts.items())),
                             "text_evidence": dict(Counter(row["text_evidence"] for row in rows)),
                             "coverage_sha256": digest(coverage), "ledger_sha256": digest(CURRENT_CATALOGUE),
                             "catalogue_pages": len(pages)}


def evidence():
    sources = OfficialSources(CACHE / "official", offline=True)
    cohorts = []
    seen = set()
    expected_year = 1200
    totals = Counter()
    text_evidence = Counter()
    historical_cohorts = (historical(sources, p) for p in sorted(BASE.iterdir()) if COHORT_NAME.fullmatch(p.name))
    for identities, cohort in chain(historical_cohorts, (current_year(sources),)):
        first, last = cohort["years"]
        require(first == expected_year and first <= last and not (seen & identities),
                f"The published catalogue cohorts have a gap or repeat an identity from {first}")
        expected_year = last + 1
        seen.update(identities)
        totals.update(cohort["by_series"])
        text_evidence.update(cohort["text_evidence"])
        cohorts.append(cohort)
    require(expected_year == AS_OF.year + 1, "The catalogue register does not reach the audit year")
    aggregate = sources.read(SECONDARY)
    listed = {series: facet.count for series, facet in facet_counts(aggregate).items()}
    require(totals == listed and len(seen) == sum(listed.values()), "The publisher's secondary counts differ")
    return {"as_of": str(AS_OF), "cohorts": cohorts, "unique_registrations": len(seen),
            "publisher_by_series": dict(sorted(listed.items())), "in_force_denominator": None,
            "text_evidence_at_catalogue_reconciliation": dict(sorted(text_evidence.items())),
            "publisher_source": {"url": aggregate.url, "sha256": aggregate.digest,
                                 "updated": aggregate.root.findtext(ATOM + "updated")}}


def pair_terms(counts):
    return "[" + ", ".join(f"({json.dumps(name)}, {count})" for name, count in counts.items()) + "]"


def proof_source(result):
    cohorts = ",\n  ".join(f"({c['years'][0]}, {c['years'][1]}, {c['count']}, {pair_terms(c['by_series'])})"
                             for c in result["cohorts"])
    return f"""import Std

private def cohorts : List (Nat × Nat × Nat × List (String × Nat)) := [
  {cohorts}
]

private def published : List (String × Nat) := {pair_terms(result['publisher_by_series'])}

private def countSeries (series : String) : Nat :=
  (cohorts.map fun (_, _, _, counts) => ((counts.filter (·.1 == series)).map Prod.snd).sum).sum

theorem catalogueYearRangesAreContiguous :
    cohorts.head?.map Prod.fst = some 1200 ∧
    cohorts.getLast?.map (fun (_, endYear, _, _) => endYear) = some {AS_OF.year} ∧
    cohorts.all (fun (startYear, endYear, _, _) => startYear ≤ endYear) = true ∧
    (cohorts.zip (cohorts.drop 1)).all (fun (previous, next) => previous.2.1 + 1 == next.1) = true := by
  decide +kernel

theorem catalogueCountsMatchEveryPublisherSeries :
    cohorts.all (fun (_, _, n, counts) => (counts.map Prod.snd).sum == n) = true ∧
    published.all (fun (series, n) => countSeries series == n) = true ∧
    (cohorts.map (fun (_, _, n, _) => n)).sum = {result['unique_registrations']} ∧
    (published.map Prod.snd).sum = {result['unique_registrations']} := by decide +kernel
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = evidence()
    args.output.mkdir(exist_ok=True, parents=True)
    proof = args.output / "Checked.lean"
    proof.write_text(proof_source(result), encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    result["proof_sha256"] = digest(proof)
    require(args.expect is None or result == json.loads(args.expect.read_bytes()), "The secondary register replay differs")
    manifest_write(args.output / "coverage.json", result)
    print(f"Reconciled {result['unique_registrations']:,} registrations across {len(result['cohorts'])} official cohorts.")


if __name__ == "__main__":
    main()
