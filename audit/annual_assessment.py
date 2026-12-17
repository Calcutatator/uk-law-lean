"""Reconcile a reviewed primary timing file with editions, instruments and published effects."""

import argparse
import json
from collections import Counter, defaultdict
from contextlib import ExitStack
from dataclasses import asdict, replace
from itertools import batched
from pathlib import Path
from shutil import copy2
from tempfile import TemporaryDirectory

from . import annual_orders_2013 as instruments
from . import annual_scope_2013 as policy
from . import crime_appointments_2013 as crime
from . import primary_lifecycle as life
from . import primary_timing_capture
from . import provision_assessment as audit
from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import parent_title, proof_batches
from .primary_2023_orders import removal_witnesses
from .primary_cohort import appointment_sources
from .primary_cohort_publication import legal_material
from .primary_cohort_sources import SECONDARY, WORK, catalogue, feed_for
from .primary_commencement import (
    AS_OF,
    effect_evidence,
    welsh_counterpart,
    whole_act_appointments,
)
from .provision_commencement import day_term
from .provision_versions import edition
from .recovered_appointments import provisions, require
from .sources import CACHE, OfficialSources, xml_url

DIRECTORY = WORK / "2013"
TARGET = policy.ROOT / "provision-assessment"
SOURCES = ("sources.json", "order-changes.json", "welsh-editions.json")
DEPENDENCIES = tuple(map(Path, (
    "audit/crime_appointments_2013.py", "UKLaw/Legislation/CrimeAppointments2013.lean",
    "UKLaw/Interpretation/EventCommencement.lean", "audit/annual_orders_2013.py", "audit/annual_orders_2013.json", "audit/ni_orders_2013.py", "audit/social_housing_2013.py",
    "UKLaw/Legislation/CriminalJusticeWindows2013.lean",
    "audit/annual_assessment.py", "audit/annual_scope_2013.py", "audit/primary_cohort.py",
    "audit/primary_lifecycle.py", "audit/primary_cohort_publication.py", "audit/primary_cohort_sources.py",
    "audit/provision_assessment.py", "audit/provision_versions.py", "audit/provision_commencement.py",
    "audit/primary_commencement.py", "audit/commencement_catalogue.py", "audit/appointed_commencement.py",
    "audit/recovered_appointments.py", "audit/instrument_date_audit.py", "audit/collect_effects.py",
    "audit/primary_timing_capture.py", "audit/provision_changes.py", "audit/primary_2023_orders.py", "audit/clml.py", "audit/clml_bulk.py", "audit/sources.py",
    "UKLaw/Interpretation/CommencementClock.lean", "UKLaw/Interpretation/ProvisionCommencement.lean",
    "UKLaw/Interpretation/ProvisionVersions.lean", "UKLaw/Interpretation/PrimaryCommencement.lean",
    "UKLaw/Interpretation/ProvisionLifecycle.lean", "UKLaw/Interpretation/AppointedCommencement.lean",
    "UKLaw/Interpretation/ProvisionAssessment.lean", "UKLaw/Evidence.lean", "UKLaw/Core.lean",
)))
LEDGERS = ("stages", "changes", "provisions", "lifecycle")


def read(path):
    return json.loads(path.read_bytes())


def original_timing(work, check):
    path = policy.ROOT / "primary-sources.json"
    expected = policy.ROOT / "primary-timing" / "coverage.json"
    require(digest(path) == policy.ORIGINALS, "Original reviewed cohort differs")
    receipts = read(expected)
    if check:
        directory = work / "timing-replay"
        directory.mkdir()
        replay = primary_timing_capture.verify(path, directory)
        require(json.loads(json.dumps(replay)) == receipts, "Prior timing review cannot be reproduced")
        for proof in replay["proofs"]:
            require(digest(expected.parent / proof["file"]) == proof["sha256"],
                    f"The published timing proof differs at {proof['file']}")
    return read(path), receipts


def inputs(directory, work, sources, check):
    original, timing = original_timing(work, check)
    staged = {}
    for name in SOURCES:
        path = directory / name
        if not check and not path.is_file() and name == "order-changes.json":
            staged[name] = {"as_of": str(AS_OF), "orders": {}}
            continue
        copy2(path, work / name)
        staged[name] = read(work / name)
    manifest, controls, welsh = (staged[name] for name in SOURCES)
    require(manifest["year"] == timing["year"] == 2013 and controls["as_of"] == welsh["as_of"] ==
            manifest["audit_date"] == str(AS_OF), "Mixed capture years or review dates")
    require(manifest["catalogue_sha256"] == original["catalogue_sha256"]
            and manifest["acts"].keys() == original["acts"].keys() == timing["acts"].keys(),
            "Registration set changed")
    dates = read(policy.ROOT / "dated-sources.json")
    require(dates["original_capture_sha256"] == policy.ORIGINALS and dates["as_of"] == str(AS_OF)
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
    order_rows = controls["orders"]
    require(manifest["orders"].keys() <= wanted and order_rows.keys() <= wanted, "Unexpected order capture")
    if check:
        require(wanted == manifest["orders"].keys() == order_rows.keys(), "Collection still in progress")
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
    return manifest, order_rows, welsh["acts"], timing


def check_welsh(sources, row, pair):
    item = row["act"]
    for name, edition_name in (("original", "enacted"), ("dated", str(AS_OF))):
        require(pair[name]["url"] == xml_url(item, edition_name + "/welsh"), f"Wrong Welsh edition for {item}")
    original = pair["original"]
    timing = welsh_counterpart(sources, {**original, "request": original["url"]}, row)
    current = audit.pinned(sources, pair["dated"])
    record = edition(current.root)
    require(record and record["act"] == item and record["scope"] == "whole"
            and record["language"] == "cy" and record["edition_selector"] == str(AS_OF),
            f"Wrong Welsh snapshot at {current.url}")
    return {"timing": timing, "dated": pair["dated"]}


def appointment_bindings(sources, owner, original, index, entries, manifest, controls):
    items = {e["affecting_act"] for e in entries if SECONDARY.fullmatch(e["affecting_act"] or "")}
    orders = appointment_sources(owner, original, items, manifest["orders"], controls, sources, index, {})
    # Changes to an order must be separately reviewed before an appointment
    # supplies a historical whole-day finding, even if the feed gives a day.
    accepted = [o for o in orders if o.get("status") == "read" and
                o.get("authority_status") in {"noLaterOrderEffectRecorded", "datedAmendmentReconciled"}]
    entire = whole_act_appointments(sources, owner, parent_title(original), accepted)
    row = {"act": owner, "readings": [], "whole_act_appointments": entire}
    bindings = audit.authorities(row, accepted, index, sources)
    for authority, ref in instruments.supplemental(owner, accepted, index, sources, original):
        bindings[authority.clause].append((authority, ref))
    if owner == "ukpga/2013/24":
        # Section 103(1)(i) already gave effect to instrument-making powers.
        # Section 103(3) also excludes subjects dealt with in subsection (2).
        for clause, linked in bindings.items():
            applicable = []
            for a, ref in linked:
                if a.included == (owner + "/section/15/10",) and clause.startswith("uksi/2013/1648/"):
                    continue
                applicable.append((replace(a, quality="remainder") if a.quality == "whole" else a, ref))
            bindings[clause] = applicable
    return orders, entire, bindings


def record_endings(owner, boundaries, changes):
    """Match only the effect already explained by a reviewed ending."""
    expected = {
        ("asp/2013/13", "Act", "s. 14", "ceases to have effect"): (owner, "2015-01-01"),
        ("ukpga/2013/27", "s. 7(5)", "s. 7(4)", "repealed"): (owner + "/section/7/5", "2016-05-01"),
    }
    identifiers = {}
    for row in changes:
        record = row["record"]
        key = owner, record["affected_label"], record["affecting_label"], record["type"]
        if record["affecting_act"] != owner or key not in expected:
            continue
        root, day = expected[key]
        stage, = record["stages"]
        require(stage["day"] == day and stage["qualification"] == "whole" and root in boundaries
                and row["targets"] == (root,) and root not in identifiers, f"Unexpected ending record in {owner}")
        identifiers[root] = record["attributes"]["URI"]
    require(identifiers.keys() == boundaries.keys(), f"Missing ending confirmation at {owner}")
    return identifiers


def project_act(owner, entry, timing, sources, defaults, manifest, controls, streams, cases):
    original = audit.pinned(sources, entry["original"])
    dated = audit.pinned(sources, entry["dated"]) if "sha256" in entry["dated"] else None
    if dated:
        version = edition(dated.root)
        require(version and version["act"] == owner and version["scope"] == "whole"
                and version["edition_selector"] == str(AS_OF), f"Wrong edition at {dated.url}")
    index = provisions(original)
    reading = timing["acts"][owner]
    direct, members, words, current, extra = policy.reviewed_start_rules(owner, reading, original, dated, index, defaults)
    boundaries, details = policy.endings(owner, reading, words, current, timing)
    feed = entry["effects"]
    starts = effect_evidence(sources, feed)
    orders, entire, appointments = appointment_bindings(sources, owner, original, index, starts, manifest, controls)
    if owner == crime.ACT:
        extra["repeated_appointments"] = crime.compare(sources, manifest, dated, orders, starts)
    bindings = defaultdict(list)
    for rule in (*direct, *members):
        bindings[rule.authority.clause].append((rule.authority, entry["original"]))
    selected = list(direct)
    for clause, linked in appointments.items():
        bindings[clause].extend(linked)
        for authority, ref in linked:
            if authority.clause.split("/article/")[0] in instruments.ni.WINDOW_ORDERS:
                continue  # Three separate temporary windows cannot establish continuous operation.
            if authority.quality in ("whole", "remainder"):
                selected.append(life.SourceRule(authority, "appointmentWithOrderChangesChecked", ref["url"]))
    if owner == "anaw/2013/2":
        # Section 2 was begun in two steps. The second order only appointed
        # the nested exception, so this bound needs BOTH articles.
        required = {"wsi/2013/2617/article/3/b", "wsi/2014/3089/article/2"}
        both = [a for a in selected if a.authority.clause in required]
        if len(both) == 2:
            require({a.authority.day for a in both} == {"2013-11-28", "2014-11-28"}, "Food appointment dates changed")
            rule = audit.Authority(" + ".join(sorted(required)), "2014-11-28", (owner + "/section/2",),
                                   (), ("wales",), "remainder")
            selected.append(life.SourceRule(rule, "twoComplementaryAppointments", " + ".join(a.source for a in both)))
    rules = tuple(dict.fromkeys(selected))
    by_root = life.path_index(rules)
    old = audit.publication(original, owner, dated=False)
    new = audit.publication(dated, owner, dated=True) if dated else {}
    material, extent_notes = legal_material(owner, original, dated, index, (old, new))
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
    prior_removals = record_endings(owner, boundaries, review)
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


def derive(work, source_dir, check):
    sources = OfficialSources(CACHE / "official", offline=True)
    manifest, controls, welsh, timing = inputs(source_dir, work, sources, check)
    defaults = life.legal_defaults(sources)
    cases = {kind: Counter() for kind in ("stages", "editions", "scope", "lifecycle")}
    results = []
    with ExitStack() as stack:
        streams = {name: stack.enter_context(audit.json_lines(work / f"{name}.jsonl.gz")) for name in LEDGERS}
        for entry in catalogue(2013):
            owner = entry["act"]
            row = project_act(owner, manifest["acts"][owner], timing, sources, defaults, manifest,
                              controls, streams, cases)
            if owner in welsh:
                row["welsh"] = check_welsh(sources, timing["acts"][owner], welsh[owner])
            results.append(row)
    summary = {}
    for name in ("counts", "lifecycle_counts", "ordinary_counts"):
        counts = Counter()
        for row in results:
            counts.update(row[name])
        summary[name] = dict(counts)
    require(sum(cases["lifecycle"].values()) == sum(cases["editions"].values()) ==
            4 * summary["counts"]["distinct_provisions"], "Coverage and proof case counts differ")
    summary.update(year=2013, as_of=str(AS_OF), catalogue_registrations=len(results), acts=results,
                   official_source_hashes=sources.used, in_force_denominator=None,
                   instruments_received=sum("sha256" in r for r in manifest["orders"].values()),
                   instrument_searches_complete=sum(r["complete"] for r in controls.values()),
                   instrument_effect_entries=sum(r["unique_entries"] for r in controls.values() if r["complete"]))
    return summary, cases


def kernel_batches(orders):
    """Keep long lists tractable without changing any scope used for reconciliation.

    With no exclusions or text limits, every included root is entirely
    covered independently of what other roots occur in the same list.
    Preserve the complete rules on the scope and stage ledgers.
    """
    expanded = []
    for order in orders:
        stages = []
        for stage in order.get("appointments", ()):
            roots = stage["included"]
            if len(roots) <= 16 or stage["excluded"] or stage.get("textually_limited_provisions"):
                stages.append(stage)
                continue
            groups = list(batched(roots, 16))
            require([p for group in groups for p in group] == list(roots), "Dropped appointment subject")
            stages.extend({**stage, "included": list(group)} for group in groups)
        expanded.append({**order, "appointments": stages})
    return expanded


def prove(work, summary, cases):
    proofs = work / "proofs"
    proofs.mkdir()
    stage_cases, stage_labels = audit.compact_stage_cases(cases["stages"])
    json_file(work / "stage-address-segments.json", stage_labels)
    labels = life.address_segments(cases["scope"])
    json_file(work / "address-segments.json", labels)
    receipts = audit.prove(stage_cases, "Stages", "RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat",
                           "fun (r, a, expected, dates, _) => reconcileStart r a == expected && "
                           "reviewedWholeDays r a == dates", "fun (_, _, _, _, n) => n", audit.stage_term, proofs,
                           kernel_group_size=12, workers=2)
    receipts += audit.prove(cases["editions"], "Editions", "List PlainDate × EditionReading × Bool × ProvisionReading × Nat",
                            f"fun (d, v, c, r, _) => compareWithEdition {day_term(str(AS_OF))} d v c == r",
                            "fun (_, _, _, _, n) => n", audit.edition_term, proofs)
    receipts += life.prove_scopes(cases["scope"], proofs, labels)
    receipts += life.prove_readings(cases["lifecycle"], proofs)
    receipts += life.check_witnesses(removal_witnesses(summary["acts"], proofs))
    order_dir = proofs / "appointments"
    order_dir.mkdir()
    orders = [order for row in summary["acts"] for order in row["orders"]]
    batches = kernel_batches(orders)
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
                               ("primary-sources.json", "dated-sources.json", "primary-timing/coverage.json")}
    summary["model_and_parser_hashes"] = {str(path): digest(path) for path in DEPENDENCIES}


def run(source_dir, output, expect=None):
    output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(prefix="annual-", dir=output.parent) as temp:
        work = Path(temp)
        result, cases = derive(work, source_dir, True)
        prove(work, result, cases)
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
    parser.add_argument("--source-dir", type=Path, default=DIRECTORY)
    parser.add_argument("--output", type=Path, default=TARGET)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = run(args.source_dir, args.output, args.expect)
    print(json.dumps({k: result[k] for k in ("catalogue_registrations", "counts", "lifecycle_counts",
                                             "ordinary_counts", "case_counts")}, indent=2))


if __name__ == "__main__":
    main()
