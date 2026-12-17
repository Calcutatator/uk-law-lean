import UKLaw.Legislation.GroundRent

open Std.Time UKLaw UKLaw.GroundRent

private def noExceptions : Exceptions :=
  ⟨.ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .nonCorporate,
   .ruledOut, .established, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .established⟩

private def standard : LeaseFacts :=
  ⟨.established, .established, ⟨.established, .ruledOut, .ruledOut, .ruledOut⟩, .established,
   .established, generalStart, .noAgeRestriction, .none, .direct, noExceptions⟩

example : generalStart = ⟨2022, 6, 30, by decide +kernel⟩ ∧ retirementHomesStart = ⟨2023, 4, 1, by decide +kernel⟩ ∧
    newCommunityTrustDefinition = ⟨2023, 9, 20, by decide +kernel⟩ ∧
    relevantCommencementDay (.minimumAge 54) = some generalStart ∧
    relevantCommencementDay (.minimumAge 55) = some retirementHomesStart := by decide +kernel

example : regulatedLease standard = .established ∧
    regulatedLease { standard with occupancyTerm := .minimumAge 55 } = .ruledOut ∧
    regulatedLease { standard with occupancyTerm := .minimumAge 55, grantedOn := retirementHomesStart } = .established ∧
    regulatedLease { standard with pursuantTo := .bindingContract (generalStart.addDays (-1)) } = .ruledOut ∧
    regulatedLease { standard with pursuantTo := .optionOrFirstRefusalOnly } = .established := by decide +kernel

private def regranted : LeaseFacts := { standard with
  premiumBesidesRent := .ruledOut
  grant := .deemedSurrenderAndRegrant .ruledOut (some (generalStart.addDays (-1))) }

example : regulatedLease { standard with premiumBesidesRent := .ruledOut } = .ruledOut ∧
    regulatedLease regranted = .established := by decide +kernel

private def trust : LandTrustFacts :=
  ⟨.established, .established, .established, .established, .established, .established, .established⟩

private def uncontrolledTrust : LandTrustFacts := { trust with designedForMemberControl := .ruledOut }

example : exceptedLease (newCommunityTrustDefinition.addDays (-1))
      { noExceptions with landlordTrust := .facts .ruledOut trust } = .ruledOut ∧
    exceptedLease newCommunityTrustDefinition { noExceptions with landlordTrust := .facts .ruledOut trust } = .established ∧
    exceptedLease newCommunityTrustDefinition
      { noExceptions with landlordTrust := .facts .ruledOut uncontrolledTrust } = .ruledOut := by decide +kernel

private def shared : SharedOwnershipFacts := ⟨.established, .ruledOut, .established⟩
private def oldLastDay : PlainDate := ⟨2025, 1, 31, by decide +kernel⟩
private def termEnd : PlainDate := ⟨2100, 1, 31, by decide +kernel⟩
private def replacementFacts : ReplacementFacts := ⟨.established, .established, .unverified, .established, oldLastDay, .established⟩

example : permittedRent standard shared .independent .tenant generalStart termEnd generalStart = .established .annualPeppercorn ∧
    permittedRent standard shared .independent .undividedRent generalStart termEnd generalStart = .established .anyRent ∧
    permittedRent standard { shared with tenantShareLessThanWhole := .ruledOut } .independent .undividedRent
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
    penaltyLimits [breach, { breach with leaseIdentifier := 2 }] = .established ⟨1000, 60000⟩ ∧
    penaltyLimits [{ breach with alreadyPenalisedByAnotherAuthority := .established }] = .outsideRule ∧
    penaltyLimits [{ breach with occurredBeforeProposedPenaltyAndAfterAnyPriorPenaltyForSameLease := .ruledOut }] =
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
    recoveryPrincipal .tribunal { recovery with priorAuthorityOrder := .established } = .outsideRule ∧
    cappedRecoveryInterest 1500 2000 = 1500 := by decide +kernel
