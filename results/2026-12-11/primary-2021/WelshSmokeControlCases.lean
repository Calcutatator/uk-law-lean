import UKLaw.Legislation.WelshSmokeControl

open Std.Time UKLaw.WelshSmokeControl UKLaw.EnvironmentActCommencement

private def july := welshSmokeReplacementStart

example : regime (welshSmokeProvisionsStart.addDays (-1)) = .earlierCleanAirRules ∧
    regime welshSmokeProvisionsStart = .environmentActFireplaceAndFuelAmendments ∧
    regime (july.addDays (-1)) = .environmentActFireplaceAndFuelAmendments ∧
    regime july = .civilPenaltyAndWelshFuelOffences := by decide +kernel

private def emission : Emission := ⟨july, .building, .buildingOccupier, .established, .established, .established, .ruledOut⟩

example : noticeOfIntentMayBeGiven emission = .established ∧
    noticeOfIntentMayBeGiven { emission with occurred := july.addDays (-1) } = .ruledOut ∧
    noticeOfIntentMayBeGiven { emission with candidate := .boilerOrPlantPossessor } = .ruledOut ∧
    noticeOfIntentMayBeGiven { emission with chimney := .mooredVessel } = .ruledOut ∧
    noticeOfIntentMayBeGiven { emission with smokeFoundOnBalanceOfProbabilities := .unverified } = .unverified ∧
    noticeOfIntentMayBeGiven { emission with exemptionDisappliesPenalty := .established } = .ruledOut := by decide +kernel

example : penaltyWithinStatutoryRange 174 = false ∧ penaltyWithinStatutoryRange 175 = true ∧
    penaltyWithinStatutoryRange 300 = true ∧ penaltyWithinStatutoryRange 301 = false := by decide +kernel

private def objection : Objection := ⟨july.addDays 28, .wrongLiablePerson, .established, .established, .established⟩

example : objectionMeetsRequirements july objection = .established ∧
    objectionMeetsRequirements july { objection with made := july } = .ruledOut ∧
    objectionMeetsRequirements july { objection with made := july.addDays 29 } = .ruledOut ∧
    objectionMeetsRequirements july { objection with knownNameAndAddressSupplied := .ruledOut } = .ruledOut := by
  decide +kernel

private def timely : PenaltyDecision := ⟨july, none, july.addDays 84, 175, .established, .established⟩

example : lastDayOfNoticePeriod july = ⟨2025, 8, 28, by decide +kernel⟩ ∧
    lastDecisionDay july none = ⟨2025, 10, 23, by decide +kernel⟩ ∧
    lastDecisionDay july (some (july.addDays 1)) = july.addDays 56 ∧
    finalNoticeMayBeGiven timely = .established ∧
    finalNoticeMayBeGiven { timely with decided := july.addDays 28 } = .ruledOut ∧
    finalNoticeMayBeGiven { timely with decided := july.addDays 85 } = .ruledOut ∧
    finalNoticeMayBeGiven { timely with qualifyingObjection := some (july.addDays 29) } = .unverified := by decide +kernel

example : permittedNoticeDelivery .established (.sentElectronically .ruledOut) = .ruledOut ∧
    permittedNoticeDelivery .established (.sentElectronically .established) = .established ∧
    permittedNoticeDelivery .ruledOut .handedToPerson = .ruledOut ∧
    finalNoticeSuspended .pending = .established ∧ finalNoticeSuspended .withdrawn = .ruledOut := by decide +kernel

example : unauthorisedFuelOffence july (.acquireForFireplace .established .established) .established .ruledOut = .ruledOut ∧
    unauthorisedFuelOffence july (.acquireForFireplace .established .ruledOut) .established .ruledOut = .established ∧
    unauthorisedFuelOffence july (.sellByRetailInWales .established .established .established)
      .established .ruledOut = .ruledOut ∧
    unauthorisedFuelOffence july (.sellByRetailInWales .established .established .ruledOut)
      .established .ruledOut = .established ∧
    unauthorisedFuelOffence july (.acquireForBuildingOrPlant .established) .established .established = .ruledOut := by
  decide +kernel

example : exemptionRegulationsPermitted .established .ruledOut .established = .established ∧
    exemptionRegulationsPermitted .established .ruledOut .ruledOut = .ruledOut ∧
    amendmentToObjectionGroundsPermitted .wales .welshMinisters .established .ruledOut .ruledOut .established =
      .established ∧
    amendmentToObjectionGroundsPermitted .england .welshMinisters .established .established .established .established =
      .ruledOut ∧
    amendmentToObjectionGroundsPermitted .england .secretaryOfState .established .established .established .ruledOut =
      .established := by decide +kernel
