"""Replay selected commencement, savings and prescription rules from 2018."""

import argparse
import json
import re
import subprocess
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .clml import plain
from .commencement_catalogue import enabling_sources
from .instrument_date_audit import official_evidence, verified_making_day
from .judgment_sources import VisibleHTML
from .judgment_sources import plain as searchable
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked, comparable_wording, reference
from .primary_cohort_sources import WORK
from .primary_commencement import AS_OF, read_assent
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, LEG, TNA, OfficialSources
from .uksc_judgments import RESULT as JUDGMENTS
from .uksc_judgments import SOURCE as COURT_CACHE
from .uksc_judgments import Publication

BAKERS, HOUSING, CONTINUITY, PRESCRIPTION = "asp/2018/1", "anaw/2018/1", "anaw/2018/3", "asp/2018/15"
HOUSING_ORDER, HOUSING_SAVINGS = "wsi/2018/100", "wsi/2019/110"
FRAUD, REPEAL_ORDER, PRESCRIPTION_ORDER = "ukpga/2013/3", "wsi/2018/1211", "ssi/2022/78"
PRESCRIPTION_1973 = "ukpga/1973/52"
SUPPLEMENT = WORK / "2018/reviewed-sources"
OUTPUT = Path("results/2026-12-11/primary-2018")
MODELS = tuple(Path("UKLaw/Legislation") / f"{name}.lean" for name in (
    "EdinburghBakersFund", "WelshRightToBuy", "WelshEUContinuity", "ScottishPrescription",
))
WRONG_TITLE = "Abolition of the Right to Buy and Associated Rights (Wales) Act 2017"
RIGHT_TITLE = WRONG_TITLE.removesuffix("2017") + "2018"
VOTE_URL = "https://record.senedd.wales/VoteOutcome/5365"
MORRISON = "https://supremecourt.uk/uploads/uksc_2013_0104_judgment_4e953c82d3.pdf"
GORDON = "https://supremecourt.uk/uploads/uksc_2016_0142_judgment_2901e0a0b1.pdf"


def pages(path):
    require(path.read_bytes().startswith(b"%PDF-"), f"Expected a PDF at {path}")
    completed = subprocess.run(["pdftotext", "-layout", str(path), "-"], capture_output=True, check=True, text=True)
    return [plain(page) for page in completed.stdout.split("\f")]


def reviewed_order(sources, controls, item, owner, power, tests):
    order = sources.document(item, "made")
    preamble, acts = enabling_sources(order)
    require(acts == [owner] and power in preamble, f"The enabling power differs at {item}")
    control = controls[item]
    require(not complete_changes(sources, control), f"Review the subsequent changes to {item}")
    return order, {**reference(order), "preamble": preamble, "changes_feed": control,
                   "clauses": checked(order, item, tests)}


def check_stages(effects, author, day, targets, clauses):
    stages = [row for row in effects if row["affecting_act"] == author and row["type"] == "coming into force"
              and row["affecting_label"] in clauses]
    require(len(stages) == len(targets) and {row["affected_label"] for row in stages} == targets
            and all([(s["day"], s["qualification"]) for s in row["stages"]] == [(day, "whole")]
                    for row in stages), f"The appointment coverage differs at {author}, {day}")
    return stages


def bakers(sources, feed):
    act = sources.document(BAKERS, "enacted")
    dated = sources.document(BAKERS, str(AS_OF))
    tests = {
        "section/1/1": ("single capital payment", "13 November 2015", "wife of a contributing member",
                         "under the 1813 Act, in the event of being widowed"),
        "section/1/2": ("accepts a payment", "loses any future entitlement"),
        "section/1/3": ("within a period of one month beginning with the day after Royal Assent",),
        "section/2/1": ("property, rights, interests and liabilities", "vested", "SC047164"),
        "section/2/2": ("remaining property after the payments authorised under section 1",),
        "section/3/1": ("Fund is dissolved.",),
        "section/3/2": ("The 1813 Act is repealed.",),
        "section/5/1": ("Subject to subsections (2) and (3)", "on the day after Royal Assent"),
        "section/5/2": ("one month and one day beginning with the day after Royal Assent",),
        "section/5/3": ("one month and two days beginning with the day after Royal Assent",),
    }
    words = checked(act, BAKERS, tests)
    current = checked(dated, BAKERS, tests)
    require(all(comparable_wording([current[path]]) == comparable_wording([wording]) for path, wording in words.items())
            and not complete_changes(sources, feed),
            "The Edinburgh Fund legislation or subsequent-effects record differs")
    return {"original": reference(act), "dated": reference(dated), "assent": read_assent(act),
            "clauses": words, "effects": feed}


def housing_fraud(sources, original, dated, target_feed):
    path = "section/7/7/e/ii"
    editions = {v: sources.document(f"{FRAUD}/section/7", v)
                for v in ("2019-01-25", "2019-01-26", str(AS_OF))}
    words = {v: checked(capture, FRAUD, {path: ("under section 16 of the Housing Act 1996",)})[path]
             for v, capture in editions.items()}
    require(WRONG_TITLE not in words["2019-01-25"] and WRONG_TITLE in words["2019-01-26"]
            and words["2019-01-26"] == words[str(AS_OF)], "Review the different versions of the fraud provision")
    checked(original, HOUSING, {"schedule/1/paragraph/8/2": (WRONG_TITLE,)})
    checked(dated, HOUSING, {"schedule/1/paragraph/8/2": (WRONG_TITLE,)})
    notes = [plain(" ".join(n.itertext())) for n in editions[str(AS_OF)].root.iter(LEG + "Commentary")]
    require(any("26.1.2019" in n and "8(2)" in n and "2018/100" in n for n in notes)
            and any("S.I. 2013/2861" in n and "5.11.2013" in n for n in notes),
            "The source notes on the Welsh commencement and insertion have changed")
    rows = [r for r in complete_changes(sources, target_feed)
            if r["affecting_act"] == HOUSING and r["affected_label"] == "s. 7(7)(e)(ii)"]
    require(len(rows) == 1 and rows[0]["affecting_label"] == "Sch. 1 para. 8(2)"
            and rows[0]["type"] == "words inserted"
            and any(s["day"] == "2019-01-26" and s["qualification"] == "whole" for s in rows[0]["stages"]),
            "The effects record for the fraud provision differs")
    stated_year, actual_year = int(WRONG_TITLE[-4:]), int(RIGHT_TITLE[-4:])
    return {"reference_year": stated_year, "title_year": actual_year, "effects_feed": target_feed,
            "effect": rows[0], "editions": {day: {**reference(c), "wording": words[day]} for day, c in editions.items()}}


def housing(sources, feeds):
    act = sources.document(HOUSING, "enacted")
    dated = sources.document(HOUSING, str(AS_OF))
    original_words = checked(act, HOUSING, {
        "section/2/2": ("the the right to buy",),
        "section/6/1": ("no longer exist in relation to dwellings in Wales",),
        "section/6/2/a": ("sections 121ZA, 121ZB and 171B(7)",),
        "section/6/2/b": ("sections 16B, 16C and 21(2A)",),
        "section/9": ("transitional or saving provision",),
        "section/11/1": ("sections 1, 8, 9, 10 and 12", "receives Royal Assent"),
        "section/11/2": ("Sections 2 to 5", "at the end of the period of 2 months"),
        "section/11/3": ("Sections 6 and 7", "Welsh Ministers"),
        "section/11/4": ("before the end of the period of 12 months",),
        "section/12": (RIGHT_TITLE,),
    })
    _, appointment = reviewed_order(sources, feeds["orders"], HOUSING_ORDER, HOUSING, "section 11(3) and (5)", {
        "article/2": ("appointed day for the coming into force",),
        "article/2/a": ("sections 6", "and 7"), "article/2/b": ("Schedule 1",),
        "article/3/1/a": ("section 122", "before 26 January 2019"),
        "article/3/1/b": ("section 138(1)", "following on from such notice"),
        "article/3/2": ("continue to have effect as they had effect on 25 January 2019",),
        "article/4/1": ("section 21 of the Housing Act 1996", "any disposals", "before 26 January 2019"),
    })
    _, regulations = reviewed_order(sources, feeds["orders"], HOUSING_SAVINGS, HOUSING, "section 9", {
        "regulation/1": ("come into force on 26 January 2019",),
        "regulation/5/1/a": ("section 122", "before 26 January 2019"),
        "regulation/5/1/b": ("section 138(1)", "following on from such notice"),
        "regulation/5/2": ("Schedule 1 to, the Act and by these Regulations", "on 25 January 2019"),
    })
    abolition_day, = printed_date(appointment["clauses"]["article/2"])
    require(printed_date(regulations["clauses"]["regulation/1"]) == (abolition_day,),
            "The order and saving regulations use different commencement days")
    welsh = {}
    for owner, version, tests in (
        (HOUSING, "enacted/welsh", {"section/11/2": ("ar ddiwedd y cyfnod o 2 fis",),
                                   "schedule/1/paragraph/8/2": (WRONG_TITLE,)}),
        (HOUSING_ORDER, "made/welsh", {"article/2": ("26 Ionawr 2019",),
                                       "article/3/1/a": ("adran 122", "cyn 26 Ionawr 2019")}),
        (HOUSING_SAVINGS, "made/welsh", {"regulation/5/1/a": ("adran 122", "cyn 26 Ionawr 2019"),
                                         "regulation/5/2": ("Atodlen 1", "25 Ionawr 2019")}),
    ):
        capture = sources.document(owner, version)
        welsh[owner] = {**reference(capture), "clauses": checked(capture, owner, tests)}
    feed = feeds["affected"][HOUSING]
    effects = complete_changes(sources, feed)
    direct = check_stages(effects, HOUSING, "2018-03-24", {f"s. {n}" for n in range(2, 6)}, {"s. 11(2)"})
    appointments = check_stages(effects, HOUSING_ORDER, abolition_day,
                                {"s. 6", "s. 7", *(f"Sch. 1 para. {n}" for n in range(1, 10))},
                                {"art. 2(a)", "art. 2(b)"})
    saved = [r for r in effects if r["affecting_act"] == HOUSING_SAVINGS]
    require(len(saved) == 1 and saved[0]["affecting_label"] == "reg. 5" and "Sch. 6" in saved[0]["type"],
            "The published savings label differs")
    require(any("section 2 of the " + WRONG_TITLE in plain(" ".join(n.itertext()))
                for n in act.root.iter(LEG + "BlockAmendment"))
            and any("section 4 of the " + WRONG_TITLE in plain(" ".join(n.itertext()))
                    for n in act.root.iter(LEG + "BlockAmendment")), "The two historical Act titles differ")
    prints = {}
    for language, tests in {
        "en": {3: ("the the right to buy", "section 2 of the " + WRONG_TITLE),
               5: ("section 4 of the " + WRONG_TITLE,), 14: (WRONG_TITLE + " came into force",)},
        "we": {14: (WRONG_TITLE + " came into force",)},
    }.items():
        file = SUPPLEMENT / f"anaw_20180001_{language}.pdf"
        body = pages(file)
        require(all(all(phrase in body[n - 1] for phrase in phrases) for n, phrases in tests.items()),
                f"The original wording differs in {file}")
        prints[language] = {"url": f"{TNA}/{HOUSING}/pdfs/{file.name}", "sha256": digest(file), "pages": sorted(tests)}
    return {"original": reference(act), "assent": read_assent(act), "clauses": original_words,
            "direct_date": direct[0]["stages"][0]["day"], "abolition_day": abolition_day,
            "appointment": appointment, "savings": regulations, "welsh": welsh, "effects": feed,
            "appointments": appointments, "savings_metadata": saved[0], "original_prints": prints,
            "fraud_reference": housing_fraud(sources, act, dated, feeds["affected"][FRAUD])}


def continuity(sources, feeds):
    act = sources.document(CONTINUITY, "enacted")
    dated = sources.document(CONTINUITY, str(AS_OF))
    words = checked(act, CONTINUITY, {
        "section/6/1": ("on or after exit day", "challenge any EU derived Welsh law"),
        "section/21": ("day after the day on which this Act receives Royal Assent",),
        "section/22": ("by regulations repeal this Act",),
        "schedule/2/paragraph/1/5/a": ("under section 12 or section 22",),
        "schedule/2/paragraph/1/6": ("must have regard to", "made during the 60-day period"),
        "schedule/2/paragraph/1/7": ("after the expiry of the 60-day period", "must lay"),
        "schedule/2/paragraph/1/8": ("if it is approved by a resolution",),
        "schedule/2/paragraph/1/10": ("unless the recommendation is rejected",),
        "schedule/2/paragraph/1/16": ("periods of 30, 40 and 60 days beginning with the day",),
        "schedule/2/paragraph/1/17": ("dissolved or in recess for more than four days",),
        "schedule/2/paragraph/4/1": ("except section 11, section 12 and section 22", "by reason of urgency"),
    })
    order, instrument = reviewed_order(sources, feeds["orders"], REPEAL_ORDER, CONTINUITY, "section 22", {
        "regulation/1/2": ("come into force on 22 November 2018",),
        "regulation/2": ("Law Derived from the European Union (Wales) Act 2018 is repealed",),
    })
    end_day, = printed_date(instrument["clauses"]["regulation/1/2"])
    _, anchors = official_evidence(sources, {order.url: order.digest}, AS_OF)
    made_day, making_basis = verified_making_day(anchors[REPEAL_ORDER], AS_OF)
    require(str(made_day) == "2018-11-21" and "approved by a resolution" in instrument["preamble"],
            "Review the making or approval of the Welsh repeal")
    vote = SUPPLEMENT / "vote-5365.html"
    visible = VisibleHTML()
    visible.feed(vote.read_text(encoding="utf-8"))
    text = searchable("".join(visible.content))
    require("20/11/2018" in text and re.search(
        r"ndm6867 - the law derived from the european union \(wales\) act 2018 \(repeal\) regulations 2018 "
        r"o blaid / for: 40 yn erbyn / against: 8", text), "The recorded approval vote differs")
    feed = feeds["affected"][CONTINUITY]
    effects = complete_changes(sources, feed)
    start = check_stages(effects, CONTINUITY, "2018-06-07", {
        *(f"s. {n}" for n in range(1, 24)), *(f"Sch. 1 para. {n}" for n in range(1, 5)),
        *(f"Sch. 2 para. {n}" for n in range(1, 7)),
    }, {"s. 21"})
    endings = [r for r in effects if r["type"] == "repealed"]
    require(len(endings) == 1 and endings[0]["affected_label"] == "Act"
            and endings[0]["affecting_act"] == REPEAL_ORDER and endings[0]["affecting_label"] == "reg. 2"
            and [(r["day"], r["qualification"]) for r in endings[0]["stages"]] == [(end_day, "whole")],
            "The whole-Act repeal record differs")
    require(any("Act repealed (22.11.2018)" in plain(" ".join(n.itertext())) and "2018/1211" in "".join(n.itertext())
                for n in dated.root.iter(LEG + "Commentary")), "The revised edition has a different repeal note")
    return {"original": reference(act), "dated": reference(dated), "assent": read_assent(act),
            "clauses": words, "order": instrument, "made": str(made_day), "making_basis": making_basis,
            "repeal_day": end_day, "effects": feed,
            "start_day": start[0]["stages"][0]["day"], "start_records": len(start), "repeal_record": endings[0],
            "approval": {"url": VOTE_URL, "sha256": digest(vote), "day": "2018-11-20", "votes_for": 40, "votes_against": 8}}


def judgment(url, required_pages):
    with (JUDGMENTS / "publications.jsonl").open(encoding="utf-8") as file:
        entry, = (r for r in map(json.loads, file) if r["url"] == url)
    file = Publication(url, "pdf", ()).path(COURT_CACHE)
    require(digest(file) == entry["sha256"], f"The court PDF differs at {url}")
    body = pages(file)
    require(all(all(phrase in body[n - 1] for phrase in phrases) for n, phrases in required_pages.items()),
            f"The reviewed paragraphs differ at {url}")
    return {"url": url, "sha256": entry["sha256"], "pages": sorted(required_pages)}


def prescription(sources, feeds):
    act = sources.document(PRESCRIPTION, "enacted")
    amended = sources.document(PRESCRIPTION, str(AS_OF))
    act_tests = {
        "section/5/1": ("Section 11", "1973 Act"),
        "section/8": ("In section 11", "for subsection (4) substitute"),
        "section/13": ("For section 13", "of the 1973 Act substitute"),
        "section/17/1": ("sections 15 and 18", "day after Royal Assent"),
        "section/17/2": ("Scottish Ministers may by regulations appoint",),
        "section/17/3/a": ("include transitional, transitory or saving provision",),
    }
    words = checked(act, PRESCRIPTION, act_tests)
    require(checked(amended, PRESCRIPTION, act_tests) == words, "Review the changed text of the 2018 reform")
    _, instrument = reviewed_order(sources, feeds["orders"], PRESCRIPTION_ORDER, PRESCRIPTION, "section 17(2)", {
        "regulation/2/1": ("insofar as not already in force", "28 February 2025"),
        "regulation/2/2": ("section 5", "section 13", "1 June 2022"),
        "regulation/3/1": ("except for those made by sections 5 and 13", "extinguished before"),
        "regulation/3/2": ("Section 5", "extinguished before the day appointed in regulation 2(2)"),
        "regulation/4/1": ("expires on the day before the day appointed",),
        "regulation/4/2": ("does not apply to the amendments made by sections 5 and 13",),
    })
    early, = printed_date(instrument["clauses"]["regulation/2/2"])
    rest, = printed_date(instrument["clauses"]["regulation/2/1"])
    feed = feeds["affected"][PRESCRIPTION]
    effects = complete_changes(sources, feed)
    early_stages = check_stages(effects, PRESCRIPTION_ORDER, early, {"s. 5", "s. 13"}, {"reg. 2(2)"})
    rest_stages = check_stages(effects, PRESCRIPTION_ORDER, rest,
                               {f"s. {n}" for n in range(1, 19) if n not in (5, 13, 15, 17, 18)}, {"reg. 2(1)"})
    s11 = f"{PRESCRIPTION_1973}/section/11"
    old = sources.document(s11, "2022-05-31")
    current = sources.document(s11, str(AS_OF))
    extension = sources.document(f"{PRESCRIPTION_1973}/section/13", str(AS_OF))
    old_words = checked(old, PRESCRIPTION_1973, {
        "section/11/3": ("with reasonable diligence", "loss, injury or damage caused as aforesaid had occurred"),
    })
    new_words = checked(current, PRESCRIPTION_1973, {
        "section/11/3": ("with reasonable diligence", "each of the facts mentioned in subsection (3A)"),
        "section/11/3A/a": ("that loss, injury or damage has occurred",),
        "section/11/3A/b": ("a person's act or omission",),
        "section/11/3A/c": ("the identity of that person",),
        "section/11/3B": ("actionable in law",),
        "section/11/4/a": ("the last such date",),
        "section/11/4/b": ("a continuing one, the date on which it ceased",),
    })
    extension_words = checked(extension, PRESCRIPTION_1973, {
        "section/13/1": ("creditor and debtor", "section 6 or 8A"),
        "section/13/2/a": ("after the period has commenced", "before it would, but for this section, expire"),
        "section/13/2/b": ("no more than one year",),
        "section/13/2/c": ("once in relation to the same obligation",),
    })
    morrison = judgment(MORRISON, {3: ("11 May 2004", "13 August 2009", "knew that damage had occurred"),
                                  13: ("I would allow the appeal",)})
    gordon = judgment(GORDON, {9: ("aware that he or she has not obtained something", "has incurred expenditure"),
                              10: ("suffered loss on 10 November 2005", "aware on 10 November 2005"),
                              11: ("I would dismiss the appeal",)})
    return {"original": reference(act), "dated": reference(amended), "assent": read_assent(act), "clauses": words,
            "order": instrument, "effects": feed, "early_day": early, "rest_day": rest,
            "early_stages": early_stages, "rest_stages": rest_stages,
            "old_section11": {**reference(old), "clauses": old_words},
            "new_section11": {**reference(current), "clauses": new_words},
            "new_section13": {**reference(extension), "clauses": extension_words},
            "morrison": morrison, "gordon": gordon}


def proof_source(bakers_result, housing_result, continuity_result, prescription_result):
    return f"""import UKLaw.Legislation.EdinburghBakersFund
import UKLaw.Legislation.WelshRightToBuy
import UKLaw.Legislation.WelshEUContinuity
import UKLaw.Legislation.ScottishPrescription
import UKLaw.Legislation.ExitDayCommencement

open Std.Time UKLaw

section Edinburgh
open EdinburghBakersFund
example : assentDay = {day_term(bakers_result['assent']['day'])} ∧
    firstPaymentDay = {day_term('2018-01-13')} ∧ lastPaymentDay = {day_term('2018-02-12')} ∧
    sectionStart 2 = some {day_term('2018-02-14')} ∧ sectionStart 3 = some {day_term('2018-02-15')} :=
  by decide +kernel
example : mayPayCapital {day_term('2018-02-12')} .established .established .ruledOut = .established ∧
    mayPayCapital {day_term('2018-02-13')} .established .established .ruledOut = .ruledOut ∧
    mayPayCapital {day_term('2018-02-12')} .established .established .established = .ruledOut ∧
    mayPayCapital {day_term('2018-02-12')} .unverified .established .ruledOut = .unverified :=
  by decide +kernel
example : futureAnnuityLost .established = .established ∧
    vestingOccurredBy {day_term('2018-02-14')} = true ∧ dissolvedAndRepealedBy {day_term('2018-02-14')} = false ∧
    dissolvedAndRepealedBy {day_term('2018-02-15')} = true := by decide +kernel
end Edinburgh

section Housing
open WelshRightToBuy
example : assentDay = {day_term(housing_result['assent']['day'])} ∧
    restrictionDay = {day_term(housing_result['direct_date'])} ∧ earliestPermittedAppointment = {day_term('2019-01-24')} ∧
    abolitionDay = {day_term(housing_result['abolition_day'])} ∧
    restrictionsInOrdinaryForce savedEditionDay = true ∧ restrictionsInOrdinaryForce abolitionDay = false :=
  by decide +kernel
example : editionForSavedMatter (noticeMeetsSaving {day_term('2019-01-25')} .established) =
      .established {day_term('2019-01-25')} ∧
    editionForSavedMatter (noticeMeetsSaving abolitionDay .established) = .outsideRule ∧
    editionForSavedMatter (noticeMeetsSaving {day_term('2019-01-25')} .unverified) = .needsEvidence .accruedMatter ∧
    grantMeetsSaving {day_term('2019-01-25')} .established .ruledOut = .ruledOut ∧
    purchaseGrantProvisionSurvives {day_term('2019-01-25')} .established = .established :=
  by decide +kernel
example : ({housing_result['fraud_reference']['reference_year']} : Nat) ≠ {housing_result['fraud_reference']['title_year']}
    := by decide +kernel
end Housing

section Continuity
open WelshEUContinuity
example : assentDay = {day_term(continuity_result['assent']['day'])} ∧
    startDay = {day_term(continuity_result['start_day'])} ∧ repealDay = {day_term(continuity_result['repeal_day'])} ∧
    inOrdinaryForce {day_term('2018-11-21')} = true ∧ inOrdinaryForce repealDay = false ∧
    section6OrdinarilyApplicable ExitDayCommencement.exitDay ExitDayCommencement.exitDay = false :=
  by decide +kernel
example : urgentProcedureAvailableForRepeal = false ∧
    mayMakeInTermsOfDraft 59 .established .established .established .ruledOut .unverified = .ruledOut ∧
    mayMakeInTermsOfDraft 60 .established .established .established .ruledOut .unverified = .established ∧
    mayMakeInTermsOfDraft 60 .established .established .established .established .ruledOut = .ruledOut :=
  by decide +kernel
end Continuity

section Prescription
open ScottishPrescription
example : assentDay = {day_term(prescription_result['assent']['day'])} ∧
    sectionStart 5 = some {day_term(prescription_result['early_day'])} ∧
    sectionStart 13 = some {day_term(prescription_result['early_day'])} ∧
    sectionStart 8 = some {day_term(prescription_result['rest_day'])} ∧
    sectionStart 15 = some {day_term('2018-12-19')} := by decide +kernel
example : newDiscoveryRuleApplies {day_term('2022-05-31')} .ruledOut = .ruledOut ∧
    newDiscoveryRuleApplies discoveryAndAgreementDay .established = .ruledOut ∧
    newDiscoveryRuleApplies discoveryAndAgreementDay .unverified = .unverified ∧
    newDiscoveryRuleApplies discoveryAndAgreementDay .ruledOut = .established := by decide +kernel
-- Reviewed facts at Morrison paragraphs 1 and 3, and Gordon paragraph 24.
example : oldDiscoveryStart {day_term('2004-05-11')} {day_term('2004-05-11')} = {day_term('2004-05-11')} ∧
    oldDiscoveryStart {day_term('2005-11-10')} {day_term('2005-11-10')} = {day_term('2005-11-10')} :=
  by decide +kernel
-- A boundary case where the three facts were discoverable on different days.
example : newDiscoveryStart {day_term('2022-06-10')}
    ⟨{day_term('2022-06-10')}, {day_term('2023-02-01')}, {day_term('2022-12-31')}⟩ =
    {day_term('2023-02-01')} ∧ longStopStart (.continuing {day_term('2023-02-01')}) = {day_term('2023-02-01')} :=
  by decide +kernel
example : applyRemainingExpiryReform remainingReformsDay {day_term('2025-01-01')} .ruledOut =
      .established {day_term('2025-02-27')} ∧
    applyRemainingExpiryReform remainingReformsDay {day_term('2025-01-01')} .established = .outsideRule ∧
    applyRemainingExpiryReform remainingReformsDay {day_term('2025-03-01')} .ruledOut =
      .established {day_term('2025-03-01')} := by decide +kernel
private def agreementDay := CivilInstant.beginningOfDay {day_term('2022-06-10')}
private def started := CivilInstant.beginningOfDay {day_term('2018-09-10')}
private def expires := CivilInstant.beginningOfDay {day_term('2023-09-10')}
example : agreementMayExtend .section6 agreementDay started expires .established .ruledOut .established =
      .established ∧
    agreementMayExtend .section6 agreementDay started expires .established .established .established = .ruledOut ∧
    agreementMayExtend .section8A agreementDay started expires .established .ruledOut .established = .ruledOut ∧
    agreementMayExtend .section6 expires started expires .established .ruledOut .established = .ruledOut :=
  by decide +kernel
end Prescription
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--feeds", type=Path, default=OUTPUT / "transition-feeds.json")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    feeds = json.loads(args.feeds.read_bytes())
    require(feeds["as_of"] == str(AS_OF), "The effects snapshot differs")
    sources = OfficialSources(CACHE / "official", offline=True)
    results = (bakers(sources, feeds["affected"][BAKERS]), housing(sources, feeds), continuity(sources, feeds),
               prescription(sources, feeds))
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "CommencementAndSavings.lean"
    proof.write_text(proof_source(*results), encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    receipt = {"as_of": str(AS_OF), "reviewed_2018": dict(zip((BAKERS, HOUSING, CONTINUITY, PRESCRIPTION), results, strict=True)),
               "models": {str(model): digest(model) for model in (*MODELS, Path("UKLaw/Interpretation/Periods.lean"))},
               "proof": {"file": proof.name, "sha256": digest(proof)}, "feeds_sha256": digest(args.feeds),
               "script_sha256": digest(Path(__file__))}
    receipt = json.loads(json.dumps(receipt))
    require(args.expect is None or receipt == json.loads(args.expect.read_bytes()), "The 2018 commencement receipt differs")
    json_file(args.output / "reviewed-commencement-sources.json", receipt)
    print("Checked the Edinburgh fund, Welsh housing and EU continuity, and Scottish prescription in Lean")


if __name__ == "__main__":
    main()
