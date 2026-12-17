"""Check four original Finance Act 2013 timing rules against the offline enacted XML."""

import argparse
import json
import re
import subprocess
from pathlib import Path

from .bulk_inputs import digest
from .clml import plain
from .instrument_dates import calendar_day
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import manifest_write
from .primary_commencement import read_assent
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, LEG, OfficialSources

ACT = "ukpga/2013/29"
OUTPUT = Path("results/2026-12-11/primary-2013/finance-timing")
PRIMARY = OUTPUT.parent / "primary-sources.json"
MODULE = "UKLaw.Legislation.FinanceTiming2013"
MODEL = Path(MODULE.replace(".", "/") + ".lean")
PERIODS = Path("UKLaw/Interpretation/Periods.lean")
SCH = "schedule/49/paragraph/8/"
PERIOD_TEXT = "before the end of the period of 9 months beginning immediately after the migration accounting period"
GAAR = {
    "section/215/1": "The general anti-abuse rule has effect in relation to any tax arrangements entered into on or "
                     "after the day on which this Act is passed.",
    "section/215/2": "Where the tax arrangements form part of any other arrangements entered into before that day "
                     "those other arrangements are to be ignored for the purposes of section 207(3), subject to subsection (3).",
    "section/215/3": "Account is to be taken of those other arrangements for the purposes of section 207(3) if, "
                     "as a result, the tax arrangements would not be abusive.",
}
PASSAGES = {
    "section/38/1": ("In Chapter 8 of Part 22 of CTA 2010 (exemptions), after section 987 insert",),
    "section/38/2": ("The amendment made by this section is treated as having come into force on",),
    "section/181/1": ("For the table in Schedule 1 to TPDA 1979 substitute",),
    "section/181/2": ("The amendment made by this section is treated as having come into force at",),
    "section/206/3": ("The general anti-abuse rule applies to the following taxes",),
    **{f"section/206/3/{letter}": (tax,) for letter, tax in zip("abcdefg", [
        "income tax", "corporation tax", "capital gains tax", "petroleum revenue tax", "inheritance tax",
        "stamp duty land tax", "annual tax on enveloped dwellings",
    ], strict=True)},
    "section/207/1": ("the obtaining of a tax advantage was the main purpose, or one of the main purposes",),
    "section/207/2": ("cannot reasonably be regarded as a reasonable course of action",),
    "section/207/3": ("Where the tax arrangements form part of any other arrangements regard must also be had",),
    **{key: (text,) for key, text in GAAR.items()},
    "section/229": ("Schedule 49 contains provision for", "deferring the payment by a company of certain corporation tax"),
    "schedule/49/paragraph/6": ("After Schedule 3ZA insert",),
    SCH + "1": ("The amendments made by this Schedule are treated as having come into force",),
    SCH + "2": ("the first day after the period",),
    SCH + "3": ("paragraphs 1(4) and 4(3) of Schedule 3ZB to TMA 1970",),
}


def timing_terms(text):
    police = text["section/38/2"]
    require(re.fullmatch(r"The amendment made by this section is treated as having come into force on \d+ \w+ \d{4}, "
                         r"but, in relation to any time before \d+ \w+ \d{4}, section 987A of CTA 2010 has effect "
                         r"as if paragraph \(a\) were omitted\.", police), "Different transitional exemption")
    start, both = printed_date(police)
    instant = re.fullmatch(r"The amendment made by this section is treated as having come into force at "
                           r"(\d{1,2}) pm on (\d+ \w+ \d{4})\.", text["section/181/2"])
    require(instant and int(instant[1]) == 6 and calendar_day(instant[2]), "Different tobacco duty instant")
    require(all(text[p] == wording for p, wording in GAAR.items()), "Review GAAR temporal context")
    deemed = re.fullmatch(r"The amendments made by this Schedule are treated as having come into force on "
                          r"(\d+ \w+ \d{4}) in relation to an accounting period if the relevant day, in relation "
                          r"to that period, falls on or after \1\.", text[SCH + "1"])
    interval = re.fullmatch(r"In sub-paragraph \(1\) “the relevant day”, in relation to an accounting period, means "
                            r"the first day after the period of (\d+) months beginning immediately after the accounting period\.",
                            text[SCH + "2"])
    require(deemed and calendar_day(deemed[1]) and interval and interval[1] == "9", "Different relevant day rule")
    substitution = re.fullmatch(r"But if the relevant day falls between (\d+ \w+ \d{4}) and (\d+ \w+ \d{4}) "
                                r"\(inclusive\), paragraphs 1\(4\) and 4\(3\) of Schedule 3ZB to TMA 1970 "
                                r"\(inserted by this Schedule\) have effect as if, in each case, for “" + PERIOD_TEXT +
                                r"” there were substituted “on or before \2”\.", text[SCH + "3"])
    require(substitution and substitution[1] == deemed[1] and calendar_day(substitution[2]),
            "Different deadline substitution or coverage")
    return {"policeStart": start, "paragraphAStart": both,
            "tobaccoDay": calendar_day(instant[2]), "tobaccoSecond": (int(instant[1]) + 12) * 3600,
            "deemedDay": calendar_day(deemed[1]), "substitutedLastDay": calendar_day(substitution[2]),
            "months": int(interval[1])}


def inserted(root):
    def block(label):
        provision, = root.findall(f".//{LEG}P1[@id='{label}']")
        amendment, = provision.iter(LEG + "BlockAmendment")
        return amendment

    police = plain(" ".join(block("section-38").itertext()))
    require("987A The following are not liable to corporation tax" in police
            and "a a chief constable of a police force maintained under section 2 of the Police Act 1996" in police
            and "b the Commissioner of Police of the Metropolis." in police, "Review the inserted exemption")
    result = {"CTA 2010 s. 987A": police}
    schedule = block("schedule-49-paragraph-6")
    require(plain(" ".join(schedule.itertext())).startswith("SCHEDULE 3ZB Exit charge payment plans"),
            "Review the inserted Schedule")
    for number, sub in [("1", "4"), ("4", "3")]:
        paragraph, = [node for node in schedule.iter(LEG + "P1") if node.findtext(LEG + "Pnumber") == number]
        clause, = [node for node in paragraph.iter(LEG + "P2") if node.findtext(LEG + "Pnumber") == sub]
        text = plain(" ".join(clause.itertext()))
        require(PERIOD_TEXT in text and "application to enter into the exit charge payment plan is made to" in text
                and "the application contains details of all the matters which are required by Part 3" in text,
                "The cited application provision changed")
        result[f"TMA 1970 Sch. 3ZB para. {number}({sub})"] = text
    return result


def evidence():
    doc = OfficialSources(CACHE / "official", offline=True).document(ACT, "enacted")
    require(reference(doc) == json.loads(PRIMARY.read_bytes())["acts"][ACT]["original"],
            "Finance Act 2013 receipt differs from the original cohort")
    assent = read_assent(doc)
    require(assent["printed_dates"] == (assent["day"],), "Missing printed Royal Assent")
    passages = checked(doc, ACT, PASSAGES)
    terms = timing_terms(passages)
    terms["royalAssent"] = assent["day"]
    require(terms["policeStart"] < terms["paragraphAStart"] < terms["deemedDay"] < terms["tobaccoDay"]
            < terms["substitutedLastDay"] < terms["royalAssent"], "Review the sequence of dates")
    return {"source": reference(doc), "passages": passages, "inserted": inserted(doc.root), "terms": terms,
            "scope": "Originally enacted amendment dates, GAAR temporal context and two exit-plan application clauses. "
                     "No later changes, liability, individual assessment or other plan conditions.",
            "model_sha256": digest(MODEL), "periods_sha256": digest(PERIODS)}


def proof_source(result):
    terms = result["terms"]
    dates = ("royalAssent", "policeStart", "paragraphAStart", "deemedDay", "substitutedLastDay")
    facts = " ∧\n    ".join(f"{name} = {day_term(terms[name])}" for name in dates)
    return f"""import {MODULE}

open Std.Time UKLaw {MODULE}

example : {facts} ∧
    tobaccoStart = ⟨{day_term(terms['tobaccoDay'])}, {terms['tobaccoSecond']}⟩ ∧
    months = {terms['months']} := by decide +kernel

example : tobaccoTableAmendment tobaccoStart.day (some 64799) = .ruledOut ∧
    tobaccoTableAmendment tobaccoStart.day (some 64800) = .established ∧
    tobaccoTableAmendment tobaccoStart.day none = .unverified ∧
    tobaccoTableAmendment (tobaccoStart.day.addDays 1) none = .established := by decide +kernel

example : policeVersion (policeStart.addDays (-1)) = .beforeAmendment ∧
    coveredBy987A policeStart (some .commissionerOfPoliceOfTheMetropolis) = .established ∧
    coveredBy987A (paragraphAStart.addDays (-1)) (some .chiefConstableUnderPoliceAct1996Section2) = .ruledOut ∧
    coveredBy987A paragraphAStart (some .chiefConstableUnderPoliceAct1996Section2) = .established ∧
    coveredBy987A paragraphAStart none = .unverified := by decide +kernel

private def earlier := royalAssent.addDays (-1)

example : gaar .established .established (some earlier) .none = .outsideRule ∧
    gaar .established .established (some royalAssent) (.partOf (some earlier) .ruledOut) =
      .established .ignore ∧
    gaar .established .established (some royalAssent) (.partOf (some earlier) .established) =
      .established .consider ∧
    gaar .established .established (some royalAssent) (.partOf (some earlier) .unverified) =
      .established .unresolved ∧
    gaar .established .established (some royalAssent) (.partOf (some royalAssent) .ruledOut) =
      .established .consider := by decide +kernel

example : gaar .unverified .established (some royalAssent) .none = .needsEvidence .subjectMatter ∧
    gaar .established .established none .none = .needsEvidence .subjectMatter ∧
    gaar .established .ruledOut (some royalAssent) .none = .outsideRule ∧
    contextRule (.partOf none .unverified) = .unresolved ∧
    contextRule (.partOf none .established) = .consider ∧
    gaar .established .established (some royalAssent) .unverified = .established .unresolved := by decide +kernel

private def firstEnd : PlainDate := ⟨2012, 3, 10, by decide +kernel⟩
private def juneEnd : PlainDate := ⟨2012, 6, 30, by decide +kernel⟩
private def april : PlainDate := ⟨2013, 4, 1, by decide +kernel⟩

example : treatment (deemedDay.addDays (-1)) = .beforeScope ∧ treatment deemedDay = .substituted ∧
    treatment substitutedLastDay = .substituted ∧ treatment april = .ordinary ∧
    planDates none = .needsEvidence .endingDate := by decide +kernel

example : planDates (some (firstEnd.addDays (-1))) = .outsideRule ∧
    planDates (some firstEnd) = .established ⟨deemedDay, deemedDay, substitutedLastDay⟩ ∧
    planDates (some juneEnd) = .established ⟨deemedDay, april, substitutedLastDay⟩ ∧
    planDates (some (juneEnd.addDays 1)) =
      .established ⟨deemedDay, april.addDays 1, april⟩ ∧
    relevantDay ⟨2012, 5, 30, by decide +kernel⟩ = ⟨2013, 3, 1, by decide +kernel⟩ := by decide +kernel

example : applicationRequirement (some firstEnd) (some substitutedLastDay) .established = .established .established ∧
    applicationRequirement (some firstEnd) (some april) .established = .established .ruledOut ∧
    applicationRequirement (some firstEnd) (some substitutedLastDay) .unverified = .established .unverified ∧
    applicationRequirement (some firstEnd) none .established = .established .unverified := by decide +kernel
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    result = evidence()
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "Checked.lean"
    proof.write_text(proof_source(result), encoding="utf-8")
    subprocess.run(["lake", "build", MODULE], check=True)
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    result["proof_sha256"] = digest(proof)
    require(args.expect is None or result == json.loads(args.expect.read_bytes()), "The Finance Act replay differs")
    manifest_write(args.output / "sources.json", result)
    print("Checked the original timing rules in Finance Act 2013 ss. 38, 181, 215 and Schedule 49 para. 8.")


if __name__ == "__main__":
    main()
