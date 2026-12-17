"""Reconcile Care Act charging, emergency savings and the care-home allowance."""

import argparse
import json
import re
import subprocess
from datetime import date
from pathlib import Path
from urllib.parse import parse_qs, urlsplit

from .bulk_inputs import digest
from .clml import plain
from .collect_effects import collect_feed
from .instrument_dates import DAY, calendar_day
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import manifest_write
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_assessment import publication, raw_effects
from .provision_commencement import day_term, effect_record
from .recovered_appointments import require
from .sources import CACHE, TNA, OfficialSources

OUTPUT = Path("results/2026-12-11/primary-2014/care-charging")
WORK = CACHE / "primary-cohorts/2014/care-charging"
MODEL = Path("UKLaw/Legislation/CareCharging.lean")
CARE_ACT = "ukpga/2014/23"
COVID_ACT = "ukpga/2020/7"
CHARGING_RULES = "uksi/2014/2672"
POUNDS = re.compile(r"£(\d+)\.(\d{2})\b")


def signed_print(year, number, first, last, title):
    path = WORK / f"si-{year}-{number}.pdf"
    content = plain(subprocess.check_output(["pdftotext", "-layout", "-f", str(first), "-l", str(last), str(path), "-"], text=True))
    require(f"{year} No. {number}" in content and title in content, "Unexpected signed instrument identity")
    return {"url": f"{TNA}/uksi/{year}/{number}/pdfs/uksi_{year}{number:04}_en.pdf",
            "sha256": digest(path), "pages": list(range(first, last + 1))}, content


def checked_effects(sources, feed, item):
    size = int(parse_qs(urlsplit(feed["pages"][0]["url"]).query)["results-count"][0])
    require(feed["complete"] and collect_feed(sources, feed["path"], size, atom_and_effect_identity=True) == feed,
            f"The pinned incoming effects differ at {item}")
    rows = [effect_record(element, AS_OF) for *_, element in raw_effects(sources, feed)]
    require(all(row["affected_act"] == item for row in rows), f"An effect targets a different instrument from {item}")
    return rows


def care_act_evidence(sources, feed):
    original = sources.document(CARE_ACT, "enacted")
    passages = checked(original, CARE_ACT, {
        "section/14/1/a": ("may make a charge for meeting needs under sections 18 to 20",),
        "section/14/2": ("is subject to section 15",),
        "section/14/7": ("after deduction of the amount of the charge", "fall below such amount as is specified in regulations"),
        "section/15/1": ("after the commencement of this section exceeds the cap on care costs",),
        "section/15/4": ("is the amount specified as such in regulations",),
        "section/16/1": ("must make regulations under section 15(4)", "by the percentage increase or decrease"),
        "section/17/1": ("having made a determination under section 13(1)", "it must assess"),
        "section/17/8/a": ("do not exceed the cap on care costs", "cost of the provision of care and support"),
        "section/17/8/b": ("accrued costs exceed the cap on care costs", "adult’s daily living costs"),
        "section/127/1": ("Parts 1 to 4 come into force on such day as the Secretary of State may by order appoint",),
        "section/127/5": ("Different days may be appointed", "for different purposes"),
    })
    first, first_words = signed_print(2014, 2473, 1, 4, "The Care Act 2014 (Commencement No.2) Order 2014")
    first_start = re.search(rf"\b2\.\s*[—–-]?\s*\(1\)\s*({DAY}) is the day appointed", first_words, re.I)
    require(first_start is not None and "section 14(5) to (8)" in first_words
            and "so far as is necessary for enabling the exercise of any power to make regulations" in first_words,
            "The scope of the initial charging appointment differs in the print")
    require("Until section 15(1) of the Act" in first_words and "pay towards the cost of provision of care and support to the adult" in first_words,
            "The transitory reading of section 17(8) differs in the print")
    later, later_words = signed_print(2015, 993, 1, 2, "The Care Act 2014 (Commencement No. 4) Order 2015")
    later_start = re.search(rf"\b2\.\s*({DAY}) is the day appointed", later_words, re.I)
    require(later_start is not None and "insofar as they are not already in force" in later_words
            and "section 14(1) and (3) to (8)" in later_words and "apart from subsection (2)" in later_words,
            "The scope of the ordinary charging appointment differs in the print")
    early, ordinary = calendar_day(first_start[1]), calendar_day(later_start[1])
    instruments = {"uksi/2014/2473": first, "uksi/2015/993": later}
    rows = checked_effects(sources, feed, CARE_ACT)
    starts = [row for row in rows if row["type"] == "coming into force"]
    require(not any(re.match(r"(?:Act\b|(?:Pt\.|Part)\s*1\b|s\.\s*(?:14\(2\)|1[56]\b))", row["affected_label"], re.I)
                    for row in starts), "The recorded scope of commencement for the cap needs review")
    charged = {"s. 14(1)(3)(4)": ordinary, "s. 14(5)-(8)": (early, ordinary)}
    require({label: sorted(stage["day"] for row in starts if label == row["affected_label"] for stage in row["stages"])
             for label in charged} == {label: [value] if isinstance(value, str) else list(value)
                                       for label, value in charged.items()}, "The published charging starts differ")
    cap = {}
    for n in (15, 16):
        address = f"{CARE_ACT}/section/{n}"
        source = sources.document(address, str(AS_OF))
        entries = publication(source, CARE_ACT, dated=True).get(address, [])
        require(entries and all(row["readings"][0] == "prospective" for row in entries),
                f"The cap provision's publication status differs at {address}")
        cap[address] = {"source": reference(source), "readings": entries}
    return {"act": reference(original), "passages": passages, "instruments": instruments,
            "regulation_making": early, "ordinary_charging": ordinary, "incoming_feed": feed,
            "recorded_commencements_checked": len(starts), "cap_publication": cap,
            "selected_effects": [row for row in rows if re.match(r"^s\. (?:14|15|16|17)\b", row["affected_label"])]}


def emergency_evidence(sources):
    act = sources.document(COVID_ACT, "enacted")
    rules = checked(act, COVID_ACT, {
        "schedule/12/paragraph/3/1": ("does not have to comply with any duties imposed by section 17",),
        "schedule/12/paragraph/3/2": ("may not make a charge under section 14", "paragraph 4, 5, 6 or", "without having carried out an assessment"),
        "schedule/12/paragraph/3/3": ("whether or not the authority has made a determination under section 13(1)",),
        "schedule/12/paragraph/10/1/a": ("begins to meet needs under section 18, 19, 20 or 62",),
        "schedule/12/paragraph/10/1/b": ("would have been entitled to make a charge",),
        "schedule/12/paragraph/10/1/c": ("decided not to carry out an assessment", "before beginning to meet those needs"),
        "schedule/12/paragraph/10/2": ("subsequently carrying out an assessment", "whether during or after the emergency period"),
    })
    saving = sources.document(f"{COVID_ACT}/section/89", str(AS_OF))
    preserved = checked(saving, COVID_ACT, {
        "section/89/2/r": ("paragraphs 3(2) and (3), 10, 13, 18, 30, 33 and 35 of Schedule 12",),
    })
    starts = sources.document("uksi/2020/388", "made")
    start = checked(starts, "uksi/2020/388", {"regulation/2": ("Part 1 of Schedule 12", "come into force on")})
    emergency_start, = printed_date(start["regulation/2"])
    expires, wording = signed_print(2021, 856, 1, 2, "The Coronavirus Act 2020 (Early Expiry) Regulations 2021")
    made = re.search(rf"\bMade\s*[-–—\s]*({DAY})", wording, re.I)
    require(made is not None and "day after the day on which they are made" in wording
            and "expire on the day after the day on which these Regulations come into force" in wording
            and "Part 1 of Schedule 12 (and section 15 so far as it relates to that Part)" in wording
            and "section 89(2)(r)" in wording, "The original expiry provisions differ")
    return {"emergency_act": reference(act), "paragraphs": rules, "saving": reference(saving), "saving_clause": preserved,
            "commencement": reference(starts), "commencement_clause": start, "emergency_start": emergency_start,
            "expiry": expires, "expiry_making_day": calendar_day(made[1])}


def allowance_evidence(sources, feed):
    reablement, original = signed_print(2014, 2672, 1, 5, "The Care and Support (Charging and Assessment of Resources) Regulations 2014")
    period = re.search(r"intermediate care and reablement support services for the first 6 weeks of the specified period "
                       r"or, if the specified period is less than 6 weeks, for that period\.", original)
    require(period is not None, "Missing original free period for reablement")
    prior, text = signed_print(2025, 199, 1, 1, "The Care and Support (Charging and Assessment of Resources) (Amendment) Regulations 2025")
    starting = re.search(rf"\(2\) These Regulations come into force on ({DAY})\.", text)
    cost = re.search(r"\(2\) In regulation 6 \(personal expenses allowance .*?substitute [“\"]£\d+\.\d{2}[”\"]\.", text)
    require(starting is not None and cost is not None, "The prior year's signed allowance changes differ")
    next_order = sources.document("uksi/2026/213", "made")
    current = checked(next_order, "uksi/2026/213", {"regulation/1/2": ("come into force on",),
                                                    "regulation/2/2": ("In regulation 6", "substitute")})
    new_day, = printed_date(current["regulation/1/2"])
    revisions = []
    for item, source, day, wording in (
        ("uksi/2025/199", prior, calendar_day(starting[1]), cost[0]),
        ("uksi/2026/213", reference(next_order), new_day, current["regulation/2/2"]),
    ):
        previous, revised = [int(pounds) * 100 + int(pence) for pounds, pence in POUNDS.findall(wording)]
        revisions.append({"item": item, "source": source, "wording": wording, "day": day,
                          "previous_pence": previous, "revised_pence": revised})
    require(revisions[0]["revised_pence"] == revisions[1]["previous_pence"], "The consecutive allowance changes do not link")
    rows = checked_effects(sources, feed, CHARGING_RULES)
    targeted = [row for row in rows if re.match(r"^reg\. [36](?=\b|\()", row["affected_label"])]
    require([row["type"] for row in targeted if row["affected_label"].startswith("reg. 3")] == ["coming into force"],
            "The reablement regulation has another recorded effect")
    for revised in revisions:
        row, = (r for r in targeted if r["affected_label"] == "reg. 6" and r["type"] == "sum substituted"
                and r["affecting_act"] == revised["item"] and r["affecting_label"] == "reg. 2(2)")
        require([stage["day"] for stage in row["stages"]] == [revised["day"]], "A published allowance date differs")
    require(all(all(stage["day"] <= new_day for stage in row["stages"]) for row in targeted),
            "The allowance or reablement rule has a later recorded effect")
    wider = [row for row in rows if row["affected_label"].lower() in ("regulations", "pt. 2")]
    return {"original": {**reablement, "item": CHARGING_RULES}, "reablement_clause": period[0], "revisions": revisions,
            "incoming_feed": feed, "targeted_effects": targeted, "wider_effects": wider}


def proof_source(result):
    care, emergency, money = (result[key] for key in ("care", "emergency", "allowance"))
    now = day_term(str(AS_OF))
    early, ordinary = (day_term(care[key]) for key in ("regulation_making", "ordinary_charging"))
    begins = day_term(emergency["emergency_start"])
    made = day_term(emergency["expiry_making_day"])
    old, new = money["revisions"]
    amounts = f"{day_term(old['day'])}, {old['revised_pence']}, {day_term(new['day'])}, {new['revised_pence']}, {now}"
    return f"""import UKLaw.Legislation.CareCharging

open Std.Time UKLaw UKLaw.Legislation.CareCharging

private def asOf : PlainDate := {now}
private def charging : ChargingDates := ⟨{early}, {ordinary}, none, asOf⟩
private def emergency : EmergencyDates := ⟨{begins}, ({made} : PlainDate).addDays 2, asOf⟩
private def amounts : PersonalExpensesAllowance := ⟨{amounts}⟩

theorem chargingAppointmentsHaveDifferentScopes :
    reviewedStart charging .regulationsForOrdinaryRegime charging.regulationMaking = .wholeStarted charging.regulationMaking ∧
    reviewedStart charging .ordinaryCharging charging.regulationMaking = .wholeStartScheduled charging.ordinaryCharging ∧
    reviewedStart charging .ordinaryCharging asOf = .wholeStarted charging.ordinaryCharging ∧
    reviewedStart charging .capOnCareCosts asOf = .noWholeAuthorityLocated ∧
    contributionScope charging asOf .unverified = .established .careAndSupportCosts := by decide +kernel

theorem emergencyAssessmentDutiesAndSavings :
    emergency.expiryDay = {day_term('2021-07-17')} ∧
    generalDispensation emergency emergency.starts .established = .established ∧
    generalDispensation emergency asOf .established = .ruledOut ∧
    savedAssessmentGate emergency emergency.starts asOf .established .ruledOut =
      .established .chargePrecludedWithoutAssessment ∧
    savedAssessmentGate emergency emergency.starts asOf .established .established =
      .established .assessmentConditionSatisfied ∧
    savedAssessmentGate emergency asOf asOf .established .ruledOut = .outsideRule ∧
    mayAssessLater emergency emergency.starts asOf .established .established .established = .established () := by decide +kernel

theorem allowancesAndReablementBoundaries :
    weeklyAllowance amounts (amounts.changeDay.addDays (-1)) = .established {old['revised_pence']} ∧
    weeklyAllowance amounts amounts.changeDay = .established {new['revised_pence']} ∧
    retainsIncomeFloor 10000 (10000 - {new['revised_pence']}) {new['revised_pence']} = true ∧
    retainsIncomeFloor 10000 (10001 - {new['revised_pence']}) {new['revised_pence']} = false ∧
    reablementMustBeFree 56 41 = true ∧ reablementMustBeFree 56 42 = false ∧
    reablementMustBeFree 21 21 = false := by decide +kernel
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=OUTPUT / "care-act-feed.json")
    parser.add_argument("--charging-effects", type=Path, default=OUTPUT / "charging-rules-feed.json")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    sources = OfficialSources(CACHE / "official", offline=True)
    feed = json.loads(args.capture.read_bytes())
    charging_effects = json.loads(args.charging_effects.read_bytes())
    result = {"audit_day": str(AS_OF), "care": care_act_evidence(sources, feed), "emergency": emergency_evidence(sources),
              "allowance": allowance_evidence(sources, charging_effects), "model_sha256": digest(MODEL)}
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "Checked.lean"
    proof.write_text(proof_source(result), encoding="utf-8")
    subprocess.run(["lake", "build", "UKLaw.Legislation.CareCharging"], check=True)
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    result["proof_sha256"] = digest(proof)
    result = json.loads(json.dumps(result))
    if args.expect:
        require(result == json.loads(args.expect.read_bytes()), "The care charging replay differs")
    manifest_write(args.output / "care-act-feed.json", feed)
    manifest_write(args.output / "charging-rules-feed.json", charging_effects)
    manifest_write(args.output / "sources.json", result)
    print("Verified the Care Act charging dates, preserved assessment rules and 2026 allowance.")


if __name__ == "__main__":
    main()
