"""Verify the civil-partnership eligibility dates and selected transitional rules."""

import argparse
import json
import re
import subprocess
from datetime import date, timedelta
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .clml import plain
from .instrument_date_audit import official_evidence, verified_making_day
from .primary_cohort_events import checked, reference
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_assessment import pinned
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .sources import CACHE, OfficialSources

ACT = "ukpga/2004/33"
EW_PARENT, EW = "ukpga/2019/12", "uksi/2019/1458"
NI_PARENT, NI = "ukpga/2019/22", "uksi/2019/1514"
SCOTLAND, SCOTLAND_INTERIM, SCOTLAND_FULL = "asp/2020/15", "ssi/2020/414", "ssi/2021/23"
AGE_ACT, AGE_ORDER = "ukpga/2022/28", "uksi/2023/88"
ROOT = Path("results/2026-12-11")
OUTPUT = ROOT / "primary-2019"
MODEL = Path("UKLaw/Legislation/CivilPartnershipCommencement.lean")
LOCAL = CACHE / "primary-cohorts/2019/civil-partnership"
JUDGMENT_URL = "https://supremecourt.uk/uploads/uksc_2017_0060_judgment_8a1384d106.pdf"
AGE_PRINT_URL = "https://www.legislation.gov.uk/uksi/2023/88/pdfs/uksi_20230088_en.pdf"
HTML = "{http://www.w3.org/1999/xhtml}"


def original(sources, item):
    year = item.split("/")[1]
    manifest = json.loads((ROOT / f"primary-{year}" / "source-capture.json").read_bytes())
    return pinned(sources, manifest["acts"][item]["original"])


def notice_and_eligibility(sources):
    parent = original(sources, EW_PARENT)
    duty = checked(parent, EW_PARENT, {
        "section/2/1": ("provided that they would be eligible to do so apart from the question of sex",),
        "section/2/2": ("in force no later than 31 December 2019",),
    })
    deadline, = printed_date(duty["section/2/2"])
    english = sources.document(EW, "made")
    ew = checked(english, EW, {
        "regulation/1/2": ("the later of", "the day after the day on which they are made"),
        "regulation/3": ("In section 1(1)", "omit", "of the same sex"),
        "regulation/4": ("In section 3(1)", "omit paragraph (a)"),
    })
    alternative, = printed_date(ew["regulation/1/2"])
    _, anchors = official_evidence(sources, {english.url: english.digest}, AS_OF)
    made, making_basis = verified_making_day(anchors[EW], AS_OF)
    require(made is not None, f"The England and Wales instrument making date is unresolved: {making_basis}")
    english_start = max(date.fromisoformat(alternative), made + timedelta(days=1)).isoformat()
    ni_parent = original(sources, NI_PARENT)
    ni_authority = checked(ni_parent, NI_PARENT, {
        "section/8/1/b": ("two persons who are not of the same sex", "civil partnership in Northern Ireland"),
        "section/8/2": ("come into force on or before 13 January 2020",),
    })
    ni_order = sources.document(NI, "made")
    ni = checked(ni_order, NI, {"regulation/1/2": ("come into force",),
                                "regulation/16/3": ("In section 138(1)", "omit paragraph (a)")})
    ni_start, = printed_date(ni["regulation/1/2"])
    scots = original(sources, SCOTLAND)
    scots_act = checked(scots, SCOTLAND, {
        "section/6/2": ("In section 86 (eligibility), subsection (1)(a) is repealed",),
        "section/3/2": ("Two persons in a civil partnership",),
        "section/3/2/a": ("treated as being in a marriage",),
        "section/3/4": ("cease to have effect when section 6 comes into force",),
    })
    interim = sources.document(SCOTLAND_INTERIM, "made")
    interim_words = checked(interim, SCOTLAND_INTERIM, {
        "regulation/2/1": ("the day appointed",),
        "regulation/2/1/a": ("only for the purposes mentioned in paragraph (2)",),
        "regulation/2/1/b": ("section 3 (interim recognition of different sex relationships formed outwith Scotland)",),
        "regulation/3/1": ("does not apply for the purposes of an action for divorce",),
        "regulation/3/2": ("does not affect the application of section 3(2)", "application for an ancillary order"),
    })
    interim_start, = printed_date(interim_words["regulation/2/1"])
    final = sources.document(SCOTLAND_FULL, "made")
    final_words = checked(final, SCOTLAND_FULL, {
        "regulation/2/1": ("provisions of the Civil Partnership (Scotland) Act 2020 specified in column 1",),
        "regulation/3/4": ("relevant court proceedings which have not concluded prior to 1 June 2021",),
        "regulation/3/5/a": ("as, or as including, a reference to a civil partnership between the same parties",),
        "regulation/3/6": ("continued treatment of the parties to the deemed marriage as spouses",),
    })
    table = [cells for row in final.root.iter(HTML + "tr")
             if (cells := [text(cell) for cell in row]) and cells[0] in {"Section 1", "Section 6"}]
    require(len(table) == 2 and table[0] == ["Section 1", "Different sex civil partnerships", "For all remaining purposes"]
            and table[1] == ["Section 6", "Eligibility of persons of different sexes to enter into a civil partnership", ""],
            "The Scottish commencement table differs")
    scots_start, = printed_date(final_words["regulation/2/1"])
    return {
        "england_and_wales": {"day": english_start, "deadline": deadline, "made": made.isoformat(), "making_basis": making_basis,
                              "order": {**reference(english), "clauses": ew}, "authority": {**reference(parent), "clauses": duty}},
        "northern_ireland": {"day": ni_start, "order": {**reference(ni_order), "clauses": ni},
                             "authority": {**reference(ni_parent), "clauses": ni_authority}},
        "scotland": {"day": scots_start, "interim_day": interim_start, "authority": {**reference(scots), "clauses": scots_act},
                     "interim_order": {**reference(interim), "clauses": interim_words},
                     "order": {**reference(final), "clauses": final_words, "table_rows": table}},
    }


def minimum_age(sources):
    parent = original(sources, AGE_ACT)
    rule = checked(parent, AGE_ACT, {"section/3/2": ("section 3 (eligibility)", "for “16” substitute “18”")})
    order = sources.document(AGE_ORDER, "made")
    transition = checked(order, AGE_ORDER, {
        "regulation/2": ("Marriage and Civil Partnership (Minimum Age) Act 2022 comes into force",),
        "regulation/3": ("“the 2004 Act” means the Civil Partnership Act 2004",),
        "regulation/10": ("notices of the proposed civil partnership and the civil partnership schedule are void",),
        "regulation/10/a": ("section 14 of the 2004 Act before the relevant date",),
        "regulation/10/b": ("have not registered as civil partners",),
        "regulation/10/c": ("will remain under the age of 18 for the entirety", "section 17(4)"),
        "regulation/11": ("notices of the proposed civil partnership are valid", "until both proposed civil partners have reached the age of 18"),
        "regulation/11/a": ("section 14 of the 2004 before the relevant date",),
        "regulation/11/c": ("both will be aged 18 or over during the applicable period",),
    })
    printed = LOCAL / "MinimumAgeRegulations.pdf"
    body = subprocess.run(["pdftotext", "-f", "4", "-l", "4", str(printed), "-"],
                          capture_output=True, check=True).stdout.decode()
    require("section 14 of the 2004 before the relevant date" in plain(body), "The King's Printer transition wording differs")
    current = {}
    for section, threshold in ((3, "under 18"), (86, "age of 16"), (138, "under 16")):
        capture = sources.document(f"{ACT}/section/{section}", str(AS_OF))
        current[str(section)] = {**reference(capture), "clauses": checked(capture, ACT, {f"section/{section}/1/c": (threshold,)})}
    start, = printed_date(transition["regulation/2"])
    return {"day": start, "currently_published": current, "authority": {**reference(parent), "clauses": rule},
            "order": {**reference(order), "clauses": transition},
            "printed_omission": {"url": AGE_PRINT_URL, "file": printed.name, "sha256": digest(printed), "page": 4,
                                 "clause": "regulation/11/a", "omitted_word": "Act"}}


def declaration(sources):
    file = LOCAL / "SteinfeldAndKeidan.pdf"
    cover = subprocess.run(["pdftotext", "-f", "1", "-l", "1", str(file), "-"], capture_output=True, check=True).stdout.decode()
    judgment_day, = printed_date(re.search(r"JUDGMENT GIVEN ON\s+([^\n]+)", cover)[1])
    conclusion = subprocess.run(["pdftotext", "-f", "21", "-l", "21", str(file), "-"],
                                capture_output=True, check=True).stdout.decode()
    require("[2018] UKSC 32" in cover and all(phrase in plain(conclusion) for phrase in (
        "make a declaration that sections 1 and 3 of CPA", "preclude a different sex couple",
        "incompatible with article 14 of ECHR taken in conjunction with article 8 of the Convention",
    )), "The Supreme Court declaration differs")
    act = sources.document("ukpga/1998/42/section/4", str(AS_OF))
    effect = checked(act, "ukpga/1998/42", {
        "section/4/6/a": ("does not affect the validity, continuing operation or enforcement",),
    })
    return {"day": judgment_day, "citation": "[2018] UKSC 32", "paragraph": 62,
            "judgment": {"url": JUDGMENT_URL, "file": file.name, "sha256": digest(file)},
            "effect": {**reference(act), "clauses": effect}}


def proof_source(eligibility, age, judgment):
    ew, ni, scot = (day_term(eligibility[place]["day"]) for place in ("england_and_wales", "northern_ireland", "scotland"))
    interim = day_term(eligibility["scotland"]["interim_day"])
    change = day_term(age["day"])
    return f'''import UKLaw.Legislation.CivilPartnershipCommencement

open Std.Time UKLaw.CivilPartnershipCommencement

private def judgment : PlainDate := {day_term(judgment["day"])}
private def ewOrder : PlainDate := {ew}
private def deadline : PlainDate := {day_term(eligibility["england_and_wales"]["deadline"])}
private def niOrder : PlainDate := {ni}
private def scottishOrder : PlainDate := {scot}

example : (compare ewOrder deadline) != .gt ∧
    sexCondition .englandAndWales judgment .ruledOut = .ruledOut ∧
    sexCondition .englandAndWales (ewOrder.addDays (-1)) .ruledOut = .ruledOut ∧
    sexCondition .englandAndWales ewOrder .ruledOut = .established ∧
    sexCondition .northernIreland (niOrder.addDays (-1)) .ruledOut = .ruledOut ∧
    sexCondition .northernIreland niOrder .ruledOut = .established ∧
    sexCondition .scotland (scottishOrder.addDays (-1)) .ruledOut = .ruledOut ∧
    sexCondition .scotland scottishOrder .ruledOut = .established := by decide +kernel

private def interim : PlainDate := {interim}

example : interimTreatmentAsMarriage (interim.addDays (-1)) .established = .ruledOut ∧
    interimTreatmentAsMarriage interim .established = .established ∧
    sexCondition .scotland interim .ruledOut = .ruledOut ∧
    interimTreatmentAsMarriage scottishOrder .established = .ruledOut ∧
    pendingScottishProceeding scottishOrder true true = .deemedMarriage ∧
    pendingScottishProceeding scottishOrder true false = .civilPartnership ∧
    pendingScottishProceeding scottishOrder false false = .outsideTransition := by decide +kernel

private def ageStart : PlainDate := {change}

example : minimumAge .englandAndWales (ageStart.addDays (-1)) = 16 ∧
    minimumAge .englandAndWales ageStart = 18 ∧
    minimumAge .scotland ageStart = 16 ∧ minimumAge .northernIreland ageStart = 16 ∧
    priorScheduleEffect (ageStart.addDays (-1)) false true false = .noticesAndScheduleVoid ∧
    priorScheduleEffect (ageStart.addDays (-1)) false true true = .noticesValidSigningDeferred ∧
    priorScheduleEffect (ageStart.addDays (-1)) true true false = .outsideAgeTransition := by decide +kernel
'''


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    sources = OfficialSources(CACHE / "official", offline=True)
    eligibility, age, judgment = notice_and_eligibility(sources), minimum_age(sources), declaration(sources)
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "CivilPartnershipCases.lean"
    proof.write_text(proof_source(eligibility, age, judgment), encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    result = {"as_of": str(AS_OF), "eligibility": eligibility, "minimum_age": age, "declaration": judgment,
              "model": {"file": str(MODEL), "sha256": digest(MODEL)}, "proof": {"file": proof.name, "sha256": digest(proof)}}
    require(args.expect is None or result == json.loads(args.expect.read_bytes()), "Civil partnership source receipt differs")
    json_file(args.output / "civil-partnership-sources.json", result)
    print("Checked the three jurisdictional starts, Scottish recognition and England and Wales minimum-age transitions")


if __name__ == "__main__":
    main()
