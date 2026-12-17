"""Project independently reviewed annual rules onto primary address and territory ledgers."""

import argparse
import json
from collections import Counter, defaultdict
from contextlib import ExitStack
from dataclasses import asdict
from pathlib import Path
from shutil import copy2
from tempfile import TemporaryDirectory

from . import annual_assessment as baseline
from . import annual_extent, annual_scope_2012
from . import primary_lifecycle as life
from . import provision_assessment as audit
from .annual_proofs import stage_proofs
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import parent_title, proof_batches
from .primary_2023_orders import removal_witnesses
from .primary_cohort import appointment_sources
from .primary_cohort_publication import legal_material
from .primary_cohort_sources import SECONDARY, WORK, catalogue, feed_for
from .primary_commencement import AS_OF, effect_evidence, whole_act_appointments
from .provision_commencement import day_term
from .provision_versions import edition
from .recovered_appointments import provisions, require
from .sources import CACHE, OfficialSources, xml_url

YEARS = {2012: annual_scope_2012}
SOURCES = baseline.SOURCES
LEDGERS = baseline.LEDGERS
read = baseline.read
DEPENDENCIES = tuple(map(Path, (
    "audit/annual_extent.py", "UKLaw/Interpretation/HistoricalExtent.lean",
    "audit/annual_proofs.py", "audit/annual_provisions.py", "audit/annual_assessment.py", "audit/primary_cohort_publication.py",
    "audit/provision_versions.py", "audit/provision_commencement.py", "audit/appointed_commencement.py",
    "audit/instrument_date_audit.py", "audit/provision_changes.py", "audit/primary_2023_orders.py",
    "audit/clml.py", "audit/clml_bulk.py", "UKLaw/Interpretation/CommencementClock.lean",
    "UKLaw/Interpretation/ProvisionCommencement.lean", "UKLaw/Interpretation/ProvisionVersions.lean",
    "UKLaw/Interpretation/ProvisionLifecycle.lean", "UKLaw/Evidence.lean", "UKLaw/Core.lean",
)))


def original_timing(policy, work, check):
    path = policy.timing.ORIGINALS
    expected = policy.ROOT / "primary-timing" / "coverage.json"
    require(digest(path) == policy.timing.CAPTURE, "Original reviewed cohort differs")
    receipts = read(expected)
    if check:
        directory = work / "timing-replay"
        directory.mkdir()
        replay = policy.timing.verify(directory)
        require(json.loads(json.dumps(replay)) == receipts, "Prior timing review cannot be reproduced")
        for proof in replay["proofs"]:
            require(digest(expected.parent / proof["file"]) == proof["sha256"],
                    f"The published timing proof differs at {proof['file']}")
    return read(path), receipts


def inputs(policy, directory, work, sources, check):
    original, timing = original_timing(policy, work, check)
    staged = {}
    for name in SOURCES:
        path = directory / name
        if not check and not path.is_file() and name == "order-changes.json":
            staged[name] = {"as_of": str(AS_OF), "orders": {}}
            continue
        copy2(path, work / name)
        staged[name] = read(work / name)
    manifest, controls, welsh = (staged[name] for name in SOURCES)
    require(manifest["year"] == timing["year"] == policy.YEAR and controls["as_of"] == welsh["as_of"] ==
            manifest["audit_date"] == str(AS_OF), "Mixed capture years or review dates")
    require(manifest["catalogue_sha256"] == original["catalogue_sha256"]
            and manifest["acts"].keys() == original["acts"].keys() == timing["acts"].keys(),
            "Registration set changed")
    dates = read(policy.ROOT / "dated-sources.json")
    require(dates["original_capture_sha256"] == policy.timing.CAPTURE and dates["as_of"] == str(AS_OF)
            and dates["reader_sha256"] == digest(Path("audit/provision_versions.py")),
            "Dated inventory provenance changed")
    require(welsh["acts"].keys() == {a for a in manifest["acts"] if a.startswith("anaw/")}, "Incomplete Welsh roster")
    inventory = timing["effect_inventory"]
    for owner, row in manifest["acts"].items():
        require(all(row[key] == v for key, v in original["acts"][owner].items()), f"Registration changed for {owner}")
        documented = dates["by_act"][owner]
        require(row["dated"] == {k: v for k, v in documented.items() if k != "edition"},
                f"Edition receipt differs for {owner}")
        feed = row["effects"]
        require(feed["complete"] and feed == feed_for(sources, owner)
                and feed["unique_entries"] == inventory["by_act"][owner], f"Publication feed changed at {owner}")
    wanted = set(inventory["candidate_instruments"])
    additional = set(policy.extra_controls(sources))
    require(not (wanted & additional), "Unexpected overlap with annual controls")
    order_rows = controls["orders"]
    require(manifest["orders"].keys() <= wanted and order_rows.keys() <= wanted | additional, "Unexpected order capture")
    if check:
        require(wanted == manifest["orders"].keys() and wanted | additional == order_rows.keys(), "Collection still in progress")
    for item, src in manifest["orders"].items():
        require(src["url"] == xml_url(item, "made"), "Wrong appointed instrument version")
        if "sha256" in src:
            audit.pinned(sources, src)
        else:
            require(bool(src.get("error")), f"Missing retrieval status for {item}")
    for item, feed in order_rows.items():
        if feed["complete"]:
            require(feed == feed_for(sources, item), f"Changes search differs at {item}")
        else:
            require(bool(feed.get("error")), f"Missing search status for {item}")
    if check:
        require(all("sha256" in src for src in manifest["orders"].values())
                and all(feed["complete"] for feed in order_rows.values()), "Unfinished source capture")
    return manifest, order_rows, welsh["acts"], timing


def appointment_bindings(policy, sources, owner, original, index, entries, manifest, controls):
    items = {e["affecting_act"] for e in entries if SECONDARY.fullmatch(e["affecting_act"] or "")}
    orders = appointment_sources(owner, original, items, manifest["orders"], controls, sources, index, {})
    # Changes to an order must be separately reviewed before an appointment
    # supplies a historical whole-day finding, even if the feed gives a day.
    accepted = [o for o in orders if o.get("status") == "read" and
                o.get("authority_status") in {"noLaterOrderEffectRecorded", "datedAmendmentReconciled"}]
    entire = whole_act_appointments(sources, owner, parent_title(original), accepted)
    row = {"act": owner, "readings": [], "whole_act_appointments": entire}
    bindings = audit.authorities(row, accepted, index, sources)
    for authority, ref in policy.supplemental(owner, accepted, index, sources):
        if (authority, ref) not in bindings[authority.clause]:
            bindings[authority.clause].append((authority, ref))
    reviewed = defaultdict(list)
    for authority, ref in policy.reviewed_changes(owner, orders, index, sources):
        if (authority, ref) not in bindings[authority.clause]:
            bindings[authority.clause].append((authority, ref))
        reviewed[authority.clause.split("/article/")[0]].append(asdict(authority))
    for order in orders:
        if order["item"] in reviewed:
            order["reviewed_authorities_after_changes"] = reviewed[order["item"]]
    policy.adjust_bindings(owner, bindings, original, sources)
    return orders, entire, bindings


def extent_evidence(policy, work, check):
    directory = policy.ROOT / "historical-extent"
    previous = read(directory / "coverage.json")
    require(previous["year"] == policy.YEAR and previous["as_of"] == str(AS_OF)
            and previous["proof_sha256"] == digest(directory / "Checked.lean"), "Extent receipt mismatch")
    if check:
        replay = work / "extent-replay"
        replay.mkdir()
        result = annual_extent.verify(replay)
        require(json.loads(json.dumps(result)) == previous, "Earlier editions cannot be reproduced")
    return previous["acts"]


def apply_extent(owner, material, review):
    old, new = material
    if not review:
        require(not new or old.keys() <= new.keys(), f"Missing extent review at {owner}")
        return material
    missing = old.keys() - new.keys()
    require(len(missing) == review["absent_addresses"] and review["recovered"].keys() <= missing,
            f"Historical extent could replace dated evidence at {owner}")
    corrected = dict(old)
    for path, areas in review["recovered"].items():
        require(path.startswith(owner + "/") and areas and len(old[path]) == 1
                and old[path][0]["extent"] is None and set(areas) <= set(audit.TERRITORIES),
                f"Invalid historical extent at {path}")
        corrected[path] = [dict(old[path][0], extent=tuple(areas))]
    return corrected, new


def project_act(policy, owner, entry, timing, sources, defaults, manifest, controls, streams, cases, historic):
    original = audit.pinned(sources, entry["original"])
    dated = audit.pinned(sources, entry["dated"]) if "sha256" in entry["dated"] else None
    if dated:
        version = edition(dated.root)
        require(version and version["act"] == owner and version["scope"] == "whole"
                and version["edition_selector"] == str(AS_OF), f"Wrong edition at {dated.url}")
    index = provisions(original)
    reading = timing["acts"][owner]
    direct, members, words, current, extra = policy.reviewed_start_rules(owner, reading, original, dated, index, defaults, sources)
    boundaries, details = policy.endings(owner, reading, words, current, sources)
    feed = entry["effects"]
    starts = effect_evidence(sources, feed)
    orders, entire, appointments = appointment_bindings(policy, sources, owner, original, index, starts, manifest, controls)
    bindings = defaultdict(list)
    for rule in (*direct, *members):
        bindings[rule.authority.clause].append((rule.authority, entry["original"]))
    selected = list(direct)
    for clause, linked in appointments.items():
        bindings[clause].extend(linked)
        for authority, ref in linked:
            if authority.quality in ("whole", "remainder"):
                selected.append(life.SourceRule(authority, "appointmentWithOrderChangesChecked", ref["url"]))
    rules = tuple(dict.fromkeys(selected))
    by_root = life.path_index(rules)
    old = audit.publication(original, owner, dated=False)
    new = audit.publication(dated, owner, dated=True) if dated else {}
    material, extent_notes = legal_material(owner, original, dated, index, (old, new))
    material = apply_extent(owner, material, historic)
    if historic:
        extent_notes = {"corrections": extent_notes, "historical_addresses": len(historic["recovered"])}
    annotations = audit.future_annotations(dated, owner) if dated else {}
    addresses = old.keys() | new.keys() | {f"{owner}/{path}" for path in index.paths}
    row = {"act": owner, "publisher_commencements": starts}
    review = []

    def change(record):
        streams["changes"](record)
        if boundaries:
            review.append(record)

    evidence = audit.indexed_effects(sources, row, feed, index, addresses, bindings,
                                     streams["stages"], change, cases["stages"])
    prior_removals = policy.record_endings(owner, boundaries, review, details)
    statuses, ordinary = Counter(), Counter()

    def provision(record):
        streams["provisions"](record)
        # Keep published classifications and conclusions from legal authorities
        # on separate ledgers. A date solely in the feed cannot start a provision.
        data = dict(record, corroborated_dates=(), dates_from_clauses_with_differing_feed_dates=(),
                    remainder_appointments=())
        ending = None
        for root, boundary in boundaries.items():
            if audit.within(root, data["path"]):
                ending = boundary
                data["later_effects"] = [c for c in data["later_effects"] if c != prior_removals[root]]
        outcome = life.project(data, rules, by_root, material, {}, ending, cases["scope"], cases["lifecycle"])
        statuses[outcome["start"][0]] += 1
        ordinary[outcome["ordinary"][0]] += 1
        streams["lifecycle"](outcome)

    counts = audit.project(owner, old, new, bool(dated), annotations, evidence, provision, cases["editions"])
    require(counts["publisher_start_records"] + counts["later_effects"] == feed["unique_entries"],
            f"Lost or double-counted effects at {owner}")
    require(sum(statuses.values()) == 4 * counts["distinct_provisions"], f"Missing territory at {owner}")
    return {"act": owner, "title": entry["title"], "counts": dict(counts), "lifecycle_counts": dict(statuses),
            "ordinary_counts": dict(ordinary), "direct_authorities": [asdict(r) for r in rules],
            "member_links": [asdict(r) for r in members], "orders": orders, "whole_act_appointments": entire,
            "review": extra, "endings": details, "ending_effects": prior_removals, "extent_review": extent_notes}


def derive(policy, work, source_dir, check):
    sources = OfficialSources(CACHE / "official", offline=True)
    manifest, controls, welsh, timing = inputs(policy, source_dir, work, sources, check)
    historic = extent_evidence(policy, work, check)
    defaults = life.legal_defaults(sources)
    cases = {kind: Counter() for kind in ("stages", "editions", "scope", "lifecycle")}
    results = []
    with ExitStack() as stack:
        streams = {name: stack.enter_context(audit.json_lines(work / f"{name}.jsonl.gz")) for name in LEDGERS}
        for entry in catalogue(policy.YEAR):
            owner = entry["act"]
            row = project_act(policy, owner, manifest["acts"][owner], timing, sources, defaults, manifest,
                              controls, streams, cases, historic.get(owner))
            if owner in welsh:
                row["welsh"] = baseline.check_welsh(sources, timing["acts"][owner], welsh[owner])
            results.append(row)
    summary = {}
    for name in ("counts", "lifecycle_counts", "ordinary_counts"):
        counts = Counter()
        for row in results:
            counts.update(row[name])
        summary[name] = dict(counts)
    require(sum(cases["lifecycle"].values()) == sum(cases["editions"].values()) ==
            4 * summary["counts"]["distinct_provisions"], "Coverage and proof case counts differ")
    summary.update(year=policy.YEAR, as_of=str(AS_OF), catalogue_registrations=len(results), acts=results,
                   official_source_hashes=sources.used, in_force_denominator=None,
                   additional_amending_instruments=sorted(policy.EXTRA_CONTROLS),
                   instruments_received=sum("sha256" in r for r in manifest["orders"].values()),
                   instrument_searches_complete=sum(r["complete"] for r in controls.values()),
                   instrument_effect_entries=sum(r["unique_entries"] for r in controls.values() if r["complete"]))
    return summary, cases


def prove(policy, work, summary, cases):
    proofs = work / "proofs"
    proofs.mkdir()
    stage_cases, stage_labels = audit.compact_stage_cases(cases["stages"])
    json_file(work / "stage-address-segments.json", stage_labels)
    labels = life.address_segments(cases["scope"])
    json_file(work / "address-segments.json", labels)
    receipts = stage_proofs(stage_cases, proofs)
    receipts += audit.prove(cases["editions"], "Editions", "List PlainDate × EditionReading × Bool × ProvisionReading × Nat",
                            f"fun (d, v, c, r, _) => compareWithEdition {day_term(str(AS_OF))} d v c == r",
                            "fun (_, _, _, _, n) => n", audit.edition_term, proofs)
    receipts += life.prove_scopes(cases["scope"], proofs, labels)
    receipts += life.prove_readings(cases["lifecycle"], proofs)
    receipts += life.check_witnesses(removal_witnesses(summary["acts"], proofs))
    receipts += life.check_witnesses(policy.additional_proofs(summary["acts"], proofs))
    order_dir = proofs / "appointments"
    order_dir.mkdir()
    orders = [order for row in summary["acts"] for order in row["orders"]]
    batches = baseline.kernel_batches(orders)
    appointments = proof_batches({"orders": batches}, order_dir, write=True)
    receipts += [{**proof, "file": f"appointments/{proof['file']}"} for proof in appointments]
    require(sum(p["readings"] for p in appointments) == sum(len(o["appointments"]) for o in batches),
            "Some parsed appointments were omitted from the proof")
    summary["appointment_readings"] = sum(len(o.get("appointments", ())) for o in orders)
    summary["appointment_subjects"] = sum(len(s["included"]) for o in orders for s in o.get("appointments", ()))
    require({p["file"] for p in receipts} == {str(p.relative_to(proofs)) for p in proofs.rglob("*.lean")}
            and all(digest(proofs / p["file"]) == p["sha256"] for p in receipts), "Proof file mismatch")
    summary["proofs"] = receipts
    summary["case_counts"] = {name: {"rows": sum(c.values()), "distinct": len(c)} for name, c in cases.items()}
    names = [f"{ledger}.jsonl.gz" for ledger in LEDGERS] + ["address-segments.json", "stage-address-segments.json"]
    summary["ledger_hashes"] = {name: digest(work / name) for name in names}
    summary["capture_hashes"] = {name: digest(work / name) for name in SOURCES}
    summary["prior_hashes"] = {name: digest(policy.ROOT / name) for name in
                               ("primary-sources.json", "dated-sources.json", "primary-timing/coverage.json",
                                "historical-extent/coverage.json")}
    paths = DEPENDENCIES + policy.timing.DEPENDENCIES + policy.DEPENDENCIES
    summary["model_and_parser_hashes"] = {str(path): digest(path) for path in paths}
    for family, prefix in (("lifecycle", "Timeline"), ("editions", "Editions"), ("stages", "Stages"), ("scope", "Scope")):
        require(sum(p["rows"] for p in summary["proofs"] if p["file"].startswith(prefix))
                == summary["case_counts"][family]["rows"], f"Missing proof rows in {family}")


def validate_bundle(expected):
    receipt = read(expected)
    root = expected.parent
    for name, sha in (receipt["capture_hashes"] | receipt["ledger_hashes"]).items():
        require(digest(root / name) == sha, f"Published file differs at {name}")
    files = {f["file"]: f["sha256"] for f in receipt["proofs"]}
    found = {str(f.relative_to(root / "proofs")) for f in (root / "proofs").rglob("*.lean")}
    require(len(files) == len(receipt["proofs"]) and files.keys() == found
            and all(digest(root / "proofs" / name) == sha for name, sha in files.items()),
            "Published proof set differs")


def run(policy, source_dir, output, expect=None):
    if expect is not None:
        validate_bundle(expect)
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(prefix="annual-", dir=output.parent) as temp:
        work = Path(temp)
        result, cases = derive(policy, work, source_dir, True)
        prove(policy, work, result, cases)
        json_file(work / "coverage.json", result)
        require(expect is None or expect.read_bytes() == (work / "coverage.json").read_bytes(),
                "The regenerated annual receipt differs")
        names = [*SOURCES, *result["ledger_hashes"], *(f"proofs/{p['file']}" for p in result["proofs"]), "coverage.json"]
        require(all(str(p.relative_to(output)) in names for p in (output / "proofs").rglob("*.lean")),
                "Use a clean destination for a changed proof set")
        for name in names:
            target = output / name
            target.parent.mkdir(exist_ok=True, parents=True)
            (work / name).replace(target)
        return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--year", type=int, choices=YEARS, required=True)
    parser.add_argument("--source-dir", type=Path)
    parser.add_argument("--output", type=Path)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    policy = YEARS[args.year]
    result = run(policy, args.source_dir or WORK / str(args.year),
                 args.output or policy.ROOT / "provision-assessment", args.expect)
    print(json.dumps({k: result[k] for k in ("catalogue_registrations", "counts", "lifecycle_counts",
                                             "ordinary_counts", "case_counts")}, indent=2))


if __name__ == "__main__":
    main()
