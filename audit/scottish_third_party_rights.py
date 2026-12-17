"""Verify sources and check the Scottish statutory rules on third-party contract rights."""

import argparse
import json
import subprocess
from datetime import date, timedelta
from hashlib import sha256
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .commencement_catalogue import enabling_sources, source_words
from .judgment_sources import verify_judgment
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked, comparable_wording, reference
from .primary_commencement import AS_OF, read_assent
from .primary_scope import printed_date
from .provision_commencement import day_term
from .recovered_appointments import require
from .sources import CACHE, OfficialSources

ACT, ORDER, ARBITRATION, PRESCRIPTION = "asp/2017/5", "ssi/2018/8", "asp/2010/1", "ukpga/1973/52"
MODEL = Path("UKLaw/Legislation/ScottishThirdPartyRights.lean")
OUTPUT = Path("results/2026-12-11/primary-2017")
COURT = CACHE / "primary-cohorts" / "2017" / "contract-rights-judgments"
JUDGMENTS = (
    {
        "file": "2024csoh13.pdf",
        "citation": "[2024] CSOH 13",
        "date": "2024-02-13",
        "printed_date": "13 February 2024",
        "url": "https://www.scotcourts.gov.uk/media/edxn0hhi/2024csoh13-the-engine-yard-edinburgh-limited-and-another-against-bayne-stevenson-associates-limited.pdf",
        "sha256": "ae5eee2c7be50788f3a43b8043181d45f559c96636c481e1b5496d5821385145",
        "contract_day": "2017-05-22",
        "court": "Outer House of the Court of Session",
        "pins": [
            {"location": "para 4", "page": 3, "phrase": "14 April and 22 May 2017 respectively"},
            {"location": "para 22", "page": 14, "phrase": "application of the common law"},
            {"location": "para 23", "page": 15, "phrase": "incidental result of a stipulation"},
            {"location": "para 29", "page": 18, "phrase": "appointment letter conferred any ius quaesitum tertio"},
            {"location": "para 35", "page": 21, "phrase": "5 years from 22 May 2017"},
        ],
    },
    {
        "file": "2025sckil16.pdf",
        "citation": "[2025] SC KIL 16",
        "date": "2024-11-28",
        "printed_date": "28 November 2024",
        "url": "https://www.scotcourts.gov.uk/media/t0lfkoeb/2025sckil16-new-house-purchasers-limited-against-jay-margaret-steel.pdf",
        "sha256": "d825c7d47453859297cfd8f1c115dd709b9cfee5abb420dd94c37db92cd0a37e",
        "contract_day": "2017-11-07",
        "court": "Kilmarnock Sheriff Court",
        "pins": [
            {"location": "para 10", "page": 3, "phrase": "agreement dated 7 November 2017"},
            {"location": "para 17", "page": 4, "phrase": "2017 Act does not apply in this case"},
            {"location": "para 24", "page": 6, "phrase": "agreement conferred no benefit on the pursuer"},
        ],
    },
)


def verify(sources, feed, order_feed, court):
    original = sources.document(ACT, "enacted")
    current = sources.document(ACT, str(AS_OF))
    wording = {path: comparable_wording(parts) for path, parts in source_words(original, ACT).items()}
    revised = {path: comparable_wording(parts) for path, parts in source_words(current, ACT).items()}
    require(wording == revised and current.root.get("RestrictExtent") == "S", "Review the dated Scottish Act")
    require({path.split("/")[1] for path in wording} == {str(number) for number in range(1, 15)},
            "The original Act does not cover all fourteen sections")
    commencement = checked(original, ACT, {
        "section/13/1": ("This section and sections 12 and 14", "day after Royal Assent"),
        "section/13/2": ("other provisions of this Act", "Scottish Ministers may by regulations appoint"),
    })
    order = sources.document(ORDER, "made")
    preamble, enabling_acts = enabling_sources(order)
    require(enabling_acts == [ACT] and "section 13(2)" in preamble, "The order's enabling provision differs")
    appointment = checked(order, ORDER, {
        "regulation/1": ("come into force on",),
        "regulation/2": ("so far as not already in force",),
    })
    appointment_day, = printed_date(appointment["regulation/2"])
    require(printed_date(appointment["regulation/1"]) == (appointment_day,), "The order starts on a different day")
    require(feed["path"] == f"/changes/affected/{ACT}/data.feed"
            and order_feed["path"] == f"/changes/affected/{ORDER}/data.feed", "Wrong changes-feed identity")
    effects = complete_changes(sources, feed)
    require(len(effects) == 11 and {r["affected_path"] for r in effects}
            == {f"{ACT}/section/{n}" for n in range(1, 12)}, "Review the statutory appointments")
    for row in effects:
        require((row["type"], row["affected_act"], row["affecting_path"], row["attributes"]["AffectedExtent"])
                == ("coming into force", ACT, f"{ORDER}/regulation/2", "S")
                and [(s["day"], s["qualification"]) for s in row["stages"]] == [(appointment_day, "whole")],
                f"The date or scope differs for {row['affected_path']}")
    require(not complete_changes(sources, order_feed), "The commencement order has recorded later effects")
    cross_references = []
    for act, part, path, fragments in (
        (ARBITRATION, "section/2", "section/2/1", ("any refusal to accept a claim", "whether contractual or not")),
        (ARBITRATION, "section/4", "section/4", ("submit a present or future dispute to arbitration",)),
        (PRESCRIPTION, "schedule/1", "schedule/1/paragraph/1/g", ("obligation arising from", "contract or promise")),
    ):
        capture = sources.document(f"{act}/{part}", str(AS_OF))
        clause = checked(capture, act, {path: fragments})
        cross_references.append({**reference(capture), "clauses": clause})
    for judgment in JUDGMENTS:
        verify_judgment(judgment, court)
        contract_day = judgment["contract_day"]
        require(any(contract_day in printed_date(pin["phrase"]) for pin in judgment["pins"]),
                f"The contract date lacks a matching pin in {judgment['citation']}")
        require(contract_day < appointment_day, "The judgment concerns a different commencement regime")
    assent = date.fromisoformat(read_assent(original)["day"])
    return {
        "as_of": str(AS_OF),
        "original": reference(original),
        "dated": reference(current),
        "extent": "S",
        "operative_wording_sha256": {path: sha256(value.encode()).hexdigest() for path, value in wording.items()},
        "assent": assent.isoformat(),
        "assent_start": (assent + timedelta(days=1)).isoformat(),
        "appointed_start": appointment_day,
        "act_commencement": commencement,
        "order": {**reference(order), "clauses": appointment},
        "effect_uris": sorted(row["attributes"]["URI"] for row in effects),
        "cross_references": cross_references,
        "judgments": list(JUDGMENTS),
    }


def proof_source(result):
    assent = day_term(result["assent"])
    early = day_term(result["assent_start"])
    appointed = day_term(result["appointed_start"])
    engine_yard, new_house = result["judgments"]
    return f"""import UKLaw.Legislation.ScottishThirdPartyRights

open Std.Time UKLaw UKLaw.ScottishThirdPartyRights

example : assentDay = {assent} ∧ principalStart = {appointed} ∧
    (List.range' 1 11).all (fun n => sectionStart n == some principalStart) = true ∧
    (List.range' 12 3).all (fun n => sectionStart n == some {early}) = true ∧
    sectionStart 0 = none ∧ sectionStart 15 = none := by decide +kernel

private def engineYardContract : PlainDate := {day_term(engine_yard["contract_day"])}
private def newHouseContract : PlainDate := {day_term(new_house["contract_day"])}
private def courtOfSessionDecision : PlainDate := {day_term(engine_yard["date"])}
private def sheriffDecision : PlainDate := {day_term(new_house["date"])}
""" + WORKED_CASES


WORKED_CASES = """
private def freshUndertaking : ApplicationFacts :=
  ⟨.established, principalStart, .ruledOut⟩

private def namedNonParty : AcquisitionFacts :=
  ⟨.ruledOut, .established, .established, .ruledOut, .established, .ruledOut, .established⟩

-- Acquisition tests sections 1, 2 and 12 on both sides of the changeover.
example : acquiresRight (principalStart.addDays (-1)) freshUndertaking namedNonParty = .ruledOut ∧
    acquiresRight principalStart freshUndertaking namedNonParty = .established ∧
    acquiresRight principalStart freshUndertaking
      { namedNonParty with
        personallyNamed := .ruledOut
        matchesDescriptionInContract := .established
        expressIntentionAtRelevantTime := .ruledOut
        impliedIntentionAtRelevantTime := .established } = .established ∧
    acquiresRight principalStart freshUndertaking
      { namedNonParty with personIsContractingParty := .established } = .ruledOut ∧
    acquiresRight principalStart freshUndertaking
      { namedNonParty with otherRequirementsForEnforceableObligationMet := .unverified } = .unverified ∧
    acquiresRight principalStart freshUndertaking
      { namedNonParty with expressIntentionAtRelevantTime := .ruledOut } = .ruledOut ∧
    conditionAllowsInvocation .established (.conditional .ruledOut) = .ruledOut ∧
    conditionAllowsInvocation .established (.conditional .unverified) = .unverified ∧
    conditionAllowsInvocation .established (.conditional .established) = .established := by decide +kernel

example : relevantDay ⟨engineYardContract, none⟩ = engineYardContract ∧
    relevantDay ⟨engineYardContract, some principalStart⟩ = principalStart ∧
    sectionsOneToNineApply courtOfSessionDecision ⟨.established, engineYardContract, .ruledOut⟩ = .ruledOut ∧
    sectionsOneToNineApply sheriffDecision ⟨.established, newHouseContract, .ruledOut⟩ = .ruledOut ∧
    sectionsOneToNineApply courtOfSessionDecision ⟨.established, engineYardContract, .established⟩ = .established ∧
    sectionsOneToNineApply courtOfSessionDecision ⟨.established, engineYardContract, .unverified⟩ = .unverified ∧
    sectionsOneToNineApply courtOfSessionDecision { freshUndertaking with scotsLawGoverns := .ruledOut } = .ruledOut :=
  by decide +kernel

private def ordinaryChange : ChangeFacts :=
  ⟨.established, .ruledOut, .ruledOut, .ruledOut, .ruledOut,
   ⟨.ruledOut, .ruledOut, .ruledOut, .ruledOut⟩,
   ⟨.ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut⟩⟩

private def changeAfterNotice : ChangeFacts :=
  { ordinaryChange with notice := ⟨.established, .ruledOut, .ruledOut, .ruledOut⟩ }

private def changeAfterReliance : ChangeFacts :=
  { ordinaryChange with reliance := ⟨.established, .established, .ruledOut, .established,
                                     .established, .ruledOut, .ruledOut, .ruledOut⟩ }

-- Each protection can independently prevent the change from affecting the invocation.
example : changeAffectsInvocation .established ordinaryChange = .established ∧
    changeAffectsInvocation .established { ordinaryChange with contractProhibitsThisChange := .established } =
      .ruledOut ∧
    changeAffectsInvocation .established
      { ordinaryChange with claimArisesFromPreChangeEventOrNonEvent := .established } = .ruledOut ∧
    changeAffectsInvocation .established
      { ordinaryChange with claimArisesFromPreChangeEventOrNonEvent := .established,
                            contractAllowsRetroactiveEffect := .established } = .established ∧
    changeAffectsInvocation .established changeAfterNotice = .ruledOut ∧
    changeAffectsInvocation .established
      { changeAfterNotice with notice := ⟨.established, .established, .established, .ruledOut⟩ } = .established ∧
    changeAffectsInvocation .established
      { changeAfterNotice with notice := ⟨.established, .ruledOut, .ruledOut, .established⟩ } = .established ∧
    changeAffectsInvocation .established
      { changeAfterNotice with rightHolderAssentedToThisChange := .established } = .established ∧
    changeAffectsInvocation .established changeAfterReliance = .ruledOut := by decide +kernel

example : changeAffectsInvocation .established
      { changeAfterReliance with reliance :=
        { changeAfterReliance.reliance with applyingChangeWouldMateriallyDisadvantageHolder := .ruledOut } } =
      .established ∧
    changeAffectsInvocation .established
      { changeAfterReliance with reliance :=
        { changeAfterReliance.reliance with applyingChangeWouldMateriallyDisadvantageHolder := .unverified } } =
      .unverified ∧
    changeAffectsInvocation .established
      { changeAfterReliance with reliance :=
        { changeAfterReliance.reliance with
          contractPermitsChange := .established
          contractProvidesThatRelianceDoesNotAffectPower := .established
          holderKnewOrOughtToKnowProvisionBeforeReliance := .established } } = .established ∧
    changeAffectsInvocation .established
      { changeAfterReliance with rightHolderAssentedToThisChange := .established } = .established ∧
    pleaBarred .established .personalBarOnChangingUndertaking = .established ∧
    pleaBarred .established .waiverOfPowerToChangeUndertaking = .established ∧
    pleaBarred .established .other = .ruledOut := by decide +kernel

example : remedyAvailable .established .established .established .ruledOut = .established ∧
    remedyAvailable .established .established .established .established = .ruledOut ∧
    defenceAvailable .established .established .ruledOut .ruledOut = .ruledOut ∧
    defenceAvailable .established .established .established .ruledOut = .established :=
  by decide +kernel

example : deemedArbitrationParty ⟨.established, .established, .ruledOut, .ruledOut, .ruledOut⟩ = .established ∧
    deemedArbitrationParty ⟨.established, .ruledOut, .established, .established, .ruledOut⟩ = .established ∧
    deemedArbitrationParty ⟨.established, .ruledOut, .established, .ruledOut, .established⟩ = .established ∧
    deemedArbitrationParty ⟨.established, .ruledOut, .established, .ruledOut, .ruledOut⟩ = .ruledOut ∧
    deemedArbitrationParty ⟨.unverified, .established, .ruledOut, .ruledOut, .ruledOut⟩ = .unverified ∧
    arbitrationRightAfterFiling .established .ruledOut = .established := by decide +kernel

-- Both judgments concerned earlier contracts. Incidental or absent benefit cannot establish the former right.
example : commonLawRightMayBeInvoked courtOfSessionDecision engineYardContract
      (formerRightOnFormation .established .ruledOut .unverified) none = .ruledOut ∧
    commonLawRightMayBeInvoked sheriffDecision newHouseContract
      (formerRightOnFormation .established .ruledOut .unverified) none = .ruledOut ∧
    commonLawRightMayBeInvoked courtOfSessionDecision principalStart .established none = .ruledOut ∧
    commonLawRightMayBeInvoked courtOfSessionDecision engineYardContract .established none = .established ∧
    commonLawRightMayBeInvoked courtOfSessionDecision engineYardContract .established
      (some ⟨principalStart.addDays 1, .established⟩) = .ruledOut ∧
    commonLawRightMayBeInvoked principalStart engineYardContract .established
      (some ⟨principalStart.addDays 1, .established⟩) = .established ∧
    obligationForPrescription principalStart .established .ruledOut = .established ∧
    obligationForPrescription principalStart .ruledOut .established = .established := by decide +kernel
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--feed", type=Path, default=OUTPUT / "contract-rights-effects-asp.json")
    parser.add_argument("--order-feed", type=Path, default=OUTPUT / "contract-rights-effects-ssi.json")
    parser.add_argument("--court", type=Path, default=COURT)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    sources = OfficialSources(CACHE / "official", offline=True)
    result = verify(sources, json.loads(args.feed.read_bytes()), json.loads(args.order_feed.read_bytes()), args.court)
    args.output.mkdir(parents=True, exist_ok=True)
    proof = args.output / "ScottishThirdPartyRightsCases.lean"
    proof.write_text(proof_source(result), encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(proof)], check=True)
    receipt = {**result, "feed_sha256": digest(args.feed), "order_feed_sha256": digest(args.order_feed),
               "model_sha256": digest(MODEL), "script_sha256": digest(Path(__file__)),
               "proof": {"file": proof.name, "sha256": digest(proof)}}
    receipt = json.loads(json.dumps(receipt))
    require(args.expect is None or receipt == json.loads(args.expect.read_bytes()), "The Scottish contract receipt differs")
    json_file(args.output / "scottish-third-party-rights-sources.json", receipt)
    print("Verified fourteen statutory commencement dates, substantive worked cases and two reviewed judgments")


if __name__ == "__main__":
    main()
