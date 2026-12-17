"""Check the 2022 Ground Rent Act model against its official wording and dates."""

import argparse
import json
import subprocess
from pathlib import Path

from .bulk import json_file
from .bulk_inputs import digest
from .clml_bulk import document_record
from .commencement_catalogue import enabling_sources, source_words
from .primary_2024_events import complete_changes
from .primary_cohort_events import checked, reference
from .primary_cohort_sources import WORK
from .primary_commencement import AS_OF
from .primary_scope import printed_date
from .provision_assessment import pinned
from .provision_commencement import day_term
from .recovered_appointments import require, text
from .sources import CACHE, LEG, OfficialSources

ACT = "ukpga/2022/1"
ORDER = "uksi/2022/694"
AMENDMENT = "ukpga/2023/36"
AMENDMENT_ORDER = "uksi/2023/1001"
AMENDMENT_APPOINTMENT = "regulation/2/y/xviii"
OWNERS = WORK / "2022/verified-primary-capture/sources.json"
ORDER_CHANGES = WORK / "2022/ground-rent/order-changes.json"
AMENDMENT_COHORT = Path("results/2026-12-11/primary-2023")
OUTPUT = Path("results/2026-12-11/primary-2022")
MODEL = Path("UKLaw/Legislation/GroundRent.lean")


def substantive_sources(sources, act):
    original = pinned(sources, act["original"])
    revised = sources.document(ACT, str(AS_OF))
    details = document_record(revised.root, AS_OF)
    require((details["act"], details["scope"], details["edition_selector"]) == (ACT, "whole", str(AS_OF)),
            "Expected the complete dated Ground Rent Act")
    prior, current = (source_words(capture, ACT) for capture in (original, revised))
    affected = {path for path in prior.keys() | current.keys() if prior.get(path) != current.get(path)}
    trust_paths = [path for path in current if path.startswith(("section/2/7A", "section/2/7B"))]
    require(affected == {"section/2/7/a", *trust_paths} and not any(p in prior for p in trust_paths),
            "The official editions have changes beyond the reviewed community land trust amendment")
    original_reference = ("the landlord under the lease is a community land trust within the meaning of "
                          "section 79 of the Housing and Regeneration Act 2008, or")
    require(prior["section/2/7/a"] == (original_reference,)
            and current["section/2/7/a"] == ("the landlord under the lease is a community land trust ..., or",),
            "The cross-reference change differs from the original and revised wording")
    selected = tuple(f"section/{n}/" for n in (1, 2, 3, 4, 5, 6, 9, 10, 11, 13, 14, 22, 25))
    selected += tuple(f"schedule/paragraph/{n}/" for n in (2, 3, 5))
    return {"original": act["original"], "dated": reference(revised), "effects": act["effects"],
            "current_passages": {p: " ".join(w) for p, w in current.items()
                                 if p in {"section/24", "schedule/paragraph/4"} or p.startswith(selected)},
            "original_community_land_trust": prior["section/2/7/a"][0],
            "inserted_trust_text": " ".join(block for path in trust_paths for block in current[path])}


def appointments(sources, order_changes, effects, inserted):
    order = sources.document(ORDER, "made")
    power, parents = enabling_sources(order)
    require(parents == [ACT] and "section 25(2) and (3)" in power, "The commencement regulation's enabling citation changed")
    terms = checked(order, ORDER, {
        "regulation/1/2": ("extend to England and Wales",),
        "regulation/3": ("Subject to regulation 4", "sections 1 to 19 of, and the Schedule to, the Act", "insofar as not already in force"),
        "regulation/4": ("Sections 1 to 19 of, and the Schedule to, the Act", "for the purposes of leases of retirement homes"),
    })
    general, = printed_date(terms["regulation/3"])
    retirement, = printed_date(terms["regulation/4"])
    require(not complete_changes(sources, order_changes), "The Ground Rent Act's commencement order has recorded later changes")
    for location, day in (("reg. 3", general), ("reg. 4", retirement)):
        targets = {row["affected_label"] for row in effects if row["type"] == "coming into force" and row["affecting_act"] == ORDER
                   and row["affecting_label"] == location and [stage["day"] for stage in row["stages"]] == [day]}
        require({f"s. {n}" for n in range(1, 7)} <= targets, f"The official changes feed gives a different stage at {location}")

    controls = json.loads((AMENDMENT_COHORT / "order-changes.json").read_bytes())["orders"]
    references = json.loads((AMENDMENT_COHORT / "source-capture.json").read_bytes())
    amendment = pinned(sources, references["acts"][AMENDMENT]["original"])
    amending_order = pinned(sources, references["orders"][AMENDMENT_ORDER])
    require(not complete_changes(sources, controls[AMENDMENT_ORDER]), "The trust amendment's commencement order changed")
    enabling, owners = enabling_sources(amending_order)
    require(owners == [AMENDMENT] and "section 46(3) and (4)" in enabling, "The trust amendment's enabling citation changed")
    amending_terms = checked(amendment, AMENDMENT, {
        "schedule/5/paragraph/49/2": ("omit", "within the meaning of section 79 of the Housing and Regeneration Act 2008"),
        "schedule/5/paragraph/49/3": ("After subsection (7) insert",),
    })
    insertion, = (node for node in amendment.root.iter(LEG + "P2") if node.get("id") == "schedule-5-paragraph-49-3")
    block, = insertion.iter(LEG + "BlockAmendment")
    require([node.findtext(LEG + "Pnumber") for node in block] == ["7A", "7B"]
            and " ".join(text(node) for node in block.iter(LEG + "Text")) == inserted,
            "The revised trust definition does not reproduce the enacted insertion")
    amending_timing = checked(amending_order, AMENDMENT_ORDER, {
        "regulation/2": ("The following provisions of the Act come into force on",),
        "regulation/2/y": ("in Schedule 5 (minor and consequential amendments)",),
        AMENDMENT_APPOINTMENT: ("paragraph 49.",),
    })
    trust_start, = printed_date(amending_timing["regulation/2"])
    later = [row for row in effects if row["type"] != "coming into force"]
    require(len(later) == 2 and {(row["affecting_label"], row["affected_label"], row["type"]) for row in later} == {
        ("Sch. 5 para. 49(2)", "s. 2(7)(a)", "words omitted"), ("Sch. 5 para. 49(3)", "s. 2(7A)(7B)", "inserted")},
        "The Ground Rent Act has additional substantive changes")
    require(all(row["affecting_act"] == AMENDMENT and
                [(stage["day"], [ref["path"] for ref in stage["commencing_refs"]]) for stage in row["stages"]
                 if not stage["prospective"]] == [(trust_start, [f"{AMENDMENT_ORDER}/{AMENDMENT_APPOINTMENT}"])]
                for row in later), "The changes feed gives different amending authority")
    return {"commencement_order": reference(order), "order_changes": order_changes, "appointment_passages": terms,
            "general_day": general, "retirement_day": retirement, "trust_definition_day": trust_start,
            "trust_amendment": reference(amendment), "trust_amendment_passages": amending_terms,
            "trust_appointment": reference(amending_order), "trust_appointment_passages": amending_timing,
            "trust_appointment_changes": controls[AMENDMENT_ORDER]}


def write_proof(output, evidence):
    path = output / "GroundRent.lean"
    path.write_text(f"""import UKLaw.Legislation.GroundRent

open Std.Time UKLaw UKLaw.GroundRent

private def noExceptions : Exceptions :=
  ⟨.ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .nonCorporate,
   .ruledOut, .established, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .established⟩

private def standard : LeaseFacts :=
  ⟨.established, .established, ⟨.established, .ruledOut, .ruledOut, .ruledOut⟩, .established,
   .established, generalStart, .noAgeRestriction, .none, .direct, noExceptions⟩

example : generalStart = {day_term(evidence['general_day'])} ∧ retirementHomesStart = {day_term(evidence['retirement_day'])} ∧
    newCommunityTrustDefinition = {day_term(evidence['trust_definition_day'])} ∧
    relevantCommencementDay (.minimumAge 54) = some generalStart ∧
    relevantCommencementDay (.minimumAge 55) = some retirementHomesStart := by decide +kernel

example : regulatedLease standard = .established ∧
    regulatedLease {{ standard with occupancyTerm := .minimumAge 55 }} = .ruledOut ∧
    regulatedLease {{ standard with occupancyTerm := .minimumAge 55, grantedOn := retirementHomesStart }} = .established ∧
    regulatedLease {{ standard with pursuantTo := .bindingContract (generalStart.addDays (-1)) }} = .ruledOut ∧
    regulatedLease {{ standard with pursuantTo := .optionOrFirstRefusalOnly }} = .established := by decide +kernel

private def regranted : LeaseFacts := {{ standard with
  premiumBesidesRent := .ruledOut
  grant := .deemedSurrenderAndRegrant .ruledOut (some (generalStart.addDays (-1))) }}

example : regulatedLease {{ standard with premiumBesidesRent := .ruledOut }} = .ruledOut ∧
    regulatedLease regranted = .established := by decide +kernel

private def trust : LandTrustFacts :=
  ⟨.established, .established, .established, .established, .established, .established, .established⟩

private def uncontrolledTrust : LandTrustFacts := {{ trust with designedForMemberControl := .ruledOut }}

example : exceptedLease (newCommunityTrustDefinition.addDays (-1))
      {{ noExceptions with landlordTrust := .facts .ruledOut trust }} = .ruledOut ∧
    exceptedLease newCommunityTrustDefinition {{ noExceptions with landlordTrust := .facts .ruledOut trust }} = .established ∧
    exceptedLease newCommunityTrustDefinition
      {{ noExceptions with landlordTrust := .facts .ruledOut uncontrolledTrust }} = .ruledOut := by decide +kernel

private def shared : SharedOwnershipFacts := ⟨.established, .ruledOut, .established⟩
private def oldLastDay : PlainDate := ⟨2025, 1, 31, by decide +kernel⟩
private def termEnd : PlainDate := ⟨2100, 1, 31, by decide +kernel⟩
private def replacementFacts : ReplacementFacts := ⟨.established, .established, .unverified, .established, oldLastDay, .established⟩

example : permittedRent standard shared .independent .tenant generalStart termEnd generalStart = .established .annualPeppercorn ∧
    permittedRent standard shared .independent .undividedRent generalStart termEnd generalStart = .established .anyRent ∧
    permittedRent standard {{ shared with tenantShareLessThanWhole := .ruledOut }} .independent .undividedRent
      generalStart termEnd generalStart = .established .annualPeppercorn := by decide +kernel

example : permittedRent standard shared (.replacement replacementFacts) .tenant generalStart termEnd oldLastDay =
      .established .tenantShareRentPayableUnderOriginalLeaseForPeriod ∧
    permittedRent standard shared (.replacement replacementFacts) .tenant generalStart termEnd (oldLastDay.addDays 1) =
      .established .annualPeppercorn ∧
    permittedRent standard shared (.replacement replacementFacts) .tenant oldLastDay termEnd oldLastDay =
      .needsEvidence .predecessorAuthority := by decide +kernel

example : failedToRefundInTime (generalStart.addDays 28) (.paid generalStart .noneByReview) = .ruledOut ∧
    failedToRefundInTime (generalStart.addDays 29) (.paid generalStart .noneByReview) = .established ∧
    failedToRefundInTime (generalStart.addDays 29) (.paid generalStart (.refundedOn (generalStart.addDays 28))) = .ruledOut ∧
    section3Breach (.established .annualPeppercorn) .established .established .none generalStart = .established ∧
    section3Breach (.established .anyRent) .established .established .none generalStart = .ruledOut := by decide +kernel

private def breach : ProposedPenaltyBreach := ⟨1, .established, .established, .ruledOut⟩

example : penaltyLimits [breach, breach] = .established ⟨500, 30000⟩ ∧
    penaltyLimits [breach, {{ breach with leaseIdentifier := 2 }}] = .established ⟨1000, 60000⟩ ∧
    penaltyLimits [{{ breach with alreadyPenalisedByAnotherAuthority := .established }}] = .outsideRule ∧
    penaltyLimits [{{ breach with occurredBeforeProposedPenaltyAndAfterAnyPriorPenaltyForSameLease := .ruledOut }}] =
      .outsideRule := by decide +kernel

example : lastDayForNoticeOfIntent generalStart ⟨2022, 8, 15, by decide +kernel⟩ =
      ⟨2023, 2, 14, by decide +kernel⟩ ∧
    lastDayForNoticeOfIntent generalStart ⟨2028, 7, 1, by decide +kernel⟩ =
      ⟨2028, 6, 29, by decide +kernel⟩ ∧
    lastDayForRepresentations generalStart = ⟨2022, 7, 27, by decide +kernel⟩ ∧
    firstDayForFinalDecision generalStart = ⟨2022, 7, 28, by decide +kernel⟩ ∧
    lastDayForCompliance generalStart = ⟨2022, 7, 28, by decide +kernel⟩ := by decide +kernel

private def recovery : RecoveryFacts := ⟨.established, .established, 1500, .ruledOut, .established⟩

example : recoveryPrincipal .authority recovery = .outsideRule ∧
    recoveryPrincipal .tribunal recovery = .established 1500 ∧
    recoveryPrincipal .tribunal {{ recovery with priorAuthorityOrder := .established }} = .outsideRule ∧
    cappedRecoveryInterest 1500 2000 = 1500 := by decide +kernel
""", encoding="utf-8")
    subprocess.run(["lake", "env", "lean", str(path)], check=True)
    return digest(path)


def verify(capture, order_changes, output):
    sources = OfficialSources(CACHE / "official", offline=True)
    manifest = json.loads(capture.read_bytes())
    require(manifest["audit_date"] == str(AS_OF), "The Ground Rent Act's review date differs")
    act = manifest["acts"][ACT]
    substance = substantive_sources(sources, act)
    terms = substance["current_passages"]
    require("that minimum age is not less than 55" in terms["section/25/5/b"]
            and "annual rent of one peppercorn" in terms["section/4/3"]
            and "28 days beginning with the day after its receipt" in terms["section/3/2/b"], "A modeled statutory threshold changed")
    require("£500" in terms["section/9/2/a"] and "£30,000" in terms["section/9/2/b"]
            and "6 years beginning with the day the breach occurs" in terms["schedule/paragraph/3/1/a"]
            and "6 months beginning with the day on which evidence comes" in terms["schedule/paragraph/3/1/b"]
            and "28 days beginning with the day" in terms["schedule/paragraph/4"]
            and "28 days beginning with the day after" in terms["schedule/paragraph/5/4"], "A modeled enforcement limit changed")
    timing = appointments(sources, json.loads(order_changes.read_bytes()), complete_changes(sources, act["effects"]),
                          substance["inserted_trust_text"])
    output.mkdir(parents=True, exist_ok=True)
    proof_hash = write_proof(output, timing)
    return {"as_of": str(AS_OF), "act": substance, "timing": timing,
            "model_sha256": digest(MODEL), "proof_sha256": proof_hash}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture", type=Path, default=OWNERS)
    parser.add_argument("--order-changes", type=Path, default=ORDER_CHANGES)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--expect", type=Path)
    args = parser.parse_args()
    receipt = verify(args.capture, args.order_changes, args.output)
    require(args.expect is None or receipt == json.loads(args.expect.read_bytes()), "The Ground Rent Act proof replay differs")
    json_file(args.output / "ground-rent-sources.json", receipt)
    print(f"Checked the Ground Rent Act rules against {len(receipt['act']['current_passages'])} statutory passages", flush=True)


if __name__ == "__main__":
    main()
