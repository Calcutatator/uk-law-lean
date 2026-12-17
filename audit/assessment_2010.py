"""Reconcile initial authority and territory evidence for the 2010 primary cohort."""

import argparse
import json
from collections import Counter
from contextlib import ExitStack
from pathlib import Path
from shutil import copyfile
from tempfile import TemporaryDirectory
from types import SimpleNamespace

from . import annual_provisions as annual
from . import annual_scope_2010 as scope
from . import annual_timing_2010 as timing
from . import appointment_capture_2010 as intake
from . import authority_evidence as support
from . import editions_2010 as editions
from . import effects_2010 as effects
from . import historical_extent_2010 as history
from . import ni_budget_2010 as budget
from . import original_scope_2010 as direct
from . import provision_assessment as audit
from .bulk import json_file
from .bulk_inputs import digest
from .originals_2010 import AS_OF, ROOT, read
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

OUTPUT = ROOT / "provision-assessment"
HISTORY = ROOT / "historical-extent/coverage.json"
PRIOR = (intake.INTAKE, intake.DATES, intake.EFFECTS, intake.WELSH, HISTORY, effects.TIMING, scope.DIRECT,
         scope.BUDGET, ROOT / "ni-orders/coverage.json", ROOT / "welsh-orders/coverage.json",
         scope.scottish.REVIEW, scope.scottish.OUTPUT / "coverage.json", scope.equality.REVIEW,
         scope.flood.OUTPUT / "sources.json", scope.flood.OUTPUT / "coverage.json",
         scope.westminster.OUTPUT / "coverage.json")


def verify_prior(work):
    budget.run(work / "budget", scope.BUDGET)
    timing.run(work / "timing", effects.TIMING)
    editions.run(intake.DATES, work / "editions", editions.OUTPUT)
    effects.run(work / "effects", effects.OUTPUT)
    direct.run(work / "direct", direct.OUTPUT)
    history.run(history.OUTPUT / "sources.json", work / "history", history.OUTPUT)
    scope.welsh.run(output=work / "welsh", expected=scope.welsh.OUTPUT)
    scope.northern.run(output=work / "northern", expect=scope.northern.REVIEW)
    scope.scottish.run(output=work / "scottish", expect=True)
    scope.equality.run(output=work / "equality", expect=scope.equality.REVIEW)
    scope.flood.run(output=work / "flood", expected=scope.flood.OUTPUT)
    scope.westminster.run(output=work / "westminster", expected=scope.westminster.OUTPUT)


def validate_appointments(owner, record, seen):
    """Two orders have a review but no transferable original commencement rule."""
    entries = record["orders"]
    present = {o["item"] for o in entries}
    separate = {}
    if owner == scope.equality.ACT:
        item = "uksi/2021/1322"
        evidence = read(scope.equality.REVIEW)
        refs = [r for r in evidence["schedule_26"]["records"] if r["item"] == item]
        require(refs and not evidence["orders"][item]["appointments"]
                and all(not r["exported"] for r in refs), "Check the Schedule 26 identity map")
        separate[item] = "Territorial and purpose limits on a renumbered Schedule 26 amendment"
    if owner == "ukpga/2010/13":
        item = "uksi/2012/736"
        rows = read(scope.westminster.OUTPUT / "coverage.json")["orders"][item]["readings"]
        require(len(rows) == 20 and all(r["quality"] == "qualified" and not r["day"] for r in rows),
                "Check the Schedule 6 amendment rules")
        separate[item] = "Changes to other legislation, including event and tax period conditions"
    require(not seen.intersection(separate) and present == seen | separate.keys() and len(present) == len(entries),
            f"Missing or duplicate appointment review for {owner} {present ^ (seen | separate.keys())}")
    record["review"]["orders_without_export"] = separate


def crosscheck(summary, cases):
    totals = read(intake.DATES)["totals"]
    inventory = read(intake.EFFECTS)["inventory"]
    counts = summary["counts"]
    require(counts["distinct_provisions"] == totals["distinct"] and counts["original_provisions"] == totals["original"]
            and counts["dated_provisions"] == totals["dated"] and counts["dated_edition_available"] == 86,
            "Original or dated address totals changed")
    require(counts["publisher_start_records"] == inventory["types"]["coming into force"]
            and counts["publisher_start_records"] + counts["later_effects"] == inventory["total"],
            "Effect partition differs")
    require(sum(cases["lifecycle"].values()) == sum(cases["editions"].values())
            == sum(summary["lifecycle_counts"].values()) == sum(summary["ordinary_counts"].values())
            == 4 * totals["distinct"], "Territorial counts differ")


def derive(work, source_dir, check=True):
    sources = OfficialSources(CACHE / "official", offline=True)
    manifest, changes, welsh = intake.collect(source_dir, sources, check)
    for name, capture in zip(annual.SOURCES, (manifest, changes, welsh), strict=True):
        json_file(work / name, capture)
    controls = changes["orders"]
    review, inventory = read(effects.TIMING), read(intake.DATES)
    extent = read(HISTORY)["acts"]
    defaults = timing.default_evidence(sources)
    ledger = read(scope.DIRECT)["acts"]
    require(ledger.keys() == manifest["acts"].keys() == review["acts"].keys(), "Different address review")
    readers = scope.readers(ledger)
    cases = {kind: Counter() for kind in ("stages", "editions", "scope", "lifecycle")}
    results = []
    with ExitStack() as stack:
        streams = {name: stack.enter_context(audit.json_lines(work / f"{name}.jsonl.gz")) for name in annual.LEDGERS}
        for owner, entry in manifest["acts"].items():
            policy = scope.ActPolicy(ledger, readers)
            record = annual.project_act(policy, owner, entry, review, sources, defaults, manifest,
                                         controls, streams, cases, extent.get(owner))
            require(record["counts"]["distinct_provisions"] == inventory["address_counts"][owner]["distinct"],
                    f"Address count differs for {owner}")
            if owner in welsh["acts"]:
                record["welsh"] = welsh["acts"][owner]
            record["review"]["order_scopes"] = dict(Counter(
                a.quality for a, _ in policy.replacement))
            seen = {"/".join(a.clause.split("/")[:3]) for a, _ in policy.replacement}
            if check:
                validate_appointments(owner, record, seen)
            results.append(record)
            if not check:
                print(owner, record["lifecycle_counts"], flush=True)
    orders = [order for row in results for order in row["orders"]]
    if check:
        require({o["item"] for o in orders} == controls.keys() and
                all(o["status"] == "read" and o["order_change_feed"] == controls[o["item"]] for o in orders),
                "Missing or unverified order readings")
    summary = {}
    for name in ("counts", "lifecycle_counts", "ordinary_counts"):
        counts = Counter()
        for row in results:
            counts.update(row[name])
        summary[name] = dict(counts)
    summary.update(year=2010, as_of=str(AS_OF), catalogue_registrations=len(results), acts=results,
                   official_source_hashes=dict(sorted(sources.used.items())), in_force_denominator=None,
                   language_for_totals="en", welsh_pairs=len(welsh["acts"]),
                   instruments_received=len(manifest["orders"]), instrument_searches_complete=len(controls),
                   instrument_effect_entries=sum(r["unique_entries"] for r in controls.values()),
                   unreviewed_order_changes=sorted({o["item"] for o in orders
                                                   if o.get("authority_status") == "laterOrderEffectsNeedReview"
                                                   and not o.get("reviewed_authorities_after_changes")}))
    if check:
        require(not summary["unreviewed_order_changes"], "Reconcile changed instruments")
    crosscheck(summary, cases)
    return summary, cases


def dependencies():
    paths = {Path(p) for p in (
        "audit/assessment_2010.py", "audit/annual_scope_2010.py", "audit/appointment_capture_2010.py",
        "audit/primary_cohort_sources.py", "audit/authority_evidence.py", "audit/primary_lifecycle.py",
        "audit/primary_cohort.py", "audit/primary_commencement.py", "audit/commencement_catalogue.py",
        "audit/provision_assessment.py", "audit/sources.py", "audit/primary_2023_orders.py",
        "audit/recovered_appointments.py", "audit/bulk_inputs.py")}
    for receipt in PRIOR:
        data = read(receipt)
        for group in ("dependencies", "hashes", "model_and_parser_hashes", "input_hashes"):
            for name, sha in data.get(group, {}).items():
                if name.startswith(("audit/", "UKLaw/")):
                    path = Path(name)
                    require(".." not in path.parts and digest(path) == sha, f"Changed input {name} in {receipt}")
                    paths.add(path)
    return tuple(sorted(paths | {support.MODEL}))


def prove(work, summary, cases):
    # The annual prover expects four standard file names. Keep the actual
    # published locations in the receipt, and compare the copies before return.
    directory = work / "prior"
    staged = {"primary-sources.json": intake.INTAKE, "dated-sources.json": intake.DATES,
              "primary-timing/coverage.json": effects.TIMING, "historical-extent/coverage.json": HISTORY}
    for name, source in staged.items():
        target = directory / name
        target.parent.mkdir(exist_ok=True, parents=True)
        copyfile(source, target)
    adapter = SimpleNamespace(ROOT=directory, timing=SimpleNamespace(DEPENDENCIES=()),
                              DEPENDENCIES=dependencies(), additional_proofs=lambda *_: [])
    annual.prove(adapter, work, summary, cases)
    checks = support.derive(work, summary["acts"], cases["scope"])
    witnesses = support.prove(checks, work / "proofs")
    require(sum(r["rows"] for r in witnesses) == summary["case_counts"]["lifecycle"]["rows"],
            "Incomplete join of authority and date evidence")
    summary["proofs"].extend(witnesses)
    summary["case_counts"]["authority_evidence"] = {"rows": sum(checks.values()), "distinct": len(checks)}
    prior = {str(p.relative_to(ROOT)): digest(p) for p in PRIOR}

    require(summary["prior_hashes"] == {k: prior[str(v.relative_to(ROOT))] for k, v in staged.items()},
            "Inputs changed during verification")
    summary["prior_hashes"] = prior


def run(source_dir, output, expect=None):
    if expect:
        annual.validate_bundle(expect)
        require(digest(expect.parent / "captures.json") == read(expect)["order_capture_sha256"],
                "Order capture differs from the published receipt")
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(prefix="annual-2010-", dir=output.parent) as temp:
        work = Path(temp)
        inputs = {path: digest(path) for path in (*PRIOR, *annual.DEPENDENCIES, *dependencies())}
        verify_prior(work)
        if source_dir is None:
            intake.capture(work)
        else:
            copyfile(source_dir / "captures.json", work / "captures.json")
        result, cases = derive(work, work)
        result["order_capture_sha256"] = digest(work / "captures.json")
        prove(work, result, cases)
        require(all(digest(p) == sha for p, sha in inputs.items()), "Annual inputs changed during replay")
        json_file(work / "coverage.json", result)
        require(not expect or expect.read_bytes() == (work / "coverage.json").read_bytes(),
                "The regenerated 2010 assessment differs")
        annual.validate_bundle(work / "coverage.json")
        names = ["captures.json", *annual.SOURCES, *result["ledger_hashes"], *(f"proofs/{p['file']}" for p in result["proofs"]),
                 "coverage.json"]
        require(all(str(p.relative_to(output)) in names for p in (output / "proofs").rglob("*.lean")),
                "Use a clean destination for a changed proof set")
        for name in names:
            target = output / name
            target.parent.mkdir(exist_ok=True, parents=True)
            (work / name).replace(target)
        return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source-dir", type=Path, help="Reuse a complete captures.json, otherwise assemble offline")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = run(args.source_dir, args.output, args.expect)
    print(json.dumps({k: result[k] for k in ("catalogue_registrations", "counts", "lifecycle_counts",
                                             "ordinary_counts", "case_counts")}, indent=2))
