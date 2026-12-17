"""Reconcile the overlapping appointments for three Criminal Finances Act paragraphs."""

import argparse
import gzip
import json
import subprocess
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked, reference
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

ROOT = Path("results/2026-12-11/primary-2017")
ACT = "ukpga/2017/22"
OCTOBER, JANUARY, NORTHERN_IRELAND = "uksi/2017/991", "uksi/2018/78", "uksi/2021/724"
OUTPUT = ROOT / "criminal-finances-commencement"
MODEL = Path("UKLaw/Legislation/CriminalFinancesCommencement.lean")
PARAGRAPHS = {6: "six", 14: "fourteen", 24: "twentyFour"}
TERRITORIES = ("england", "wales", "scotland", "northernIreland")


def verify(sources, feed, order_changes, manifest, ledger):
    original, dated = (sources.document(ACT, version) for version in ("enacted", str(AS_OF)))
    statute = {
        "section/57/1": ("this Act extends to England and Wales, Scotland and Northern Ireland",),
        "section/57/2": ("extend to England and Wales only",),
        "section/57/2/a": ("paragraphs 3 to 6 of Schedule 1, and those paragraphs",),
        "section/57/3": ("extend to England and Wales and Northern Ireland only",),
        "section/57/3/c": ("paragraphs 24 and 25 of Schedule 1, and those paragraphs",),
        "section/58/1": ("on whatever day or days the Secretary of State appoints",),
        "section/58/6/d": ("so far as necessary for enabling the exercise", "power to make provision by subordinate legislation"),
        "section/58/7": ("may appoint different days for different purposes or areas",),
    }
    clauses = checked(original, ACT, statute)
    require(checked(dated, ACT, statute) == clauses, "The current extent or commencement clauses differ")
    selected = {
        OCTOBER: {
            "regulation/1/3": ("Regulations 2(a), (d), (l), (t) and (v) do not extend to Northern Ireland",),
            "regulation/2": ("The following provisions of the Act come into force on",),
            "regulation/2/k": ("paragraph 6 of Schedule 1",),
            "regulation/2/l": ("paragraphs 14 and 24 of Schedule 1",),
        },
        JANUARY: {
            "regulation/1/3": ("do not extend to Northern Ireland",),
            "regulation/1/3/e": ("regulation 3(aa)", "paragraphs 11 to 26 of Schedule 1"),
            "regulation/3": ("The following provisions of the Act come into force on",),
            "regulation/3/aa": ("paragraphs 3 to 6 and 11 to 26 of Schedule 1",),
        },
        NORTHERN_IRELAND: {
            "regulation/3": ("come into force in Northern Ireland on",),
            "regulation/3/b": ("paragraphs 7 to 26",),
        },
    }
    orders = {}
    for instrument, tests in selected.items():
        order = sources.document(instrument, "made")
        words = checked(order, instrument, tests)
        require(reference(order) == manifest["orders"][instrument], "The order source fingerprint differs")
        changes = order_changes["orders"][instrument]
        require(changes["path"] == f"/changes/affected/{instrument}/data.feed"
                and not complete_changes(sources, changes), f"Review later changes to {instrument}")
        day, = printed_date(words["regulation/2" if instrument == OCTOBER else "regulation/3"])
        orders[instrument] = {**reference(order), "clauses": words, "day": day, "changes": changes}

    oct_day, jan_day, ni_day = (orders[key]["day"] for key in selected)
    require(oct_day < jan_day < ni_day, "The appointment sequence differs")
    require(feed["path"] == f"/changes/affected/{ACT}/data.feed", "Wrong Act effects-feed identity")
    all_effects = complete_changes(sources, feed)
    reviewed = [row for row in all_effects if row["affected_label"] in {f"Sch. 1 para. {n}" for n in PARAGRAPHS}]
    identities = {(r["affected_label"], r["affecting_act"], r["affecting_label"], s["day"])
                  for r in reviewed for s in r["stages"]}
    require(len(reviewed) == 5 and all(row["type"] == "coming into force" for row in reviewed)
            and identities == {("Sch. 1 para. 6", OCTOBER, "reg. 2(k)", oct_day),
                               ("Sch. 1 para. 14", OCTOBER, "reg. 2(l)", oct_day),
                               ("Sch. 1 para. 24", OCTOBER, "reg. 2(l)", oct_day),
                               ("Sch. 1 para. 14", NORTHERN_IRELAND, "reg. 3(b)", ni_day),
                               ("Sch. 1 para. 24", NORTHERN_IRELAND, "reg. 3(b)", ni_day)},
            "Review the recorded effects on the three paragraphs")
    england_and_wales = {territory: oct_day for territory in TERRITORIES[:2]}
    full_dates = {
        6: england_and_wales,
        14: {**england_and_wales, "scotland": oct_day, "northernIreland": ni_day},
        24: {**england_and_wales, "northernIreland": ni_day},
    }
    with gzip.open(ledger, "rt", encoding="utf-8") as file:
        conflicts = [row for row in map(json.loads, file) if row["start"][0] == "conflictingWholeDates"]
    prefix = f"{ACT}/schedule/1/paragraph/"
    require(len(conflicts) == 25 and len({(r["path"], r["territory"]) for r in conflicts}) == 25
            and all(row["path"].startswith(prefix) and row["whole_days"] == [oct_day, jan_day] for row in conflicts),
            "The 2017 overlap ledger differs")
    for row in conflicts:
        paragraph = int(row["path"].removeprefix(prefix).split("/", 1)[0])
        row["verified_whole_commencement"] = full_dates[paragraph][row["territory"]]
    return {
        "as_of": str(AS_OF), "act": ACT, "original": reference(original), "dated": reference(dated),
        "statute_clauses": clauses, "orders": orders, "effect_count": len(all_effects), "reviewed_effects": reviewed,
        "whole_dates": full_dates, "reviewed_ledger_rows": conflicts, "ledger_sha256": digest(ledger),
    }


def proof_source(result):
    tests = []
    for paragraph, constructor in PARAGRAPHS.items():
        for territory in TERRITORIES:
            day = result["whole_dates"][paragraph].get(territory)
            expected = f"some {day_term(day)}" if day else "none"
            tests.append(f"wholeCommencement .{constructor} .{territory} = {expected}")
    oct_day, jan_day, ni_day = (day_term(result["orders"][key]["day"]) for key in (OCTOBER, JANUARY, NORTHERN_IRELAND))
    return f"""import UKLaw.Legislation.CriminalFinancesCommencement

open Std.Time UKLaw.CriminalFinancesCommencement

example : octoberAppointment = {oct_day} ∧ januaryAppointment = {jan_day} ∧
    northernIrelandAppointment = {ni_day} ∧ compare octoberAppointment januaryAppointment = .lt := by decide +kernel

example : """ + " ∧\n    ".join(tests) + """ := by decide +kernel

example : applicableAppointments .fourteen .scotland = [octoberAppointment, januaryAppointment] ∧
    applicableAppointments .fourteen .northernIreland = [northernIrelandAppointment] ∧
    applicableAppointments .twentyFour .scotland = [] := by decide +kernel
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--cohort", type=Path, default=ROOT)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    capture = args.cohort / "source-capture.json"
    changes = args.cohort / "order-changes.json"
    manifest = json.loads(capture.read_bytes())
    feed = manifest["acts"][ACT]["effects"]
    result = verify(OfficialSources(CACHE / "official", offline=True), feed, json.loads(changes.read_bytes()),
                    manifest, args.cohort / "lifecycle.jsonl.gz")
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "CriminalFinancesCases.lean"
    proof.write_text(proof_source(result), encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    receipt = {**result, "capture_sha256": digest(capture), "order_changes_sha256": digest(changes),
               "model_sha256": digest(MODEL), "script_sha256": digest(Path(__file__)),
               "proof": {"file": proof.name, "sha256": digest(proof)}}
    receipt = json.loads(json.dumps(receipt))
    require(args.expect is None or receipt == json.loads(args.expect.read_bytes()), "The criminal-finances receipt differs")
    json_file(args.output / "sources.json", receipt)
    print(f"Verified the three paragraphs' territorial commencement and reconciled {len(result['reviewed_ledger_rows'])} flagged rows")


if __name__ == "__main__":
    main()
