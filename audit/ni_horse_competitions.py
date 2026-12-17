"""Check the Northern Ireland horse competition rule across the 2020 transition."""

import argparse
import json
import re
import subprocess
from pathlib import Path

from .bulk_inputs import digest
from .clml import plain
from .ni_table_identity import HORSES, WORK, checked_print, original
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import manifest_write
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .remote_gambling_2014 import changes
from .sources import CACHE, LEG, META, OfficialSources

BASE = "nisr/1992/540"
DUPLICATE = "nisr/2020/329"
EXIT_AMENDMENT = "uksi/2019/347"
NI_INTERPRETATION = "apni/1954/33/section/14"
DEFERRAL = "ukpga/2020/1/schedule/5/paragraph/1"
DEFINITIONS = "ukpga/2020/1/section/39"
EXAMINER_URL = ("https://www.niassembly.gov.uk/globalassets/documents/legislation/examiner-statutory-rules/"
                "2020-2021/twenty-first-report-of-the-examiner-of-statutory-rules-2020---2021.pdf")
EXAMINER = WORK / "2021-horse-examiner-report.pdf"
OUTPUT = Path("results/2026-12-11/published-inventory/secondary-archive/ni-all-chronological-tables/horse-competitions")
MODEL = Path("UKLaw/Legislation/NorthernIrelandHorseCompetitions.lean")


def examiner_record(receipt):
    require(receipt == {"url": EXAMINER_URL, "sha256": digest(EXAMINER), "page": 9}, "The Assembly report changed")
    text = plain(subprocess.check_output(["pdftotext", "-layout", "-f", "9", "-l", "9", str(EXAMINER), "-"], text=True))
    match = re.search(r"registered twice, both as S\.R\. number (\d+) and S\.R\. number (\d+)\. "
                      r"While S\.R\. number (\d+) was laid before the Assembly that day, "
                      r"S\.R\. number (\d+) was published on legislation\.gov", text)
    require(match is not None, "The Examiner describes a different registration problem")
    first, second, before_assembly, on_website = map(int, match.groups())
    require(first == before_assembly and second == on_website and first != second,
            "The source describes different laying or publication numbers")
    made = re.search(r"registered The Horses .*? Regulations \(Northern Ireland\) 2020 on ([^.]*)\. This error", text)
    require(made is not None, "Missing registration date in the Examiner's report")
    making_day, = printed_date(made[1])
    return {"laid": before_assembly, "duplicate_publication": on_website,
            "making_day": making_day,
            "source": receipt}


def timing_passages(sources, text):
    passages = {}
    for locator, clauses in {
        NI_INTERPRETATION: {"section/14/2": ("expressed to come into force or operation on a particular day",
                                           "immediately on the expiration of the day before that particular day")},
        DEFERRAL: {"schedule/5/paragraph/1/1": ("subordinate legislation made before exit day", "on IP completion day"),
                   "schedule/5/paragraph/1/2": ("expressly disapplied by the subordinate legislation",)},
        DEFINITIONS: {"section/39/2": ("11.00 p.m. on 31 December 2020",)},
    }.items():
        doc = sources.document(locator, str(AS_OF))
        require(reference(doc) == text[locator], f"The date authority changed at {locator}")
        owner = "/".join(locator.split("/")[:3])
        passages.update(checked(doc, owner, clauses))
    return passages


def evidence(capture):
    require(capture["audit_day"] == str(AS_OF), "Different audit cutoff")
    sources = OfficialSources(CACHE / "official", offline=True)
    text = capture["text"]
    registrations = examiner_record(capture["examiner"])
    require(HORSES.endswith(f"/{registrations['laid']}") and DUPLICATE.endswith(f"/{registrations['duplicate_publication']}"),
            "Different registration numbers for the same instrument")
    base = original(sources, text, BASE)
    former = checked(base, BASE, {
        "regulation/1": ("come into operation on 1st January 1993",),
        "regulation/2/2": ("any equestrian competition", "domestic animals of the equine or asinine species"),
        "regulation/3/1": ("horses intended for competition",),
        "regulation/3/2": ("The Regulations do not apply to",),
        "regulation/3/2/a": ("the improvement of the breed",),
        "regulation/3/2/b": ("regional competitions with a view to selecting horses",),
        "regulation/3/2/c": ("historic or traditional events",),
        "regulation/4/1": ("shall not discriminate between horses", "another Member State"),
        "regulation/4/2/a": ("requirements for entering the competition",),
        "regulation/4/2/b": ("judging of the competition",),
        "regulation/4/2/c": ("prize money or profits",),
        "regulation/5": ("another Member State", "communicated in writing by the organiser"),
    })
    rule = original(sources, text, HORSES)
    amendment = checked(rule, HORSES, {
        "regulation/1/1": ("come into operation on 31st December 2020",),
        "regulation/1/2": ("Interpretation Act (Northern Ireland)1954 shall apply",),
        "regulation/2/1": ("Horses (Free Access to Competitions) Regulations (Northern Ireland) 1992 are amended",),
        "regulation/2/2": ("for “The Regulations” substitute “Regulations 4 and 5”",),
        "regulation/2/3": ("After regulation 5, insert",),
    })
    printed_start, = printed_date(amendment["regulation/1/1"])
    require(registrations["making_day"] == rule.root.find(f".//{META}Made").get("Date"), "The rule has a different making date")
    prize_rule, = (plain(" ".join(node.itertext())) for node in rule.root.iter(LEG + "BlockAmendment"))
    require(all(p in prize_rule for p in ("each competition or type of competition listed in regulation 3(2)",
                                         "Department of Agriculture, Environment and Rural Affairs", "through bodies recognised",
                                         "not exceeding 20%", "safeguard, development and improvement of breeding")),
            "The prize reservation rule changed")
    checked_print(capture["print"], rule, 2020, registrations["laid"],
                  ("Sealed with the Official Seal", "not exceeding 20%"), (1, 2))

    exit_doc = original(sources, text, EXIT_AMENDMENT)
    exit_amendment = checked(exit_doc, EXIT_AMENDMENT, {
        "regulation/1": ("come into force on exit day",),
        "regulation/3/1": ("Horses (Free Access to Competitions) Regulations (Northern Ireland) 1992 are amended",),
        "regulation/3/2": ("In regulation 4(1), for “another” substitute “any”",),
        "regulation/3/3": ("In regulation 5, for “another” substitute “any”",),
    })
    exit_made = exit_doc.root.find(f".//{META}Made").get("Date")
    require(exit_made < "2020-01-31", "The instrument was made after exit day")
    relevant_exit_effects = [row for row in changes(sources, capture["changes"][EXIT_AMENDMENT], EXIT_AMENDMENT)
                             if re.match(r"^regs?\.\s*(?:1|3)\b", row["affected_label"])
                             or row["affected_label"] == "Regulations"]
    require({(row["affected_label"], row["type"], row["affecting_act"]) for row in relevant_exit_effects}
            == {(f"reg. {n}", "coming into force", EXIT_AMENDMENT) for n in (1, 3)},
            "The exit amendment's controlling provisions need a later-change review")

    base_effects = changes(sources, capture["changes"][BASE], BASE)
    expected = {(label, action, item, source_label) for item in (HORSES, DUPLICATE) for label, action, source_label in (
        ("reg. 3(2)", "words substituted", "reg. 2(2)"), ("reg. 6", "inserted", "reg. 2(3)"))}
    expected |= {(label, "word substituted", EXIT_AMENDMENT, source_label)
                 for label, source_label in (("reg. 4(1)", "reg. 3(2)"), ("reg. 5", "reg. 3(3)"))}
    recorded = {(r["affected_label"], r["type"], r["affecting_act"], r["affecting_label"]) for r in base_effects}
    require(recorded == expected and len(base_effects) == len(expected)
            and all([stage["day"] for stage in r["stages"]] == [printed_start] for r in base_effects),
            "A recorded amendment requires further source review")
    for item in (HORSES, DUPLICATE):
        require(not changes(sources, capture["changes"][item], item), f"Unreviewed later effects from {item}")
    return {"audit_day": str(AS_OF), "original_day": printed_date(former["regulation/1"])[0],
            "prize_amendment_day": printed_start, "registration": registrations, "original_text": former,
            "prize_amendment": amendment, "prize_rule": prize_rule, "exit_amendment": exit_amendment,
            "exit_amendment_made": exit_made, "timing_authority": timing_passages(sources, text),
            "recorded_effects": base_effects, "exit_order_effects": relevant_exit_effects, "print": capture["print"],
            "official_hashes": sources.used, "model_sha256": digest(MODEL)}


def proof_source(result):
    day = day_term(result["prize_amendment_day"])
    original_day = day_term(result["original_day"])
    laid, duplicate = (result["registration"][key] for key in ("laid", "duplicate_publication"))
    return f"""import UKLaw.Legislation.NorthernIrelandHorseCompetitions

open UKLaw Std.Time UKLaw.Legislation.NorthernIrelandHorseCompetitions

private def boundaryDay : PlainDate := {day}

example : originalStart = {original_day} ∧
    memberStateAmendmentMade = {day_term(result['exit_amendment_made'])} ∧
    prizeMoneyAmendmentStart = .established (.beginningOfDay boundaryDay) ∧
    memberStateAmendmentStart = .established (.at ⟨boundaryDay, 82800⟩) := by decide +kernel

example : numberLaidForRegistration {laid} = some {laid} ∧
    numberLaidForRegistration {duplicate} = some {laid} ∧
    ([{laid}, {duplicate}].filterMap numberLaidForRegistration).eraseDups.length = 1 := by decide +kernel

private def breedingCompetition : CompetitionEvidence := ⟨.established, .established, .ruledOut, .ruledOut⟩
private def openCompetition : CompetitionEvidence := ⟨.established, .ruledOut, .ruledOut, .ruledOut⟩
private def prizeConditions : PrizeMoneyEvidence := ⟨.established, .established, .established⟩

example : competitionDutiesApply boundaryDay breedingCompetition = .ruledOut ∧
    competitionDutiesApply boundaryDay openCompetition = .established ∧
    checkedReservationConditions (boundaryDay.addDays (-1)) breedingCompetition prizeConditions 2000 = .ruledOut ∧
    checkedReservationConditions boundaryDay breedingCompetition prizeConditions 2000 = .established ∧
    checkedReservationConditions boundaryDay breedingCompetition prizeConditions 2001 = .ruledOut ∧
    checkedReservationConditions boundaryDay openCompetition prizeConditions 1000 = .ruledOut ∧
    checkedReservationConditions boundaryDay breedingCompetition
      {{ prizeConditions with throughBodyRecognisedForThisPurpose := .unverified }} 2000 = .unverified := by decide +kernel

example : memberStateMeansAny ⟨boundaryDay, 82799⟩ = .established false ∧
    memberStateMeansAny ⟨boundaryDay, 82800⟩ = .established true ∧
    mustGiveWrittenRefusalReasons ⟨boundaryDay, 82799⟩ openCompetition .established .ruledOut .established = .ruledOut ∧
    mustGiveWrittenRefusalReasons ⟨boundaryDay, 82800⟩ openCompetition .established .ruledOut .established = .established ∧
    mustApplyNonDiscriminationRule ⟨boundaryDay, 82800⟩ openCompetition .established .ruledOut .established = .established :=
  by decide +kernel
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=OUTPUT / "capture.json")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = evidence(json.loads(args.capture.read_bytes()))
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "Checked.lean"
    proof.write_text(proof_source(result), encoding="utf-8")
    subprocess.run(["lake", "build", "UKLaw.Legislation.NorthernIrelandHorseCompetitions"], check=True)
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    result["proof_sha256"] = digest(proof)
    require(args.expect is None or result == json.loads(args.expect.read_bytes()), "Different horse competition replay")
    manifest_write(args.output / "sources.json", result)
    print("Verified the single registered horse competition amendment and both temporal boundaries.")


if __name__ == "__main__":
    main()
