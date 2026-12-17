"""Verify reviewed commencement and application regimes in the 2019 primary cohort."""

import argparse
import json
import re
import subprocess
from dataclasses import asdict
from datetime import date, timedelta
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import enabling_sources
from .instrument_date_audit import official_evidence, verified_making_day
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked, reference
from .primary_commencement import AS_OF, read_assent
from .primary_lifecycle import SourceRule
from .primary_scope import printed_date
from .provision_assessment import Authority, pinned
from .provision_commencement import day_term
from .recovered_appointments import provisions, require
from .sources import CACHE, OfficialSources

OMBUDSMAN, OMBUDSMAN_ORDER = "anaw/2019/3", "wsi/2019/1096"
INTERPRETATION, INTERPRETATION_ORDER = "anaw/2019/4", "wsi/2019/1333"
SCOTLAND = "asp/2019/16"
NI_EXECUTIVE, EXTENSION = "ukpga/2019/22", "uksi/2019/1364"
EXECUTIVE_REPORT = CACHE / "primary-cohorts/2019/executive-formation/OctoberReport.pdf"
EXECUTIVE_REPORT_URL = "https://assets.publishing.service.gov.uk/government/uploads/system/uploads/attachment_data/file/841607/FINAL_EF_Act_Report.pdf"
OUTPUT = Path("results/2026-12-11/primary-2019")
MODELS = tuple(Path("UKLaw/Legislation") / f"{name}.lean" for name in (
    "WelshOmbudsman", "WelshInterpretationCommencement", "ScottishEqualProtection",
    "NorthernIrelandExecutiveFormation2019",
))


def scope_rule(owner, clause, day, subjects, quality, capture, basis):
    authority = Authority(clause, day, tuple(f"{owner}/{root}" for root in subjects), (), None, quality)
    return SourceRule(authority, basis, capture.url), reference(capture)


def unchanged_clauses(original, dated, owner, tests):
    old, current = checked(original, owner, tests), checked(dated, owner, tests)
    require(old == current, f"Review the change to {owner}'s conditions")
    return old


def appointment(sources, owner, item, power, clause, clauses, welsh_clause, order_sources, controls):
    order = pinned(sources, order_sources[item])
    preamble, acts = enabling_sources(order)
    require(acts == [owner] and power in preamble, f"The appointment power differs at {item}")
    control = controls[item]
    require(not complete_changes(sources, control), f"Review the changes to {item}")
    words = checked(order, item, clauses)
    day, = printed_date(words[clause])
    welsh = sources.document(item, "made/welsh")
    welsh_words = checked(welsh, item, {clause: welsh_clause})
    return order, day, {"order": reference(order), "control": control, "clauses": words, "preamble": preamble,
                        "welsh_order": {**reference(welsh), "clauses": welsh_words}}


def verify_appointment_feed(sources, item, captures, clause, day, quality, targets):
    rows = [r for r in complete_changes(sources, captures) if r["affecting_act"] == item and r["type"] == "coming into force"]
    require(rows and all(r["affecting_label"] == clause and [(s["day"], s["qualification"]) for s in r["stages"]] == [(day, quality)]
                         for r in rows), f"The appointment records differ at {item}")
    require(targets <= {r["affected_label"] for r in rows}, f"A material appointment is missing at {item}")
    return len(rows)


def ombudsman(sources, original, dated, feed, order_sources, controls, index):
    tests = {
        "section/3/4": ("requirements of section 8(1)", "section 9(1)(b), (c) or (d) are not met"),
        "section/3/4/b": ("thinks it reasonable",),
        "section/4/1": ("whether a complaint has been duly made or referred to the Ombudsman or not",),
        "section/4/2/a": ("regard to the public interest",),
        "section/4/2/b/i": ("systemic maladministration",),
        "section/4/2/b/ii": ("section 15(2)", "systemic injustice", "professional judgement"),
        "section/4/2/c": ("consult such persons as the Ombudsman considers appropriate",),
        "section/4/2/d": ("regard to the criteria for own initiative investigations published under section 5",),
        "section/5/3": ("before the end of the 40 day period", "must not publish"),
        "section/5/4": ("must publish the criteria in the form of the draft",),
        "section/5/5/b": ("does not include any time", "dissolved or is in recess for more than four days"),
        "section/5/9": ("come into force when they are published",),
        "section/8/1/c": ("before the end of the period of one year starting on the day", "first had notice"),
        "section/9/1/b": ("made to the listed authority before the end of the period of one year", "first had notice"),
        "section/9/1/d": ("referred to the Ombudsman before the end of the period of one year", "made to the listed authority"),
        "section/13/1": ("may not investigate a matter under section 3 if the person aggrieved has or had",),
        "section/13/2": ("not reasonable to expect the person to resort",),
        "section/13/3/a": ("has been brought to the attention of the listed authority",),
        "section/13/3/b": ("reasonable opportunity to investigate and respond",),
        "section/13/4": ("reasonable in the particular circumstances", "requirements of that subsection have not been met"),
        "section/74/1": ("commenced an investigation into a matter before", "sections 3, 4, 43 and 44", "or the matter has not been resolved"),
        "section/74/2": ("continues to apply for the purposes of the investigation",),
        "section/75/2/b/i": ("paragraphs 9(4) and 11(4) of Schedule 1",),
        "section/75/2/b/ii": ("Schedule 4 to the 2005 Act",),
        "section/75/2/b/iii": ("Schedule 6 to the 2005 Act",),
        "section/75/2/b/iv": ("revoke any subordinate legislation", "made under the 2005 Act"),
        "section/77/1": ("The preceding provisions of this Act, and the Schedules to this Act", "Welsh Ministers by regulations"),
        "section/77/2": ("This section and sections 78 to 82", "on the day this Act receives Royal Assent"),
    }
    passages = unchanged_clauses(original, dated, OMBUDSMAN, tests)
    order, day, appointment_receipt = appointment(
        sources, OMBUDSMAN, OMBUDSMAN_ORDER, "section 77(1)", "regulation/2",
        {"regulation/2": ("The remaining provisions of the Act come into force",)},
        ("gweddill darpariaethau’r Ddeddf", "23 Gorffennaf 2019"), order_sources, controls,
    )
    targets = {"s. 3", "s. 4", "s. 43", "s. 44", "s. 74", "s. 75"}
    matches = verify_appointment_feed(sources, OMBUDSMAN_ORDER, feed, "reg. 2", day, "whole", targets)
    sections = tuple(f"section/{n}" for n in range(1, 77))
    parts = tuple(f"part/{n}" for n in range(1, 7))
    schedules = tuple(f"schedule/{n}" for n in range(1, 6))
    require(tuple(index.parts["part/7"][-7:]) == tuple(f"section/{n}" for n in range(76, 83))
            and all(set(index.parts[part]) <= set(sections) for part in parts)
            and {*sections, *parts, *schedules} <= set(index.paths), "The Ombudsman statutory divisions differ")
    rule = scope_rule(OMBUDSMAN, f"{OMBUDSMAN_ORDER}/regulation/2", day, (*parts, *sections, *schedules), "whole",
                      order, "remainderExcludingSixAssentSections")
    return [rule], {"assent": read_assent(original), "general_day": day, "date_records": matches,
                    "operative_clauses": passages, "appointment": appointment_receipt}


def interpretation(sources, original, dated, feed, order_sources, controls, index):
    passages = unchanged_clauses(original, dated, INTERPRETATION, {
        "section/44/1": ("on the day after the day on which this Act receives Royal Assent",),
        "section/44/1/b": ("section 6(2) and (3)",),
        "section/44/1/c": ("Part 2, so far as they apply to this Act",),
        "section/44/2": ("So far as it is not brought into force by subsection (1)", "day appointed by an order"),
    })
    original_application = checked(original, INTERPRETATION, {
        "section/3/1/a": ("this Act",), "section/3/1/b": ("the day on which this Part comes fully into force",),
    })
    dated_application = checked(dated, INTERPRETATION, {
        "section/3/1/a": ("this Act",),
        "section/3/1/b": ("on or after 1 January 2020",), "section/3/1/c": ("on or after 1 January 2020",),
    })
    order, day, appointment_receipt = appointment(
        sources, INTERPRETATION, INTERPRETATION_ORDER, "sections 38 and 44(2)", "article/2",
        {"article/1/2": ("the day after the day on which it is made",),
         "article/2": ("Part 2", "for all remaining purposes"),
         "article/3/a": ("the day on which this Part comes fully into force", "1 January 2020"),
         "article/3/b": ("that day", "1 January 2020")},
        ("Rhan 2", "at bob diben sy’n weddill", "1 Ionawr 2020"), order_sources, controls,
    )
    _, anchors = official_evidence(sources, {order.url: order.digest}, AS_OF)
    made, basis = verified_making_day(anchors[INTERPRETATION_ORDER], AS_OF)
    require(made is not None, f"The interpretation order making date is unresolved: {basis}")
    matches = verify_appointment_feed(sources, INTERPRETATION_ORDER, feed, "art. 2", day, "remainder", {"s. 3", "s. 37"})
    require(index.parts["part/2"] == tuple(f"section/{n}" for n in range(3, 38))
            and index.schedule_references["schedule/1"] == "(Introduced by section 6)", "The Part 2 addresses differ")
    rule = scope_rule(INTERPRETATION, f"{INTERPRETATION_ORDER}/article/2", day,
                      ("part/2", *index.parts["part/2"], "schedule/1"), "remainder", order, "remainingPurposesForPart2")
    assent = read_assent(original)
    return [rule], {"assent": assent, "early_day": (date.fromisoformat(assent["day"]) + timedelta(days=1)).isoformat(),
                    "full_day": day, "order_effective_day": (made + timedelta(days=1)).isoformat(), "date_records": matches,
                    "original_application": original_application, "dated_application": dated_application,
                    "operative_clauses": passages, "appointment": appointment_receipt}


def scotland(sources, original, dated, feed, order_sources, controls, index):
    passages = unchanged_clauses(original, dated, SCOTLAND, {
        "section/1/1": ("rule of law", "ceases to have effect"),
        "section/1/2": ("Section 51", "Criminal Justice (Scotland) Act 2003 is repealed"),
        "section/3/1": ("does not apply to anything done before the day on which that section comes into force",),
        "section/3/2": ("proceedings ongoing on, or brought on or after", "committed before that day"),
        "section/4/1": ("sections 2, 3(3) and (4) and 5", "the day after Royal Assent"),
        "section/4/2": ("other provisions", "expiry of the period of 12 months beginning with the day of Royal Assent"),
    })
    require(not complete_changes(sources, feed), "Review later effects on the Scottish equal protection Act")
    assent = read_assent(original)
    day = date.fromisoformat(assent["day"])
    after_year = day.replace(year=day.year + 1).isoformat()
    roots = ("section/1", "section/3/1", "section/3/2")
    require(set(roots) <= set(index.paths), "The Scottish commencement subjects differ")
    rule = scope_rule(SCOTLAND, f"{SCOTLAND}/section/4/2", after_year, roots, "whole", original, "expiryOfYearFromAssent")
    return [rule], {"assent": assent, "early_day": (day + timedelta(days=1)).isoformat(), "remaining_day": after_year,
                    "operative_clauses": passages}


def executive_formation(sources, original, dated, feed, order_sources, controls, index):
    conditions = unchanged_clauses(original, dated, NI_EXECUTIVE, {
        "section/13/2": ("Section 9 extends to Northern Ireland only",),
        "section/13/3": ("Except as mentioned in subsection (4)", "the day on which it is passed"),
        "section/13/4": ("Sections 8 to 12", "unless an Executive in Northern Ireland is formed on or before",),
        "section/13/5": ("offices of the First Minister, deputy First Minister and the Northern Ireland Ministers are all filled",),
    })
    text = conditions["section/13/4"]
    start, = printed_date(text.partition("unless")[0])
    cutoff, = printed_date(text.partition("unless")[2])
    body = subprocess.run(["pdftotext", "-f", "6", "-l", "6", str(EXECUTIVE_REPORT), "-"],
                          capture_output=True, check=True).stdout.decode()
    reported = re.search(r"not possible to restore the Executive before the deadline of ([0-9]+ [A-Za-z]+ [0-9]{4})", plain(body))
    require(reported is not None and printed_date(reported[1]) == (cutoff,), "Review the reported Executive formation result")
    extension = sources.document(EXTENSION, "made")
    limit = checked(extension, EXTENSION, {"regulation/2": (
        "Northern Ireland (Executive Formation and Exercise of Functions) Act 2018", "13 January 2020",
    )})
    targets = tuple(f"section/{n}" for n in range(8, 13))
    ordinary = ("section/1", "section/2", "section/3", "section/4", "section/5", "section/6", "section/7", "section/13")
    require(set(targets + ordinary) <= set(index.paths), "The Executive Formation commencement subjects differ")
    assent = read_assent(original)
    rules = [scope_rule(NI_EXECUTIVE, f"{NI_EXECUTIVE}/section/13/3", assent["day"], ordinary, "whole", original,
                        "assentExceptConditionalSections"),
             scope_rule(NI_EXECUTIVE, f"{NI_EXECUTIVE}/section/13/4", start, targets, "whole", original,
                        "executiveNotFormedByCutoff")]
    return rules, {"assent": assent, "cutoff": cutoff, "start": start, "formed_by_cutoff": False,
                   "operative_clauses": conditions, "appointment_period_extension": {**reference(extension), "clauses": limit},
                   "official_report": {"file": EXECUTIVE_REPORT.name, "url": EXECUTIVE_REPORT_URL, "page": 6,
                                       "sha256": digest(EXECUTIVE_REPORT)}}


REVIEWS = {OMBUDSMAN: ombudsman, INTERPRETATION: interpretation, SCOTLAND: scotland, NI_EXECUTIVE: executive_formation}


def reviewed_scope(sources, owner, original, dated, feed, order_sources, controls, index):
    rules, evidence = REVIEWS[owner](sources, original, dated, feed, order_sources, controls, index)
    result = {"original": reference(original), "dated": reference(dated), "sources": evidence,
              "rules": [{"rule": asdict(rule), "source": source} for rule, source in rules]}
    return rules, json.loads(json.dumps(result))


def proof_source(checked_acts):
    o, w, s = (checked_acts[a]["sources"] for a in (OMBUDSMAN, INTERPRETATION, SCOTLAND))
    executive = checked_acts[NI_EXECUTIVE]["sources"]
    return f'''import UKLaw.Legislation.WelshOmbudsman
import UKLaw.Legislation.WelshInterpretationCommencement
import UKLaw.Legislation.ScottishEqualProtection
import UKLaw.Legislation.NorthernIrelandExecutiveFormation2019

open Std.Time UKLaw

section Ombudsman
open WelshOmbudsman
private def transition : PlainDate := {day_term(o["general_day"])}

example : sectionStart 76 = some transition ∧
    sectionStart 77 = some {day_term(o["assent"]["day"])} ∧ sectionStart 82 = some assentDay := by decide +kernel

example : previousActSurvivesForInvestigation (transition.addDays (-1)) .established .ruledOut = .established ∧
    previousActSurvivesForInvestigation (transition.addDays (-1)) .established .established = .ruledOut ∧
    previousActSurvivesForInvestigation transition .ruledOut .ruledOut = .ruledOut ∧
    exceptedFromRepeal .subordinateLegislationMadeUnderPreviousAct = true := by decide +kernel

example : directComplaintOnTime transition (transition.addMonthsClip 12 |>.addDays (-1)) = true ∧
    directComplaintOnTime transition (transition.addMonthsClip 12) = false ∧
    referredComplaintOnTime transition (transition.addMonthsClip 11) (transition.addMonthsClip 22) = true ∧
    referredComplaintOnTime transition (transition.addMonthsClip 12) (transition.addMonthsClip 13) = false := by decide +kernel

example : proceduralRequirementsAllow .ruledOut .established = .established ∧
    section13Allows .established .ruledOut .established .established .ruledOut = .ruledOut ∧
    section13Allows .established .established .ruledOut .ruledOut .established = .established ∧
    mustPublishDraftCriteria 39 .ruledOut = .ruledOut ∧
    mustPublishDraftCriteria 40 .established = .ruledOut ∧
    mustPublishDraftCriteria 40 .ruledOut = .established := by decide +kernel

private def professionalCase : OwnInitiativeFacts :=
  ⟨.established, .established, .ruledOut, .established, .established, .established, .established⟩

example : ownInitiativeConditions professionalCase = .established ∧
    ownInitiativeConditions {{ professionalCase with professionalMeritsWithinSection15 := .ruledOut }} = .ruledOut ∧
    ownInitiativeConditions {{ professionalCase with appropriateConsultationCompleted := .unverified }} = .unverified := by decide +kernel
end Ombudsman

section WelshInterpretation
open WelshInterpretationCommencement
private def early : PlainDate := {day_term(w["early_day"])}
private def full : PlainDate := {day_term(w["full_day"])}

example : commencement .part1Or3Or4 = early ∧ commencement .definitionAmendmentPowers = early ∧
    commencement .part2ApplicationToThisAct = early ∧ commencement .otherPart2Application = full ∧
    appliesToOtherWelshLegislation (full.addDays (-1)) = false ∧ appliesToOtherWelshLegislation full = true := by decide +kernel
end WelshInterpretation

section Scotland
open ScottishEqualProtection
private def change : PlainDate := {day_term(s["remaining_day"])}

example : preparatoryStart = {day_term(s["early_day"])} ∧ remainingStart = change ∧
    abolitionApplies change = true ∧ priorLawSaved (change.addDays (-1)) .established = .established ∧
    priorLawSaved change .established = .ruledOut := by decide +kernel
end Scotland

section NorthernIreland
open NorthernIrelandExecutiveFormation2019

example : cutoff = {day_term(executive["cutoff"])} ∧
    specialSectionsStart .ruledOut = .established {day_term(executive["start"])} ∧
    specialSectionsStart .established = .outsideRule ∧
    specialSectionsStart .unverified = .needsEvidence .applicableRegime := by decide +kernel
end NorthernIreland
'''


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=OUTPUT / "source-capture.json")
    parser.add_argument("--order-changes", type=Path, default=OUTPUT / "order-changes.json")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    capture = json.loads(args.capture.read_bytes())
    controls = json.loads(args.order_changes.read_bytes())["orders"]
    sources = OfficialSources(CACHE / "official", offline=True)
    results = {}
    for owner in REVIEWS:
        subject = capture["acts"][owner]
        original, dated = (pinned(sources, subject[k]) for k in ("original", "dated"))
        _, results[owner] = reviewed_scope(sources, owner, original, dated, subject["effects"], capture["orders"],
                                          controls, provisions(original))
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "CommencementAndSavings.lean"
    proof.write_text(proof_source(results), encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    result = {"as_of": str(AS_OF), "reviewed_2019": results,
              "models": {str(model): digest(model) for model in MODELS},
              "proof": {"file": proof.name, "sha256": digest(proof)}}
    require(args.expect is None or result == json.loads(args.expect.read_bytes()), "The 2019 commencement receipt differs")
    json_file(args.output / "reviewed-commencement-sources.json", result)
    print("Checked the Welsh Ombudsman, Welsh interpretation, Scottish equal protection and Northern Ireland Executive formation rules")


if __name__ == "__main__":
    main()
