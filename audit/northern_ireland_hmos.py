"""Verify the Northern Ireland HMO classification and transition in Lean."""

import argparse
import json
import subprocess
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import source_words
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked, comparable_wording, reference
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

ACT = "nia/2016/22"
ORDER = "nisr/2019/39"
FIRE_ORDER = "nisi/2006/1254"
RESULT = Path("results/2026-12-11/primary-2016")
MODEL = Path("UKLaw/Legislation/NorthernIrelandHMOs.lean")

CLAUSES = {
    "section/1/1/a": ("living accommodation",),
    "section/1/1/b": ("3 or more persons", "only or main residence"),
    "section/1/1/c": ("more than two households",),
    "section/1/1/d": ("rents are payable or other consideration", "at least one of those persons"),
    "section/1/2": ("listed in Schedule 1",),
    "section/1/3": ("such purposes of this Act as are specified in the regulations",),
    "section/2/1/a": ("capable of being", "separate dwelling"),
    "section/2/1/b/i": ("single ownership",),
    "section/2/1/b/ii": ("share one or more basic amenities",),
    "section/3/2": ("during term time", "full-time course of further or higher education", "only or main residence"),
    "section/3/3": ("seasonal work", "only or main residence"),
    "section/3/4/a": ("managed by a voluntary organisation",),
    "section/3/4/b": ("wholly or mainly for the temporary accommodation",),
    "section/3/4/b/i": ("physical violence or mental abuse",),
    "section/3/4/b/ii": ("threats of such violence or abuse",),
    "section/3/5": ("is, or is not, to be treated",),
    "section/4/2/a": ("engaged to provide domestic help or personal care",),
    "section/4/2/b": ("require A to occupy the same living accommodation",),
    "section/4/3/b": ("member of B's family who also occupies",),
    "section/5/2/c": ("28 days beginning with the date of service",),
    "section/5/5/b": ("from the date of service", "more than two households"),
    "section/5/7": ("council ceases to hold the belief",),
    "section/6/4": ("period of 4 months beginning with the date",),
    "section/6/5": ("for the purposes of this Act", "except"),
    "section/6/5/a": ("section 5",),
    "section/6/5/b": ("sections 15 to 17",),
    "section/6/5/c": ("sections 44 to 48",),
    "section/6/5/d": ("sections 50 to 53",),
    "section/6/10": ("council ceases to hold the belief",),
    "section/7/1": ("must be licensed under this Act", "temporary exemption notice"),
    "schedule/1/paragraph/2/1": ("person managing or having control",),
    "schedule/1/paragraph/2/2": ("person managing it",),
    "schedule/1/paragraph/3/a": ("establishment registered under Article 12",),
    "schedule/1/paragraph/3/b": ("regulations under Article 23",),
    "schedule/1/paragraph/4": ("occupation is regulated otherwise than", "description specified"),
    "schedule/1/paragraph/5/1/a": ("occupied solely or principally", "specified educational establishment"),
    "schedule/1/paragraph/5/1/b": ("person managing or having control", "specified person"),
    "schedule/1/paragraph/6": ("occupied principally for the purposes of a religious community",),
    "schedule/1/paragraph/7": ("owned by the Crown and occupied only by members of the armed forces",),
    "schedule/1/paragraph/8": ("prison", "young offenders centre", "juvenile justice centre", "remand centre"),
    "schedule/1/paragraph/9/a": ("freehold estate", "more than 21 years"),
    "schedule/1/paragraph/9/b": ("member of the household",),
    "schedule/1/paragraph/9/c": ("no more than such number of other persons", "regulations made by the Department"),
    "schedule/7/paragraph/7": ("Article 75 of the Housing (Northern Ireland) Order 1992",
                               "section 1 of the Houses in Multiple Occupation Act (Northern Ireland) 2016"),
}


def sources(capture_source: Path) -> dict:
    official = OfficialSources(CACHE / "official", offline=True)
    capture = json.loads(capture_source.read_bytes())
    require(capture["year"] == 2016 and capture["audit_date"] == str(AS_OF), "Wrong primary cohort review")
    registered = capture["acts"][ACT]
    original = official.document(ACT, "enacted")
    dated = official.document(ACT, AS_OF.isoformat())
    require(all(reference(item) == {key: registered[version][key] for key in ("url", "sha256")}
                for version, item in (("original", original), ("dated", dated))), "The checked Act edition changes")
    clauses = checked(dated, ACT, CLAUSES)
    original_words = source_words(original, ACT)
    require(all(plain(comparable_wording(original_words[path]).replace("\u200b", "")) ==
                plain(comparable_wording([text])) for path, text in clauses.items()),
            "The reviewed operative wording differs between the two editions")
    order = official.document(ORDER, "made")
    require(order.digest == capture["orders"][ORDER]["sha256"], "The commencement order differs")
    appointments = checked(order, ORDER, {
        "article/2": ("1st April 2019", "in so far as it is not already in operation"),
        "article/3/1": ("registered immediately before the appointed day", "registration scheme under Article 75B",
                        "issued with a license under section 7"),
        "article/3/2/a": ("appointed day as the date on which the licence takes effect",),
        "article/3/2/b": ("date on which registration under the said registration scheme would have expired",),
        "article/3/2/c": ("same conditions as those attached to the registration",),
    })
    start, = printed_date(appointments["article/2"])
    effects = complete_changes(official, registered["effects"])
    affected = {*(f"s. {number}" for number in range(1, 8)),
                *(f"Sch. 1 para. {number}" for number in range(1, 10)), "Sch. 7 para. 7"}
    for label in sorted(affected):
        effect, = [e for e in effects if e["affected_label"] == label and e["affecting_act"] == ORDER and
                   e["type"] == "coming into force"]
        require(any(s["day"] == start and s["qualification"] == "whole" for s in effect["stages"]),
                f"The whole commencement record differs for {label}")
    fire = official.document(FIRE_ORDER, AS_OF.isoformat())
    checked(fire, FIRE_ORDER, {
        "article/50": ("does not include a house in multiple occupation",),
        "article/52": ("section 1 of the Houses in Multiple Occupation Act (Northern Ireland) 2016",),
    })
    return {"as_of": str(AS_OF), "cohort_receipt_sha256": digest(capture_source),
            "act": {"original": reference(original), "dated": reference(dated), "addresses": list(clauses),
                    "changes": registered["effects"]},
            "appointment": {**reference(order), "day": start, "addresses": list(appointments),
                            "effect_labels": sorted(affected)},
            "fire_order": reference(fire)}


def proof_source(result: dict) -> str:
    start = day_term(result["appointment"]["day"])
    return f"""import UKLaw.Legislation.NorthernIrelandHMOs

open Std.Time UKLaw UKLaw.Legislation.NorthernIrelandHMOs
open UKLaw.Legislation.NorthernIrelandFireServices (PremisesFacts)

set_option maxRecDepth 8192

private def threeHouseholds : ClassificationFacts :=
  ⟨.established, some 3, some 3, .established, .ruledOut⟩

private def dwelling : PremisesFacts :=
  ⟨.established, .established, .unverified, .ruledOut, .ruledOut, .ruledOut,
   .ruledOut, .ruledOut, .ruledOut, .ruledOut⟩

theorem threeResidentsStillNeedThreeHouseholds :
    sectionOneClassification threeHouseholds .statutoryDefault = .established ∧
    sectionOneClassification {{ threeHouseholds with householdsAmongMainResidents := some 2 }}
      .statutoryDefault = .ruledOut ∧
    sectionOneClassification {{ threeHouseholds with excludedByScheduleOne := .established }}
      .statutoryDefault = .ruledOut := by decide +kernel

theorem fireSafetyCrossReferenceAtAppointment :
    commencement = {start} ∧
    fireSafetyPremises {start} .northernIreland dwelling threeHouseholds .statutoryDefault = .established ∧
    fireSafetyPremises {start} .northernIreland dwelling
      {{ threeHouseholds with mainResidents := some 2 }} .statutoryDefault = .ruledOut := by decide +kernel

theorem deemedLicencePreservesPreviousExpiryAndConditions :
    licenceFromRegistration ⟨{day_term('2020-06-30')}, ["existing condition"]⟩ =
      ⟨{start}, {day_term('2020-06-30')}, ["existing condition"]⟩ := by decide +kernel

theorem noticeDeadlinesAndRestrictedPurpose :
    lastDayToSupplyEvidence {start} = {day_term('2019-04-28')} ∧
    continuationNoticeTreatment 7 {day_term('2019-07-31')} {start}
      .established .established .established = .established ∧
    continuationNoticeTreatment 44 {day_term('2019-07-31')} {start}
      .established .established .established = .ruledOut ∧
    continuationNoticeTreatment 7 {day_term('2019-08-01')} {start}
      .established .established .established = .ruledOut := by decide +kernel
"""


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=RESULT / "source-capture.json")
    parser.add_argument("--output", type=Path, default=RESULT / "houses-in-multiple-occupation")
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = sources(args.capture)
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "HMOSourceChecks.lean"
    proof.write_text(proof_source(result), encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    result["model_sha256"] = digest(MODEL)
    result["lean_proof_sha256"] = digest(proof)
    if args.expect:
        require(json.loads(args.expect.read_bytes()) == result, "The HMO source receipts differ on replay")
    json_file(args.output / "sources.json", result)


if __name__ == "__main__":
    main()
