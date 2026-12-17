"""Check commencement and transitional authorities for the Sentencing Code."""

import argparse
import json
import re
import subprocess
from dataclasses import asdict
from datetime import timedelta
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import enabling_sources
from .instrument_date_audit import official_evidence, verified_making_day
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked, reference
from .primary_commencement import AS_OF
from .primary_lifecycle import SourceRule
from .primary_scope import printed_date
from .provision_assessment import Authority, pinned
from .provision_commencement import day_term
from .recovered_appointments import provisions, require
from .sources import CACHE, OfficialSources

ACT, ORDER, PRE_CONSOLIDATION = "ukpga/2020/17", "uksi/2020/1236", "ukpga/2020/9"
EU_ORDER, LIMIT_ORDER, REMOVAL, REMOVAL_ORDER = "uksi/2020/1520", "uksi/2022/500", "ukpga/2022/35", "uksi/2022/816"
OUTPUT = Path("results/2026-12-11/primary-2020")
MODEL = Path("UKLaw/Legislation/SentencingCommencement.lean")
JUDGMENT = CACHE / "primary-cohorts/2020/sentencing/R-v-Jex.pdf"
JUDGMENT_URL = "https://www.judiciary.uk/wp-content/uploads/2022/07/R-v-Jex-Ors-2021-EWCA-Crim-1708.pdf"


def ordinary_commencement(sources, original, dated, feed, order, control, index):
    original_words = checked(original, ACT, {
        "section/416/1": ("This Act comes into force on a date specified by the Secretary of State by regulations",),
        "section/416/4/a": ("section 417 (commencement of amendments of the Code",),
        "section/416/4/b": ("section 418 (commencement of certain amendments of the Armed Forces Act 2006)",),
        "section/416/4/c": ("subsection (5)",),
        "section/416/4/d": ("subsection (9) (commencement of repeal postponed",),
        "section/416/5/a": ("come into force before that date",),
        "section/416/5/b": ("bring a provision into force before that date",),
        "section/416/6": ("has effect in accordance with Part 7 of that Schedule",),
        "section/416/7": ("has effect only where the person is convicted of the offence on or after",),
        "section/416/8": ("subsection (7) does not apply",),
        "section/416/9": ("The repeal in Schedule 28", "comes into force at the same time", "section 6(1)"),
        "section/417/1": ("Schedule 22 comes into force in accordance with regulations",),
        "section/418/1": ("Schedule 26 (further amendments of the Armed Forces Act 2006) comes into force as follows",),
    })
    preamble, enabling = enabling_sources(order)
    require(ACT in enabling and "section 416(1) of the Sentencing Act 2020" in preamble,
            "The instrument's enabling power differs")
    appointment = checked(order, ORDER, {
        "regulation/1": ("come into force on 1st December 2020",),
        "regulation/2": ("date specified for the purposes of section 416(1)",),
        "regulation/4/1": ("section 2", "1 December 2020"),
        "regulation/4/5/a": ("a date specified by the Secretary of State by regulations", "1 December 2020"),
        "regulation/4/6/b": ("omit", "or, if later, on the commencement date"),
    })
    day, = printed_date(appointment["regulation/2"])
    require(printed_date(appointment["regulation/1"]) == (day,),
            "The regulation and Act dates differ")
    require(not complete_changes(sources, control), "Review later effects on the general commencement instrument")
    revised_words = checked(dated, ACT, {
        "section/416/1": ("This Act comes into force on 1 December 2020",),
        "section/417/9": ("comes into force on IP completion day",),
    })
    for path in ("section/416/4/a", "section/416/4/b", "section/416/4/c", "section/416/4/d", "section/416/9"):
        require(checked(dated, ACT, {path: (original_words[path],)})[path] == original_words[path],
                f"The commencement exception changed at {path}")
    records = complete_changes(sources, feed)
    relevant = [row for row in records if row["affecting_act"] == ORDER and row["type"] == "coming into force"]
    require(relevant and all(row["affecting_label"] == "reg. 2" and [s["day"] for s in row["stages"]] == [day]
                             for row in relevant), "The general appointment differs from the effects feed")
    qualified = [row["affected_label"] for row in relevant if row["stages"][0]["qualification"] == "qualified"]
    require(qualified == ["Sch. 28"], "Review the scope of the qualified commencement records")
    rejected = ("schedule/22", "schedule/26", "schedule/28")
    require(set(rejected) <= set(index.paths), "The deferred schedules are absent from the source")
    # Schedule 28 contains a qualified start. Keep its individual repeal
    # entries out of the general date until their separate scope is reviewed.
    authority = Authority(f"{ORDER}/regulation/2", day, (ACT,), tuple(f"{ACT}/{path}" for path in rejected), None, "whole")
    rule = SourceRule(authority, "generalAppointmentWithStatutoryExceptions", order.url)
    return rule, {"original": reference(original), "dated": reference(dated), "instrument": reference(order),
                  "instrument_changes": control, "general_day": day, "rule": asdict(rule), "enabling_preamble": preamble,
                  "original_passages": original_words, "dated_passages": revised_words, "appointment": appointment,
                  "feed_records": len(relevant), "qualified_feed_targets": qualified}


def code_application(dated, predecessor):
    application = checked(dated, ACT, {
        "section/1/1": ("Parts 2 to 13 of this Act", "Sentencing Code"),
        "section/2/1": ("convicted of an offence before 1 December 2020",),
        "section/2/2": ("any provision that corresponds to a provision of the Sentencing Code continues",),
        "section/2/2/a": ("convicted before that date",),
        "section/2/2/b": ("in relation to a sentence passed for an offence", "convicted before that date"),
        "section/2/3": ("required to treat the person as just convicted", "subsection (2) no longer applies"),
        "section/20/1/d": ("paragraph 11(2) of Schedule 16", "operational period of suspended sentence order"),
        "schedule/27/paragraph/1": ("does not affect the continuity of the law",),
    })
    require("Criminal Justice Act 2003" not in application["section/20/1/d"], "Review the Jex construction of section 20(1)(d)")
    clean_sweep = checked(predecessor, PRE_CONSOLIDATION, {
        "section/1/2": ("convicted of an offence on or after the consolidation date",),
        "section/1/3": ("as if the transition time had instead fallen before the trigger event occurred",),
        "section/1/3/a": ("depends on the time at which a particular trigger event occurred",),
        "section/1/3/b": ("transition time fell after the trigger event",),
        "section/1/4": ("does not operate so far as it would increase",),
        "section/1/4/a": ("maximum term of imprisonment or detention",),
        "section/1/4/b": ("maximum fine",),
        "section/1/5/a": ("Schedule 1 (exceptions)",),
        "section/1/5/b": ("provision made by regulations made by the Secretary of State",),
        "section/5/3/a": ("come into force immediately before the consolidation date",),
    })
    body = subprocess.run(["pdftotext", "-layout", str(JUDGMENT), "-"], capture_output=True, check=True).stdout.decode()
    wording = plain(re.sub(r"Judgment Approved by the court for handing down\.\s*R v\. Jex\s*R v\. Johnson\s*R v\. Archer", "", body))
    anchors = ("EWCA Crim 1708", "the SSO was imposed prior to 1 December 2020",
               "The convictions for all the new offences occurred after 1 December 2020",
               "the reference to 11(2) of Schedule 16 in section 20(1)(d) should be read as including a reference to paragraph 11(2) of Schedule 12",
               "the omission of a reference to the 2003 Act in section 20(1)(d) of the Code was a clear drafting error",
               "the committal which occurred was lawful")
    require(all(anchor in wording for anchor in anchors), "The Court of Appeal's construction differs")
    return {"act_passages": application, "pre_consolidation": {**reference(predecessor), "passages": clean_sweep},
            "judgment": {"url": JUDGMENT_URL, "file": JUDGMENT.name, "sha256": digest(JUDGMENT),
                         "neutral_citation": "[2021] EWCA Crim 1708", "paragraphs": [6, 25, 26, 27, 28, 36, 38, 39],
                         "existing_order_conviction_before_cutoff": True, "new_convictions_after_cutoff": True}}


def deferred_amendments(sources, capture, records):
    def captured(act, key):
        return pinned(sources, capture["acts"][act][key])

    withdrawal = captured("ukpga/2020/1", "dated")
    definitions = checked(withdrawal, "ukpga/2020/1", {
        "section/39/1": ("31 December 2020 at 11.00 p.m",),
    })
    eu_order = sources.document(EU_ORDER, "made")
    eu_passages = checked(eu_order, EU_ORDER, {
        "regulation/1/1": ("immediately before IP completion day",),
        "regulation/5/1": ("Schedule 22 to the Sentencing Act 2020",),
    })
    mislabeled = [row for row in records if row["affecting_act"] == EU_ORDER and "renumbered as Sch. 2 para." in row["type"]]
    targets = {int(re.search(r"para\. (\d+)", row["affected_label"])[1]) for row in mislabeled}
    require(len(mislabeled) == 4 and targets == {87, 88, 89, 92}, "Review the renumbering feed labels")
    for row in mislabeled:
        paragraph = int(re.search(r"para\. (\d+)", row["affected_label"])[1])
        subclause = re.fullmatch(r"reg\. 5\((\d+)\)\(a\)", row["affecting_label"])[1]
        path = f"regulation/5/{subclause}"
        eu_passages.update(checked(eu_order, EU_ORDER, {
            path: (f"In paragraph {paragraph}",), f"{path}/a": ("the existing provision becomes sub-paragraph (1)",),
        }))
    limited = pinned(sources, capture["orders"][LIMIT_ORDER])
    limited_clause = checked(limited, LIMIT_ORDER, {
        "regulation/4": ("Paragraph 24 of Schedule 22", "only for the purposes of offences which are triable either way"),
    })
    repeal, repeal_order = sources.document(REMOVAL, "enacted"), sources.document(REMOVAL_ORDER, "made")
    omission = checked(repeal, REMOVAL, {"schedule/2/paragraph/21/a": ("omit paragraph 24",)})
    omission_start = checked(repeal_order, REMOVAL_ORDER, {
        "regulation/3": ("the day after the day on which these Regulations are made",),
        "regulation/3/d": ("paragraphs 16 to 21 of Schedule 2",),
    })
    appointed, = printed_date(limited_clause["regulation/4"])
    _, anchors = official_evidence(sources, {repeal_order.url: repeal_order.digest}, AS_OF)
    made, making_basis = verified_making_day(anchors[REMOVAL_ORDER], AS_OF)
    require(made is not None, f"The removal instrument's making date is unresolved: {making_basis}")
    omitted = (made + timedelta(days=1)).isoformat()
    return {"ip_completion": {**reference(withdrawal), "definition": definitions, "day": "2020-12-31", "hour": 23},
            "pre_start_amendments": {**reference(eu_order), "passages": eu_passages,
                                     "feed_label_discrepancies": [
                                         {f: row[f] for f in ("affected_label", "affected_path", "type", "affecting_label")}
                                         for row in mislabeled]},
            "paragraph_24": {"limited_appointment": {**reference(limited), "passages": limited_clause, "day": appointed},
                             "removal": {**reference(repeal), "passages": omission},
                             "removal_start": {**reference(repeal_order), "passages": omission_start,
                                               "made": made.isoformat(), "making_day_basis": making_basis, "day": omitted}}}


def proof_source(result):
    ordinary = day_term(result["ordinary"]["general_day"])
    deferred = result["deferred"]
    ip_day = day_term(deferred["ip_completion"]["day"])
    hour = deferred["ip_completion"]["hour"]
    limit_start = day_term(deferred["paragraph_24"]["limited_appointment"]["day"])
    limit_end = day_term(deferred["paragraph_24"]["removal_start"]["day"])
    return f'''import UKLaw.Legislation.SentencingCommencement

open Std.Time UKLaw UKLaw.SentencingCommencement

private def ordinaryDay : PlainDate := {ordinary}
private def ipCompletion : CivilInstant := ⟨{ip_day}, {hour} * 60 * 60⟩
private def limitStart : PlainDate := {limit_start}
private def limitEnd : PlainDate := {limit_end}

example : commencement .ordinary = some (.beginningOfDay ordinaryDay) ∧
    commencement .withdrawalAmendments = some ipCompletion ∧
    commencement .otherSchedule22Amendments = none ∧ commencement .schedule26Amendments = none ∧
    commencement .postponedSchedule28Repeal = none := by decide +kernel

example : regimeForConviction ordinaryDay = .sentencingCode ∧
    regimeForConviction (ordinaryDay.addDays (-1)) = .correspondingPriorLaw := by decide +kernel

private def preConsolidation : PreConsolidationCase :=
  ⟨ordinaryDay, .beginningOfDay (ordinaryDay.addDays (-2)), .beginningOfDay (ordinaryDay.addDays (-1)),
    .established, .established, .ruledOut, .ruledOut, .ruledOut⟩

example : readsTransitionBeforeTrigger preConsolidation = .established ∧
    readsTransitionBeforeTrigger {{ preConsolidation with wouldIncreaseMaximumFine := .established }} = .ruledOut ∧
    readsTransitionBeforeTrigger {{ preConsolidation with wouldIncreaseMaximumDetention := .established }} = .ruledOut ∧
    readsTransitionBeforeTrigger {{ preConsolidation with exceptionApplies := .unverified }} = .unverified ∧
    readsTransitionBeforeTrigger {{ preConsolidation with conviction := ordinaryDay.addDays (-1) }} = .ruledOut := by decide +kernel

-- Jex: the conviction underlying the suspended order preceded the cutover.
example : pairedCommittal (ordinaryDay.addDays (-1)) (ordinaryDay.addDays 1) =
    ⟨.criminalJusticeActSchedule12Paragraph11, .sentencingCodeSection20⟩ ∧
    pairedCommittal ordinaryDay (ordinaryDay.addDays (-1)) =
      ⟨.sentencingCodeSchedule16Paragraph11, .powersOfCriminalCourtsSection6⟩ := by decide +kernel

example : schedule22Paragraph24InForce (limitStart.addDays (-1)) .established = .ruledOut ∧
    schedule22Paragraph24InForce limitStart .established = .established ∧
    schedule22Paragraph24InForce limitStart .ruledOut = .ruledOut ∧
    schedule22Paragraph24InForce (limitEnd.addDays (-1)) .established = .established ∧
    schedule22Paragraph24InForce limitEnd .established = .ruledOut := by decide +kernel
'''


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=OUTPUT / "source-capture.json")
    parser.add_argument("--order-changes", type=Path, default=OUTPUT / "order-changes.json")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    capture = json.loads(args.capture.read_bytes())
    orders = json.loads(args.order_changes.read_bytes())["orders"]
    sources = OfficialSources(CACHE / "official", offline=True)
    subject = capture["acts"][ACT]
    original, dated = (pinned(sources, subject[key]) for key in ("original", "dated"))
    order = pinned(sources, capture["orders"][ORDER])
    _, authority = ordinary_commencement(sources, original, dated, subject["effects"], order, orders[ORDER], provisions(original))
    predecessor = pinned(sources, capture["acts"][PRE_CONSOLIDATION]["dated"])
    result = {"as_of": str(AS_OF), "sentencing_2020": authority,
              "application": code_application(dated, predecessor),
              "deferred": deferred_amendments(sources, capture, complete_changes(sources, subject["effects"]))}
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "SentencingCommencementCases.lean"
    proof.write_text(proof_source({"ordinary": authority, "deferred": result["deferred"]}), encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    result.update(proof={"file": proof.name, "sha256": digest(proof)}, model={"file": str(MODEL), "sha256": digest(MODEL)})
    result = json.loads(json.dumps(result))
    require(args.expect is None or result == json.loads(args.expect.read_bytes()), "The sentencing proof receipt differs")
    json_file(args.output / "sentencing-sources.json", result)
    print(f"Verified {authority['feed_records']} general commencement records and the Sentencing Code transition rules")


if __name__ == "__main__":
    main()
