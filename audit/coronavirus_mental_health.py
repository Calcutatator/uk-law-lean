"""Check devolved commencement and the Northern Ireland mental-health suspensions."""

import argparse
import json
import subprocess
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked, reference
from .primary_commencement import AS_OF, read_assent
from .primary_scope import printed_date
from .provision_assessment import pinned
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

ACT, WALES, NI = "ukpga/2020/7", "wsi/2020/366", "nisr/2020/58"
SUSPENSION, REVIVAL, SECOND = "nisr/2020/141", "nisr/2021/7", "nisr/2021/98"
OUTPUT = Path("results/2026-12-11/primary-2020")
MODEL = Path("UKLaw/Legislation/CoronavirusMentalHealth.lean")


def appointments(sources, manifest, original, dated, controls):
    authority = checked(original, ACT, {
        "section/10/3": ("Mental Health (Northern Ireland) Order 1986",),
        "section/87/4": ("so far as it extends to England and Wales and applies in relation to Wales",),
        "section/87/5": ("within the legislative competence of the National Assembly for Wales",),
        "section/87/8": ("so far as it extends to Northern Ireland",),
        "section/87/9/a": ("within the legislative competence of the Northern Ireland Assembly",),
        "section/87/9/b": ("would not require the consent of the Secretary of State",),
        "section/87/10": ("different purposes or areas",),
    })
    checked(dated, ACT, {path: (words,) for path, words in authority.items() if path.startswith("section/87/")})
    readings = {}
    for item, power, scope, subject, date_clause in [
        (WALES, "87(4)", "wales", "regulation/2/a", "regulation/2"),
        (NI, "87(8)", "northernIreland", "article/2/a", "article/2"),
    ]:
        source = pinned(sources, manifest["orders"][item])
        preamble, enabling = enabling_sources(source)
        require(ACT in enabling and f"section {power}" in preamble, f"The enabling power differs at {source.url}")
        control = controls[item]
        require(not complete_changes(sources, control), f"Review the later changes to {item}")
        heading = "section 10 (temporary" if item == WALES else "section 10(3) (temporary"
        anchor = "at 9 a.m. on" if item == WALES else "day appointed for the coming into force"
        words = checked(source, item, {date_clause: (anchor,), subject: (heading,)})
        day, = printed_date(words[date_clause])
        readings[item] = {**reference(source), "preamble": preamble, "passages": words, "day": day,
                          "territorial_application": scope, "hour": 9 if item == WALES else 0, "changes": control}
    return authority, readings


def later_provisions(sources, dated):
    expiry = checked(dated, ACT, {
        "section/89/1": ("expires at the end of the period of 2 years beginning with the day on which it is passed",),
        "section/89/2/p": ("Parts 3 and 4 of Schedule 10", "section 10(3) and Part 1 of that Schedule so far as relating to those Parts"),
    })
    start = {SUSPENSION: "article/1/1", REVIVAL: "article/2", SECOND: "article/1/1"}
    sources_by_item = {}
    for item, clause in start.items():
        instrument = sources.document(item, "made")
        scope = "article/2/1" if item == SECOND else "article/2"
        predicates = {clause: ("come into operation again" if item == REVIVAL else "comes into force",),
                      f"{scope}/a": ("Part 2 of Schedule 10",), f"{scope}/b": ("so far as relating to Part 2 of Schedule 10",)}
        if item != REVIVAL:
            predicates["schedule/paragraph/3"] = ("continuing validity of an application for assessment", "during the operative period")
            predicates["schedule/paragraph/12"] = ("ending immediately before Article 2 comes into force",)
        words = checked(instrument, item, predicates)
        day, = printed_date(words[clause])
        sources_by_item[item] = {**reference(instrument), "day": day, "passages": words}
    return expiry, sources_by_item


def proof_source(result):
    start, welsh = (day_term(result["appointments"][item]["day"]) for item in (NI, WALES))
    dates = {item: day_term(row["day"]) for item, row in result["later_instruments"].items()}
    return f'''import UKLaw.Legislation.CoronavirusMentalHealth

open Std.Time UKLaw UKLaw.CoronavirusMentalHealth

private def initialDay : PlainDate := {start}
private def stopped : PlainDate := {dates[SUSPENSION]}
private def restarted : PlainDate := {dates[REVIVAL]}
private def stoppedAgain : PlainDate := {dates[SECOND]}
private def finalDay : PlainDate := {day_term(result["expiry_day"])}

example : appointmentTerritory .welshRegulations = .wales ∧
    appointmentTime .welshRegulations = ⟨{welsh}, {result["appointments"][WALES]["hour"]} * 60 * 60⟩ ∧
    appointmentTerritory .northernIrelandOrder = .northernIreland := by decide +kernel

example : northernIrelandMentalHealthStart .wales = none ∧ northernIrelandMentalHealthStart .england = none ∧
    northernIrelandMentalHealthStart .scotland = none ∧
    northernIrelandMentalHealthStart .northernIreland = some (.beginningOfDay initialDay) := by decide +kernel

example : assentDay = {day_term(result["assent"]["day"])} ∧ expiry = finalDay ∧
    temporaryModifications (initialDay.addDays (-1)) = .beforeCommencement ∧
    temporaryModifications initialDay = .inOperation ∧ temporaryModifications stopped = .suspended ∧
    temporaryModifications restarted = .inOperation ∧ temporaryModifications stoppedAgain = .suspended ∧
    temporaryModifications finalDay = .expired := by decide +kernel

example : applicationProtectedAtSuspension .first initialDay .established = .established ∧
    applicationProtectedAtSuspension .first stopped .established = .ruledOut ∧
    applicationProtectedAtSuspension .second restarted .established = .established ∧
    applicationProtectedAtSuspension .second restarted .unverified = .unverified ∧
    applicationProtectedAtSuspension .second stoppedAgain .established = .ruledOut := by decide +kernel
'''


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    capture = json.loads((OUTPUT / "source-capture.json").read_bytes())
    controls = json.loads((OUTPUT / "order-changes.json").read_bytes())["orders"]
    sources = OfficialSources(CACHE / "official", offline=True)
    subject = capture["acts"][ACT]
    original, dated = (pinned(sources, subject[k]) for k in ("original", "dated"))
    authority, starts = appointments(sources, capture, original, dated, controls)
    expiry, later = later_provisions(sources, dated)
    changes = complete_changes(sources, subject["effects"])
    stages = {}
    for row in changes:
        if row["affected_label"] == "Sch. 10 Pt. 2":
            require(row["affecting_act"] not in stages and len(row["stages"]) == 1, "Review the Schedule 10 effects")
            stages[row["affecting_act"]] = (row["type"], row["stages"][0]["day"])
    require(stages == {SUSPENSION: ("suspended", later[SUSPENSION]["day"]), REVIVAL: ("revived", later[REVIVAL]["day"]),
                       SECOND: ("suspended", later[SECOND]["day"]), ACT: ("expires", "2022-03-25")},
            "Review the recorded suspension, revival or expiry")
    result = {"as_of": str(AS_OF), "original": reference(original), "dated": reference(dated),
              "act_changes": subject["effects"], "assent": read_assent(original),
              "authority_passages": authority, "appointments": starts, "later_instruments": later,
              "expiry_passages": expiry, "expiry_day": stages[ACT][1], "effects_checked": stages}
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "CoronavirusMentalHealthCases.lean"
    proof.write_text(proof_source(result), encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    result.update(proof={"file": proof.name, "sha256": digest(proof)}, model={"file": str(MODEL), "sha256": digest(MODEL)})
    result = json.loads(json.dumps(result))
    require(args.expect is None or result == json.loads(args.expect.read_bytes()), "The mental-health proof receipt differs")
    json_file(args.output / "coronavirus-mental-health-sources.json", result)
    print("Checked the devolved commencement, both suspensions, revival, expiry and assessment savings")


if __name__ == "__main__":
    main()
