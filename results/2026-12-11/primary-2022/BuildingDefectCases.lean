import UKLaw.Legislation.BuildingDefects

open Std.Time UKLaw UKLaw.BuildingDefects

private def pastCompletion : PlainDate := ⟨2010, 7, 1, by decide +kernel⟩
private def repairDay : PlainDate := ⟨2020, 5, 5, by decide +kernel⟩
private def lastForPremises : PlainDate := ⟨2040, 7, 1, by decide +kernel⟩
private def firstGraceDay : PlainDate := ⟨1992, 6, 28, by decide +kernel⟩
private def beforeGraceWindow : PlainDate := ⟨1992, 6, 27, by decide +kernel⟩
private def graceLast : PlainDate := ⟨2023, 6, 27, by decide +kernel⟩
private def noon (d : PlainDate) : CivilInstant := ⟨d, 43200⟩

private def defectClaim : LimitationEvidence := {
  entitledOn := pastCompletion
  accruedAt := noon pastCompletion
  dateToTest := repairDay
  settledOrFinallyDeterminedBeforeReform := .ruledOut
  barredButForRetrospectivity := .established
  courtFindsDismissalNecessaryForDefendantRights := .ruledOut
  adjustment := .noneApplies
}

-- A repair-cost claim can depend on the older section 1 time bar. Its
-- independent time limit and the reasonableness of historic conduct are
-- separate questions. The dates instantiate the holding.
example :
    ordinaryLastDay defectClaim.accruedAt 6 = some ⟨2016, 7, 1, by decide +kernel⟩ ∧
    limitation .underlyingSection1TimeBarInRepairCostProceedings defectClaim = .withinPeriod lastForPremises ∧
    limitation .independentTimeBarForRelatedAction defectClaim = .outsideSection4BQuestion ∧
    limitation .reasonablenessOfEarlierConduct defectClaim = .outsideSection4BQuestion := by decide +kernel

example :
    yearsAllowed .newDwelling (reformDay.addDays (-1)) = 30 ∧
    yearsAllowed .newDwelling reformDay = 15 ∧
    yearsAllowed .existingDwelling reformDay = 15 ∧
    initialLastDay = graceLast ∧
    unadjustedLastDay .newDwelling firstGraceDay (noon firstGraceDay) = some graceLast ∧
    unadjustedLastDay .newDwelling beforeGraceWindow (noon beforeGraceWindow) =
      some ⟨2022, 6, 27, by decide +kernel⟩ := by decide +kernel

example :
    ordinaryLastDay (CivilInstant.beginningOfDay pastCompletion) 30 =
      some ⟨2040, 6, 30, by decide +kernel⟩ ∧
    ordinaryLastDay (noon pastCompletion) 30 = some lastForPremises := by decide +kernel

example :
    limitation (.direct .newDwelling) { defectClaim with dateToTest := lastForPremises } =
      .withinPeriod lastForPremises ∧
    limitation (.direct .newDwelling) { defectClaim with dateToTest := lastForPremises.addDays 1 } =
      .periodExpired lastForPremises ∧
    limitation (.direct .newDwelling) { defectClaim with settledOrFinallyDeterminedBeforeReform := .established } =
      .earlierSettlementOrDeterminationPreserved ∧
    limitation (.direct .newDwelling) { defectClaim with courtFindsDismissalNecessaryForDefendantRights := .established } =
      .dismissToProtectConventionRights ∧
    limitation (.direct .buildingRegulationsBreach)
      { defectClaim with buildingActActionableProvisionInForce := .ruledOut } =
      .noOperativeBuildingActActionEstablished .ruledOut := by decide +kernel

private def architectForDeveloper : NewDwellingWork :=
  ⟨.established, .ruledOut, .ruledOut, .established, .ruledOut⟩

private def claddingWorks : ExistingBuildingWork :=
  ⟨.established, .established, .ruledOut, .ruledOut, .established, .ruledOut, .ruledOut, some (noon reformDay)⟩

example :
    newDwellingDuty .england architectForDeveloper = .established ∧
    newDwellingDuty .scotland architectForDeveloper = .ruledOut ∧
    existingDwellingDuty .wales claddingWorks = .established ∧
    existingDwellingDuty .wales { claddingWorks with completedAt := some (CivilInstant.beginningOfDay reformDay) } =
      .ruledOut ∧
    existingDwellingDuty .wales { claddingWorks with workProvidesThisDwelling := .established } =
      .ruledOut := by decide +kernel

private def followedDirections : WorkPerformance :=
  ⟨.established, .ruledOut, .ruledOut, .established, .established, .established, .ruledOut⟩

example :
    compliedWithDuty followedDirections = .established ∧
    compliedWithDuty { followedDirections with breachedDutyToWarnClient := .established } = .ruledOut ∧
    compliedWithDuty { followedDirections with receivedInstructionsBeyondAgreementToSpecification := .ruledOut } =
      .ruledOut ∧
    deemedAccrual (.claimAboutLaterRectificationBySameWorker (noon pastCompletion) (noon repairDay)) =
      some (noon repairDay) := by decide +kernel

private def contribution : ContributionFacts :=
  ⟨.compensatoryRepairInKind (noon repairDay), .established, .ruledOut, .unverified, .established, .ruledOut⟩

example :
    contributionPrerequisites contribution = .established ∧
    ordinaryContributionLastDay contribution.payment = some ⟨2022, 5, 5, by decide +kernel⟩ ∧
    contributionPrerequisites { contribution with payment := .noPaymentMadeOrderedOrAgreed } = .ruledOut ∧
    contributionPrerequisites { contribution with
      rightAgainstOtherPartyExtinguishedByLimitationOrPrescription := .established } = .ruledOut := by decide +kernel
