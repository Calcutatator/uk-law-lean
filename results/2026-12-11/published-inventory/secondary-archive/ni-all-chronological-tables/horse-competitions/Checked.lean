import UKLaw.Legislation.NorthernIrelandHorseCompetitions

open UKLaw Std.Time UKLaw.Legislation.NorthernIrelandHorseCompetitions

private def boundaryDay : PlainDate := ⟨2020, 12, 31, by decide +kernel⟩

example : originalStart = ⟨1993, 1, 1, by decide +kernel⟩ ∧
    memberStateAmendmentMade = ⟨2019, 2, 21, by decide +kernel⟩ ∧
    prizeMoneyAmendmentStart = .established (.beginningOfDay boundaryDay) ∧
    memberStateAmendmentStart = .established (.at ⟨boundaryDay, 82800⟩) := by decide +kernel

example : numberLaidForRegistration 328 = some 328 ∧
    numberLaidForRegistration 329 = some 328 ∧
    ([328, 329].filterMap numberLaidForRegistration).eraseDups.length = 1 := by decide +kernel

private def breedingCompetition : CompetitionEvidence := ⟨.established, .established, .ruledOut, .ruledOut⟩
private def openCompetition : CompetitionEvidence := ⟨.established, .ruledOut, .ruledOut, .ruledOut⟩
private def prizeConditions : PrizeMoneyEvidence := ⟨.established, .established, .established⟩

example : competitionDutiesApply boundaryDay breedingCompetition = .ruledOut ∧
    competitionDutiesApply boundaryDay openCompetition = .established ∧
    checkedReservationConditions (boundaryDay.addDays (-1)) breedingCompetition prizeConditions 2000 = .ruledOut ∧
    checkedReservationConditions boundaryDay breedingCompetition prizeConditions 2000 = .established ∧
    checkedReservationConditions boundaryDay breedingCompetition prizeConditions 2001 = .ruledOut ∧
    checkedReservationConditions boundaryDay openCompetition prizeConditions 1000 = .ruledOut ∧
    checkedReservationConditions boundaryDay breedingCompetition
      { prizeConditions with throughBodyRecognisedForThisPurpose := .unverified } 2000 = .unverified := by decide +kernel

example : memberStateMeansAny ⟨boundaryDay, 82799⟩ = .established false ∧
    memberStateMeansAny ⟨boundaryDay, 82800⟩ = .established true ∧
    mustGiveWrittenRefusalReasons ⟨boundaryDay, 82799⟩ openCompetition .established .ruledOut .established = .ruledOut ∧
    mustGiveWrittenRefusalReasons ⟨boundaryDay, 82800⟩ openCompetition .established .ruledOut .established = .established ∧
    mustApplyNonDiscriminationRule ⟨boundaryDay, 82800⟩ openCompetition .established .ruledOut .established = .established :=
  by decide +kernel
