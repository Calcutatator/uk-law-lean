"""Reconcile 2011 provision evidence across Acts, Church Measures and bilingual Welsh Measures."""

import argparse
import json
import subprocess
from collections import Counter
from contextlib import ExitStack
from pathlib import Path
from shutil import copyfile
from tempfile import TemporaryDirectory
from types import SimpleNamespace

from . import annual_provisions as annual
from . import annual_scope_2011 as scope
from . import annual_timing_2011 as timing
from . import authority_evidence as support
from . import editions_2011 as editions
from . import effects_2011 as effects
from . import historical_extent_2011 as history
from . import olympic_amendment_2011 as olympic
from . import provision_assessment as audit
from .bulk import json_file
from .bulk_inputs import digest
from .primary_cohort_sources import appointment_items, feed_for
from .primary_commencement import AS_OF
from .recovered_appointments import require
from .sources import CACHE, OfficialSources, xml_url

ROOT = timing.ROOT
OUTPUT = ROOT / "provision-assessment"
DATE = str(AS_OF)
WELSH = ROOT / "welsh-orders/sources.json"
EFFECTS = effects.OUTPUT / "coverage.json"
PRIOR = (editions.TIMING, history.DATES, editions.BILINGUAL, WELSH, EFFECTS,
         timing.WELSH / "sources.json", timing.WELSH / "coverage.json", olympic.OUTPUT / "coverage.json",
         history.OUTPUT / "coverage.json", timing.ORIGINALS)
PINS = {
    editions.TIMING: "5dd6d166c3a35f1e64728c95706ec97553b74805b543b48a9ef8988491c43162",
    history.DATES: "b1c4130eb9a970565ee99651e174d265526dd0afb266fc1bfe2475868c56814a",
    EFFECTS: "35c67cb5edadad77838db5b17960d409c69df5b2177a023eb42d9314a35f4ce3",
    WELSH: "f942ac05742cfd10d648faeba9d47c26258b1f835f6979a62670eb1dd6398386",
    editions.BILINGUAL: "0690b4c3576c108c9afefe093081fc5200d8567742f7b17ca3a4cbbac87ca559",
}
read = timing.read


def replay_prior(work):
    timing.run(work / "primary-timing", editions.TIMING)
    editions.run(history.DATES, work / "editions", editions.OUTPUT)
    effects.run(work / "effects", effects.OUTPUT)
    editions.bilingual.run(work / "bilingual", editions.bilingual.OUTPUT)
    olympic.run(work / "olympic", olympic.OUTPUT)
    history.run(history.OUTPUT / "sources.json", work / "extent", history.OUTPUT)


def collect(directory, sources, check=True):
    """Assemble capture files deterministically, including the seven separately acquired Measures."""
    require(all(digest(p) == sha for p, sha in PINS.items()), "Prior 2011 evidence changed")
    regular, extra, measures, _ = timing.inventory(sources)
    raw = read(directory / "sources.json")
    path = directory / "order-changes.json"
    controls = read(path) if check or path.is_file() else {"as_of": DATE, "orders": {}}
    combined = raw["acts"].keys() == regular.keys() | extra.keys()
    require(raw["year"] == 2011 and raw["audit_date"] == controls["as_of"] == DATE
            and raw["catalogue_sha256"] == digest(timing.CATALOGUE)
            and (combined or raw["acts"].keys() == regular.keys()), "Invalid primary roster or snapshot")
    dates = read(history.DATES)
    review = read(editions.TIMING)
    inv = read(EFFECTS)["inventory"]
    require(review["acts"].keys() == inv["by_act"].keys() == dates["by_act"].keys() == regular.keys() | extra.keys(),
            "Evidence sets concern different Acts")
    rows, translations = {}, {}
    for owner in review["acts"]:
        if owner in regular:
            original = regular[owner]
        else:
            reg = extra[owner]
            original = {"title": reg["title"], "source": reg["source_url"], "catalogue_page_sha256": reg["source_sha256"],
                        "original": measures[owner]["original"]}
            translations[owner] = {k: measures[owner][k + "_cy"] for k in ("original", "dated")}
            for record in translations[owner].values():
                audit.pinned(sources, record)
        dated = {k: v for k, v in dates["by_act"][owner].items() if k != "edition"}
        feed = feed_for(sources, owner)
        require(dated["url"] == xml_url(owner, DATE) and dated.get("sha256") and feed["complete"]
                and feed["unique_entries"] == inv["by_act"][owner], f"Edition or feed differs for {owner}")
        rows[owner] = {**original, "effects": feed, "dated": dated}
        if owner in regular or combined:
            require(rows[owner] == raw["acts"][owner], f"Different registration at {owner}")
        if owner in measures:
            require(measures[owner]["dated"] == dated and measures[owner]["effects"] == feed, "Welsh capture differs")
    welsh = {"as_of": DATE, "acts": translations}
    if combined:
        require(welsh == read(directory / "welsh-editions.json"), "Paired Welsh receipts differ")
    wanted = set(inv["candidate_instruments"])
    wsi = read(WELSH)
    require(appointment_items(sources, {"acts": rows}) == wanted and len(wanted) == 168 and wsi.keys() < wanted,
            "Unsupported or omitted secondary sources")
    allowed = wanted if combined else wanted - wsi.keys()
    raw_orders, searches = raw["orders"], controls["orders"]
    require(raw_orders.keys() <= allowed and searches.keys() <= allowed, "Unexpected order or search")
    if check:
        require(raw_orders.keys() == searches.keys() == allowed, "Order and change collection still in progress")
    if combined:
        require(all(raw_orders[k] == v["original"] and searches[k] == v["changes"] for k, v in wsi.items()),
                "Welsh order receipts differ")
    raw_orders.update({k: r["original"] for k, r in wsi.items()})
    searches.update({k: r["changes"] for k, r in wsi.items()})
    for item in sorted(wanted):
        if not check and item not in raw_orders:
            continue
        ref = raw_orders[item]
        require(ref["url"] == xml_url(item, "made"), "Wrong order edition")
        if "sha256" in ref:
            audit.pinned(sources, ref)
        else:
            require(not check and ref.get("error"), f"Unverified made order {item}")
        if not check and not searches.get(item, {}).get("complete"):
            # Only complete cached results enter exploratory runs, which cannot publish a receipt.
            recovered = feed_for(sources, item)
            if recovered["complete"]:
                searches[item] = recovered
            continue
        require(searches[item]["complete"] and searches[item] == feed_for(sources, item),
                f"Incomplete or changed order control for {item}")
    manifest = {**raw, "acts": rows, "orders": dict(sorted(raw_orders.items()))}
    return manifest, {"as_of": DATE, "orders": dict(sorted(searches.items()))}, welsh


def crosscheck(summary, cases):
    totals = read(history.DATES)["totals"]
    inventory = read(EFFECTS)["inventory"]
    counts = summary["counts"]
    require(counts["distinct_provisions"] == totals["distinct"] and counts["original_provisions"] == totals["original"]
            and counts["dated_provisions"] == totals["dated"] and counts["dated_edition_available"] == 80,
            "Original or dated address totals changed")
    require(counts["publisher_start_records"] == inventory["types"]["coming into force"]
            and counts["publisher_start_records"] + counts["later_effects"] == inventory["total"],
            "Effect partition differs")
    require(sum(cases["lifecycle"].values()) == sum(cases["editions"].values())
            == sum(summary["lifecycle_counts"].values()) == sum(summary["ordinary_counts"].values())
            == 4 * totals["distinct"], "Territorial counts differ")


def derive(work, source_dir, check=True):
    sources = OfficialSources(CACHE / "official", offline=True)
    manifest, changes, welsh = collect(source_dir, sources, check)
    if check:
        replay_prior(work)
    for name, capture in zip(annual.SOURCES, (manifest, changes, welsh), strict=True):
        json_file(work / name, capture)
    controls = changes["orders"]
    review, inventory = read(editions.TIMING), read(history.DATES)
    if check or (history.OUTPUT / "coverage.json").exists():
        extent = read(history.OUTPUT / "coverage.json")["acts"]
    else:
        extent = {k: {"absent_addresses": row["only_original"], "recovered": {}}
                  for k, row in inventory["address_counts"].items() if row["only_original"]}
    defaults = timing.default_evidence(sources)
    cases = {kind: Counter() for kind in ("stages", "editions", "scope", "lifecycle")}
    results = []
    with ExitStack() as stack:
        streams = {name: stack.enter_context(audit.json_lines(work / f"{name}.jsonl.gz")) for name in annual.LEDGERS}
        for owner, entry in manifest["acts"].items():
            record = annual.project_act(scope.ActPolicy(), owner, entry, review, sources, defaults, manifest,
                                         controls, streams, cases, extent.get(owner))
            require(record["counts"]["distinct_provisions"] == inventory["address_counts"][owner]["distinct"],
                    f"Address count differs for {owner}")
            if owner in welsh["acts"]:
                record["welsh"] = welsh["acts"][owner]
            results.append(record)
    if check:
        orders = [order for row in results for order in row["orders"]]
        require(len(orders) == len(controls) and {o["item"] for o in orders} == controls.keys()
                and all(o["status"] == "read" and o["order_change_feed"] == controls[o["item"]] for o in orders),
                "Missing, duplicate or unverified order readings")
        for order in orders:
            require(order["authority_status"] == "noLaterOrderEffectRecorded"
                    or order.get("reviewed_authorities_after_changes"), f"Unreviewed change at {order['item']}")
    summary = {}
    for name in ("counts", "lifecycle_counts", "ordinary_counts"):
        counts = Counter()
        for row in results:
            counts.update(row[name])
        summary[name] = dict(counts)
    summary.update(year=2011, as_of=DATE, catalogue_registrations=len(results), acts=results,
                   official_source_hashes=dict(sorted(sources.used.items())), in_force_denominator=None,
                   language_for_totals="en", welsh_pairs=len(welsh["acts"]),
                   instruments_received=sum("sha256" in r for r in manifest["orders"].values()),
                   instrument_searches_complete=sum(r["complete"] for r in controls.values()),
                   instrument_effect_entries=sum(r["unique_entries"] for r in controls.values() if r["complete"]),
                   church_instruments_outside_secondary_review=read(EFFECTS)["church_orders"])
    crosscheck(summary, cases)
    return summary, cases


def prove(work, summary, cases):
    # The shared prover expects a flat dated inventory. Stage an identical copy
    # and publish the hash under the actual 2011 evidence path.
    directory = work / "prior"
    for src in PRIOR:
        name = "dated-sources.json" if src == history.DATES else src.relative_to(ROOT)
        target = directory / name
        target.parent.mkdir(exist_ok=True, parents=True)
        copyfile(src, target)
    deps = {*effects.DEPENDENCIES, *history.FILES, *scope.DEPENDENCIES, *editions.FILES,
            Path("audit/assessment_2011.py"), Path("audit/primary_cohort_sources.py"),
            Path("audit/authority_evidence.py"), support.MODEL}
    adapter = SimpleNamespace(ROOT=directory, timing=SimpleNamespace(DEPENDENCIES=tuple(sorted(timing.DEPENDENCIES))),
                              DEPENDENCIES=tuple(sorted(deps)), additional_proofs=scope.additional_proofs)
    subprocess.run(["lake", "build", "UKLaw.Legislation.JusticeCommencement2011",
                    "UKLaw.Legislation.PoliceRepetition2011"], check=True)
    annual.prove(adapter, work, summary, cases)
    checks = support.derive(work, summary["acts"], cases["scope"])
    witnesses = support.prove(checks, work / "proofs")
    require(sum(r["rows"] for r in witnesses) == summary["case_counts"]["lifecycle"]["rows"],
            "Incomplete join of authority and date evidence")
    summary["proofs"].extend(witnesses)
    summary["case_counts"]["authority_evidence"] = {"rows": sum(checks.values()), "distinct": len(checks)}
    prior = {str(p.relative_to(ROOT)): digest(p) for p in PRIOR}
    for path, sha in summary["prior_hashes"].items():
        require(sha == prior["editions/dated-sources.json" if path == "dated-sources.json" else path],
                "Staged input changed while checking proofs")
    summary["prior_hashes"] = prior


def run(source_dir, output, expect=None):
    if expect:
        annual.validate_bundle(expect)
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(prefix="annual-2011-", dir=output.parent) as temp:
        work = Path(temp)
        result, cases = derive(work, source_dir)
        prove(work, result, cases)
        json_file(work / "coverage.json", result)
        require(not expect or expect.read_bytes() == (work / "coverage.json").read_bytes(),
                "The regenerated 2011 assessment differs")
        annual.validate_bundle(work / "coverage.json")
        names = [*annual.SOURCES, *result["ledger_hashes"], *(f"proofs/{p['file']}" for p in result["proofs"]),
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
    parser.add_argument("--source-dir", type=Path, default=editions.INPUT)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = run(args.source_dir, args.output, args.expect)
    print(json.dumps({k: result[k] for k in ("catalogue_registrations", "counts", "lifecycle_counts",
                                             "ordinary_counts", "case_counts")}, indent=2))
