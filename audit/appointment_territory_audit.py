"""Replay annual commencement orders through the territorial appointment parser."""

import argparse
import json
from collections import Counter
from datetime import date
from pathlib import Path
from tempfile import TemporaryDirectory

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, proof_batches, source_words
from .primary_cohort import order_appointments
from .primary_commencement import AS_OF
from .provision_assessment import pinned
from .recovered_appointments import Order, provisions, require
from .sources import CACHE, OfficialSources

BASE = Path("results/2026-12-11")
OUTPUT = BASE / "territorial-appointments"
FIELDS = ("clause", "date_clause", "day", "included", "excluded", "territories", "remainder", "requirements")
REPLAY_SOURCES = tuple(map(Path, (
    "audit/appointment_territory.py",
    "audit/commencement_catalogue.py",
    "audit/primary_cohort.py",
    "audit/recovered_appointments.py",
    "UKLaw/Interpretation/AppointedCommencement.lean",
)))


def meaning(stages):
    return json.loads(json.dumps([{key: stage[key] for key in FIELDS} for stage in stages]))


def known_cases(parsed):
    def stage(item, clause, target):
        readings = [entry for entry in parsed[item] if entry["clause"] == clause and target in entry["included"]]
        require(len(readings) == 1, f"The expected stage is absent or ambiguous at {item}/{clause}/{target}")
        return readings[0]

    great_britain = ("england", "wales", "scotland")
    early = stage("uksi/2017/991", "regulation/2/l", "schedule/1/paragraph/14")
    january_gb = stage("uksi/2018/78", "regulation/3/aa", "schedule/1/paragraph/14")
    january_unqualified = stage("uksi/2018/78", "regulation/3/aa", "schedule/1/paragraph/6")
    later_ni = stage("uksi/2021/724", "regulation/3/b", "schedule/1/paragraph/24")
    require(early["territories"] == january_gb["territories"] == great_britain
            and january_unqualified["territories"] is None
            and later_ni["territories"] == ("northernIreland",) and later_ni["day"] == "2021-06-28",
            "The original Criminal Finances orders give different territorial results")
    return [early, january_gb, january_unqualified, later_ni]


def replay(base, sources):
    differences, proofs, exceptions, cohorts = [], [], [], {}
    source_files = {}
    seen_orders = set()
    parsed = {}
    for year in range(2017, 2026):
        report = base / f"primary-{year}" / "coverage.json"
        receipt = json.loads(report.read_bytes())
        require(receipt["as_of"] == str(AS_OF) and receipt["year"] == year, f"Unexpected cohort at {report}")
        source_files[str(report)] = digest(report)
        counts = Counter()
        for act in receipt["acts"]:
            previous_orders = [entry for entry in act["orders"] if entry["status"] == "read"]
            if not previous_orders:
                continue
            parent = pinned(sources, act["sources"]["original"])
            index = provisions(parent)
            for entry in previous_orders:
                counts["order_act_pairs"] += 1
                item, owner = entry["item"], act["act"]
                seen_orders.add(item)
                capture = pinned(sources, entry["appointment_edition"])
                order = Order(item, capture, parent, index, enabling_sources(capture)[0],
                              date.fromisoformat(entry["made"]), source_words(capture, item))
                try:
                    stages, unresolved = order_appointments(order)
                except ValueError as exc:
                    if not str(exc).startswith("Unresolved extent "):
                        raise
                    stages, unresolved = [], [{"clause": "extent", "reason": str(exc)}]
                for note in unresolved:
                    if note["clause"] == "extent":
                        counts["unresolved_order_extent"] += 1
                        exceptions.append({"item": item, "act": owner, "reason": note["reason"],
                                           "edition": entry["appointment_edition"]})
                previous = entry["appointments"]
                if owner == "ukpga/2017/22":
                    parsed[item] = stages
                if meaning(previous) == meaning(stages):
                    continue
                counts["changed"] += 1
                if stages and not previous:
                    counts["newly_read"] += 1
                if previous and not stages:
                    counts["no_longer_supports_a_stage"] += 1
                differences.append({
                    "item": item, "act": owner, "edition": entry["appointment_edition"],
                    "later_effect_status": entry["authority_status"], "before": meaning(previous),
                    "after": stages, "unresolved": unresolved,
                })
                proofs.append({**entry, "appointments": stages})
        cohorts[str(year)] = dict(counts)
        print(f"{year} verified {counts['order_act_pairs']} instrument and Act pairs", flush=True)
    return {
        "as_of": str(AS_OF), "unique_read_orders": len(seen_orders), "cohorts": cohorts, "changed_orders": differences,
        "unresolved_order_extent": exceptions, "criminal_finances_examples": known_cases(parsed),
        "cohort_hashes": source_files, "official_source_hashes": sources.used,
        "model_and_parser_hashes": {str(path): digest(path) for path in REPLAY_SOURCES},
    }, proofs


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cohorts", type=Path, default=BASE)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result, orders = replay(args.cohorts, OfficialSources(CACHE / "official", offline=True))
    args.output.parent.mkdir(exist_ok=True, parents=True)
    with TemporaryDirectory(prefix="territorial-proof-", dir=args.output.parent) as temp:
        work = Path(temp)
        result["proofs"] = proof_batches({"orders": orders}, work, True)
        result["script_sha256"] = digest(Path(__file__))
        result = json.loads(json.dumps(result))
        require(args.expect is None or result == json.loads(args.expect.read_bytes()), "The territorial replay differs")
        args.output.mkdir(exist_ok=True)
        for proof in result["proofs"]:
            (work / proof["file"]).replace(args.output / proof["file"])
        json_file(args.output / "coverage.json", result)
    print(f"Lean checked {sum(p['checks'] for p in result['proofs'])} scope and timing assertions")


if __name__ == "__main__":
    main()
