import UKLaw.Legislation.ScottishDomesticAbuseHousing

open Std.Time UKLaw UKLaw.ScottishDomesticAbuseHousing

private def august : PlainDate := ⟨2026, 8, 1, by decide +kernel⟩
private def october : PlainDate := ⟨2026, 10, 5, by decide +kernel⟩

example : commencementThroughSnapshot 2 .partTwoHousing = some august ∧
    commencementThroughSnapshot 2 .other = none ∧
    commencementThroughSnapshot 3 .partTwoHousing = some august ∧
    commencementThroughSnapshot 3 .other = none ∧
    commencementThroughSnapshot 4 .other = none ∧
    commencementThroughSnapshot 22 .other = some august ∧
    commencementThroughSnapshot 21 .other = some ⟨2021, 5, 6, by decide +kernel⟩ := by decide +kernel

example : abusiveBehaviour ⟨.ruledOut, .established, .ruledOut, .ruledOut, .ruledOut⟩ = .established ∧
    abusiveBehaviour ⟨.ruledOut, .ruledOut, .established, .ruledOut, .established⟩ = .established ∧
    abusiveBehaviour ⟨.ruledOut, .ruledOut, .ruledOut, .established, .established⟩ = .ruledOut ∧
    abusiveBehaviour ⟨.unverified, .ruledOut, .ruledOut, .ruledOut, .ruledOut⟩ = .unverified := by decide +kernel

private def sole : Ground :=
  ⟨.established, .soleTenant, .formerSpouseOrCivilPartner, .established, .established,
    .established, .established, .ruledOut⟩

private def joint : Ground :=
  { sole with
    tenancy := .jointTenantsIncludingProtectedPerson
    landlordSeeksPossessionToGrantTenancyToProtectedPerson := .ruledOut
    landlordSeeksEndOfAbusiveJointTenantsInterest := .established }

example : groundAvailable august .recoverPossession sole = .established ∧
    groundAvailable august .terminateJointTenantsInterest sole = .ruledOut ∧
    groundAvailable august .terminateJointTenantsInterest joint = .established ∧
    groundAvailable (august.addDays (-1)) .recoverPossession sole = .ruledOut ∧
    groundAvailable august .terminateJointTenantsInterest { joint with relationship := .cohabitationAsSpouses .unverified } =
      .unverified ∧
    groundAvailable august .recoverPossession { sole with protectedPersonWishesToRemain := .ruledOut } = .ruledOut := by
  decide +kernel

example : qualifyingOccupier august ⟨.established, .established, .ruledOut, .ruledOut, .ruledOut⟩ = .established ∧
    qualifyingOccupier (august.addDays (-1)) ⟨.established, .established, .ruledOut, .ruledOut, .ruledOut⟩ = .ruledOut ∧
    qualifyingOccupier august ⟨.ruledOut, .established, .established, .ruledOut, .ruledOut⟩ = .ruledOut := by
  decide +kernel

private def notice : LandlordNotice :=
  ⟨august, august.addDays 28, august.addDays 25, .established, .established, .established⟩

example : noticeSupportsRaising (august.addDays 28) notice = .established ∧
    noticeSupportsRaising (august.addDays 30) { notice with firstDaySpecified := august.addDays 27 } = .ruledOut ∧
    noticeSupportsRaising (august.addDays 27) notice = .ruledOut ∧
    noticeSupportsRaising (august.addDays 30)
      { notice with dateTenancyCouldOtherwiseEndByNoticeToQuit := august.addDays 29 } = .ruledOut ∧
    noticeSupportsRaising (august.addDays 28) { notice with servedOnTenantAndAllQualifyingOccupiers := .unverified } =
      .unverified := by decide +kernel

private def conviction : PlainDate := ⟨2025, 8, 2, by decide +kernel⟩
private def conditions : OrderConditions :=
  ⟨.established, .established, .ruledOut, .established, .noAppeal conviction⟩

example : servedInConvictionWindow august (.noAppeal conviction) = .established ∧
    servedInConvictionWindow (august.addDays 1) (.noAppeal conviction) = .ruledOut ∧
    servedInConvictionWindow (august.addDays 1) (.dismissedOrAbandoned ⟨2025, 8, 3, by decide +kernel⟩) = .established ∧
    servedInConvictionWindow august .convictionSetAside = .ruledOut ∧
    servedInConvictionWindow august .pendingOrUnresolved = .unverified := by decide +kernel

example : orderRequired (groundAvailable august .terminateJointTenantsInterest joint) august conditions = .established ∧
    orderRequired .established (august.addDays 1) conditions = .ruledOut ∧
    orderRequired .established (august.addDays 1) { conditions with reasonableInLightOfRiskOfFurtherAbuse := .established } =
      .established ∧
    orderRequired .established august { conditions with caseCanProceedAfterAdjournmentAndOtherApplicableRights := .ruledOut } =
      .ruledOut := by decide +kernel

example : tenancyOfferRequired .established .ruledOut = .established ∧
    tenancyOfferRequired .established .established = .ruledOut ∧
    tenancyOfferRequired .ruledOut .ruledOut = .ruledOut ∧
    tenancyOfferRequired .established .unverified = .unverified ∧
    lastDayToOfferTenancy august = ⟨2026, 8, 29, by decide +kernel⟩ := by decide +kernel

example : includedByAddedSummaryCauseRule august .terminateJointTenantsInterest 500000 = true ∧
    includedByAddedSummaryCauseRule august .terminateJointTenantsInterest 500001 = false ∧
    includedByAddedSummaryCauseRule august .recoverPossession 500000 = false ∧
    newClaimForm august .terminateJointTenantsInterest = none ∧
    newClaimForm october .terminateJointTenantsInterest = some .termination3zb ∧
    newClaimForm october .recoverPossession = some .possession3za := by decide +kernel

example : removalPowerDisapplied august ⟨.established, .established, .ruledOut, .ruledOut, .ruledOut⟩ = .established ∧
    removalPowerDisapplied august ⟨.established, .ruledOut, .established, .established, .ruledOut⟩ = .established ∧
    removalPowerDisapplied august ⟨.established, .ruledOut, .established, .established, .established⟩ = .ruledOut ∧
    removalPowerDisapplied august ⟨.ruledOut, .established, .ruledOut, .ruledOut, .ruledOut⟩ = .ruledOut := by
  decide +kernel
