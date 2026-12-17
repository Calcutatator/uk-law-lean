import UKLaw
import UKLaw.Judgments.AuthorityTests
import UKLaw.Legislation.AppointmentTransitionTests

open Std.Time UKLaw
open UKLaw.Interpretation

namespace CommencementEvidenceTests

open ProvisionCommencement

private def auditDay : PlainDate := ⟨2026, 12, 11, by decide⟩

theorem recordedProspectiveStageDoesNotHaveACommencementDate :
    recordedStageBy auditDay ⟨none, false, true, .unspecified, false⟩ = .undatedProspective := by
  decide +kernel

theorem aDatedPartCanCommenceWithoutTheWhole :
    recordedStageBy auditDay ⟨some ⟨2026, 11, 6, by decide⟩, false, false, .qualified, false⟩ =
      .datedQualifiedStage := by
  decide +kernel

theorem territorialQualificationDoesNotBecomeWholeCommencement :
    recordedStageBy auditDay ⟨some ⟨2024, 11, 4, by decide⟩, false, false, .whole, true⟩ =
      .datedQualifiedStage := by
  decide +kernel

theorem futureStageCannotProveCommencementByAuditDay :
    recordedStageBy auditDay ⟨some ⟨2027, 4, 1, by decide⟩, false, false, .remainder, false⟩ =
      .futureDatedStage := by
  decide +kernel

theorem conflictingProspectiveMarkNeedsSeparateChecking :
    recordedStageBy auditDay ⟨some ⟨2025, 4, 3, by decide⟩, false, true, .whole, false⟩ =
      .conflictingDate := by
  decide +kernel

theorem undatedWholeMarkDoesNotEstablishWhenItStarted :
    recordedStageBy auditDay ⟨none, false, false, .whole, false⟩ = .missingDate := by
  decide +kernel

end CommencementEvidenceTests

namespace Finance2025PillarTwoTests

open UKLaw.Finance2025.PillarTwo

private def beforeAssent : PlainDate := ⟨2025, 3, 19, by decide +kernel⟩
private def auditDay : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩
private def beforeRegime : PlainDate := ⟨2023, 12, 30, by decide +kernel⟩
private def dayBeforeOrdinaryPeriod : PlainDate := ⟨2024, 12, 30, by decide +kernel⟩
private def aware : PlainDate := ⟨2025, 4, 1, by decide +kernel⟩
private def daySixty : PlainDate := ⟨2025, 5, 30, by decide +kernel⟩
private def daySixtyOne : PlainDate := ⟨2025, 5, 31, by decide +kernel⟩
private def late (given : PlainDate) : Consent := ⟨.ruledOut, .written aware given .established⟩

private def noConsentsNeeded : Consents := ⟨true, []⟩

private def exampleElection : ElectionFacts := {
  subject := .multinationalGroup
  elector := .filingMember
  authorizedForSubject := .established
  made := amendmentAssent
  firstFiling := .filed amendmentAssent
  domesticConsents := noConsentsNeeded
  responsibleMemberConsents := noConsentsNeeded
}

theorem firstPeriodAndAssentHaveDifferentJobs :
    targetWording .section220Subsection2
      {asOf := ⟨2023, 7, 10, by decide +kernel⟩, begins := firstPeriod} = .earlierActNotEnacted ∧
    targetWording .section220Subsection2 {asOf := beforeAssent, begins := firstPeriod} = .beforeOmission ∧
    targetWording .section220Subsection2 {asOf := amendmentAssent, begins := firstPeriod} = .omittedBy2025Act ∧
    targetWording .section220Subsection2 {asOf := auditDay, begins := beforeRegime} = .outsidePart3Periods := by
  decide +kernel

theorem section201RequiresElectionOnlyForEarlierPeriods :
    targetWording .section201Subsection4 {asOf := auditDay, begins := firstPeriod} = .needsElectionEvidence ∧
    targetWording .section201Subsection4 {asOf := auditDay, begins := ordinaryAmendmentPeriod} = .omittedBy2025Act ∧
    targetWording .section201Subsection4
      {asOf := auditDay, begins := dayBeforeOrdinaryPeriod, retrospection := .noElection} = .beforeOmission := by
  decide +kernel

theorem filingOnSameDayAllowsTheEarlierRule :
    validElection auditDay (.election exampleElection) = .established ∧
    targetWording .section201Subsection4
      {asOf := auditDay, begins := firstPeriod, retrospection := .election exampleElection} = .omittedBy2025Act := by
  decide +kernel

theorem unauthorizedOrLateElectionDoesNotMoveTheCutoff :
    validElection auditDay (.election {exampleElection with elector := .qualifyingEntity}) = .ruledOut ∧
    validElection auditDay (.election {exampleElection with firstFiling := .filed beforeAssent}) = .ruledOut ∧
    validElection auditDay (.election {exampleElection with firstFiling := .unknown}) = .unverified := by
  decide +kernel

theorem unknownAndMissingConsentRecordsAreDistinguished :
    validElection auditDay (.election {exampleElection with responsibleMemberConsents := ⟨false, []⟩}) =
      .unverified ∧
    validElection auditDay (.election {exampleElection with domesticConsents := ⟨true, [⟨.ruledOut, .noConsent⟩]⟩}) =
      .ruledOut := by
  decide +kernel

theorem missingConsentCanBeTreatedAsEarlierOnlyWithinTheStatutoryWindow :
    validElection auditDay (.election {exampleElection with domesticConsents := ⟨true, [late aware]⟩}) = .established ∧
    validElection auditDay (.election {exampleElection with domesticConsents := ⟨true, [late daySixty]⟩}) =
      .established ∧
    validElection auditDay (.election {exampleElection with domesticConsents := ⟨true, [late daySixtyOne]⟩}) =
      .ruledOut ∧
    validElection aware (.election {exampleElection with domesticConsents := ⟨true, [late daySixty]⟩}) =
      .ruledOut := by
  decide +kernel

theorem curingConsentNeedsReasonableBeliefAtTheTime :
    validElection auditDay (.election {exampleElection with domesticConsents :=
      ⟨true, [⟨.ruledOut, .written aware daySixty .unverified⟩]⟩}) = .unverified ∧
    validElection auditDay (.election {exampleElection with domesticConsents :=
      ⟨true, [⟨.ruledOut, .written aware daySixty .ruledOut⟩]⟩}) = .ruledOut := by
  decide +kernel

theorem theParagraph47AccrualCutoffConcernsOnlyItsFirstSubparagraph :
    timingFor ⟨47, ["1"]⟩ = some .firstPeriodWithAccrualCutoff ∧
    timingFor ⟨47, ["3"]⟩ = some .firstPeriod ∧
    amendmentApplies .firstPeriodWithAccrualCutoff
      {asOf := auditDay, begins := firstPeriod, accrual := .disqualifiedTaxExpense accrualCutoff} = .established ∧
    amendmentApplies .firstPeriodWithAccrualCutoff
      {asOf := auditDay, begins := firstPeriod, accrual := .disqualifiedExpense ⟨2024, 3, 13, by decide +kernel⟩} =
      .ruledOut := by
  decide +kernel

theorem paragraph51DeemedCommencementDoesNotSubstituteForThePeriodGate :
    deemedCommencement .firstPeriodWithDeemedCommencement auditDay = some specifiedTerritoryDeemedDate ∧
    deemedCommencement .firstPeriodWithDeemedCommencement beforeAssent = none ∧
    timingFor ⟨51, ["3", "b", "iii"]⟩ = some .firstPeriod ∧
    amendmentApplies .firstPeriodWithDeemedCommencement {asOf := auditDay, begins := beforeRegime} = .ruledOut := by
  decide +kernel

theorem paragraph39ContainsThreeDifferentTimingRules :
    timingFor ⟨39, ["a"]⟩ = some .ordinaryPeriod ∧
    timingFor ⟨39, ["d"]⟩ = some .firstPeriod ∧
    timingFor ⟨39, ["e"]⟩ = some .electionMayChangePeriod := by
  decide +kernel

end Finance2025PillarTwoTests

theorem modernParliamentaryCalendarYearSufficesForRuleChoice :
    PrimaryInventory.registeredRoute "ukpga/1969/24" true (.withinYear 1969) .unverified =
      .established (.standard .parliamentAct) := by
  decide +kernel

theorem scottish2010YearByItselfCannotChooseSide :
    PrimaryInventory.registeredRoute "asp/2010/1" true (.withinYear 2010) .unverified =
      .needsEvidence .enactmentDate := by
  decide +kernel

theorem welsh2020YearSufficesForJanuaryCutover :
    PrimaryInventory.registeredRoute "asc/2020/1" true (.withinYear 2020) .unverified =
      .established (.standard .welshAct) := by
  decide +kernel

theorem yearDoesNotEstablishDefaultAssentDay :
    Scope.primaryCommencement .parliament (.withinYear 1969) .ruledOut .noProvision =
      .needsEvidence .enactmentDate := by
  decide +kernel

theorem ambiguousCalendarAliasDoesNotSelectARule :
    PrimaryInventory.registeredRoute "ukpga/1955/19" false (.withinYear 1955) .unverified =
      .needsEvidence .legislativeIdentity := by
  decide +kernel

theorem churchAssemblyMeasureAfterMay1925UsesSection4 :
    PrimaryInventory.registeredRoute "ukcm/Geo5/15-16/999" true (.day ⟨1925, 5, 29, by decide⟩)
      .churchAssembly = .established (.standard .parliamentAct) := by
  decide +kernel

theorem churchAssemblyMeasureOnExcludedDayDoesNotUseSection4 :
    PrimaryInventory.registeredRoute "ukcm/Geo5/15-16/1" true (.day ⟨1925, 5, 28, by decide⟩)
      .churchAssembly = .outsideRule := by
  decide +kernel

namespace ScottishHospitalTests

open ScottishHospitalAppeals

theorem januaryCommencementWasLimitedToRegulations :
    chapterCommencement .makingSection268Regulations =
      .established (.beginningOfDay ⟨2006, 1, 6, by decide⟩) ∧
    chapterCommencement .makingSection273Regulations =
      .established (.beginningOfDay ⟨2006, 1, 6, by decide⟩) ∧
    chapterCommencement .remainingPurposes =
      .established (.beginningOfDay ⟨2006, 5, 1, by decide⟩) := by
  decide +kernel

theorem necessaryPreparationsWereAuthorisedBeforeExpressAppointment :
    formerDefinitionRegulationPowerAt (.beginningOfDay ⟨2005, 6, 1, by decide⟩)
      .givingFullEffect .established = .established true := by
  decide +kernel

theorem noEarlyAuthorityInTheAbsenceOfAssent :
    formerDefinitionRegulationPowerAt (.beginningOfDay ⟨2003, 4, 24, by decide⟩)
      .givingFullEffect .established = .established false := by
  decide +kernel

theorem earlyExerciseRequiresEvidenceOfNecessityOrExpediency :
    formerDefinitionRegulationPowerAt (.beginningOfDay ⟨2005, 6, 1, by decide⟩)
      .givingFullEffect .unverified = .needsEvidence .preparatoryNecessity := by
  decide +kernel

theorem commencementDidNotMakeFormerApplicationUsable :
    formerApplicationAt (.beginningOfDay ⟨2006, 5, 1, by decide⟩) .ruledOut .ruledOut =
      .established .inForceWithoutRequiredDefinitions := by
  decide +kernel

theorem partialDefinitionDoesNotOpenTheApplication :
    formerApplicationAt (.beginningOfDay ⟨2006, 6, 1, by decide⟩) .established .ruledOut =
      .established .inForceWithoutRequiredDefinitions := by
  decide +kernel

theorem unknownDefinitionsAreNotAssumedMissing :
    formerApplicationAt (.beginningOfDay ⟨2006, 6, 1, by decide⟩) .unverified .established =
      .needsEvidence .implementingRegulations := by
  decide +kernel

theorem oldRegulatoryQualificationsCeasedForNewApplicationsAtReform :
    formerApplicationAt (.beginningOfDay ⟨2015, 11, 16, by decide⟩) .established .established =
      .outsideRule := by
  decide +kernel

theorem ministersMissedDeadlineAndHadStillNotLaidDraftsAtJudgment :
    draftLayingComplianceAt (.beginningOfDay ⟨2012, 11, 28, by decide⟩) .notYetLaid =
      .established .missedDeadlineAndStillNotLaid := by
  decide +kernel

theorem laterDraftsDoNotEraseTheHistoricFailure :
    draftLayingComplianceAt (.beginningOfDay ⟨2012, 11, 29, by decide⟩)
      (.bothLaidAt (.beginningOfDay ⟨2010, 6, 1, by decide⟩)) =
      .established .laidLate := by
  decide +kernel

theorem amendedHospitalListIncludesOnlyRohallionMediumSecureService :
    qualifyingHospitalAt (.beginningOfDay ⟨2026, 12, 11, by decide⟩) .rohallionMediumSecure =
      .established true ∧
    qualifyingHospitalAt (.beginningOfDay ⟨2026, 12, 11, by decide⟩) .rohallionLowSecure =
      .established false := by
  decide +kernel

theorem foxgroveQualificationStartsOn28November2023 :
    qualifyingHospitalAt (.beginningOfDay ⟨2023, 11, 27, by decide⟩) .foxgrove = .established false ∧
    qualifyingHospitalAt (.beginningOfDay ⟨2023, 11, 28, by decide⟩) .foxgrove = .established true := by
  decide +kernel

theorem section17AllowsEarlyMakingButPreventsEarlyEffect :
    section17Regulations (.beginningOfDay ⟨2015, 10, 29, by decide⟩)
      (.beginningOfDay ⟨2015, 11, 15, by decide⟩) = .established .tooEarlyToCommence ∧
    section17Regulations (.beginningOfDay ⟨2015, 10, 29, by decide⟩)
      (.beginningOfDay ⟨2015, 11, 16, by decide⟩) = .established .mayBeMadeWithAffirmativeProcedure := by
  decide +kernel

end ScottishHospitalTests

/-- Terrorism (Protection of Premises) Act 2025 s. 37(2)(a).
    The listed provisions commence for regulation-making at the beginning of the day of Royal Assent. -/
theorem terrorismActRegulationsStartAtBeginningOfAssentDay :
    commencement1978 .parliamentAct (some SourceDates.terrorismAssent)
      (.specifiedDay SourceDates.terrorismAssent) =
        .established (.beginningOfDay ⟨2025, 4, 3, by decide⟩) := by
  decide +kernel

/-- Inco Europe concerns a High Court decision to stay proceedings under s. 9 in England and
    Wales. The House of Lords held that the special statutory restriction did not apply. -/
theorem incoStayIsOutsideSpecialRestriction :
    Arbitration.appealRestrictionAt ⟨2000, 3, 9, by decide⟩ .englandAndWales
      (.court none .unverified) .stayUnderSection9 .unverified =
      .established ⟨.former, .doesNotRestrictOrdinaryAppeals⟩ := by
  decide +kernel

/-- In the absence of a commencement provision, a modern Act of the Scottish Parliament
    uses the next day, including across a year boundary. -/
theorem scottishDefaultStartsOnFollowingDay :
    commencementFor .scottishParliamentAct .established (some ⟨2025, 12, 31, by decide⟩)
      .noProvision = .established (.beginningOfDay ⟨2026, 1, 1, by decide⟩) := by
  decide +kernel

/-- A remedy for a right already accrued under a temporary enactment can still be enforced
    after it expires under the s. 16 default, in the absence of a contrary intention. -/
theorem expiryDoesNotRemoveRemedyForAccruedRight :
    savings1978 .established .ruledOut .expiryOfTemporaryEnactment
      (.beginningOfDay ⟨2025, 6, 1, by decide⟩) (.beginningOfDay ⟨2025, 7, 1, by decide⟩)
      (.investigationProceedingOrRemedy .remedy
        (.accrued .right (some (.beginningOfDay ⟨2025, 5, 31, by decide⟩)))) =
      .established .mayInstituteContinueOrEnforce := by
  decide +kernel

/-- S.I. 2026/1128 reg. 2(a) makes a specific appointment in relation to England. -/
theorem englishLeaseholdRegulationMakingIsAppointedFirst :
    Leasehold.section54Appointment .england .makingSection20BRegulations .unverified =
      .established (.beginningOfDay ⟨2026, 11, 6, by decide⟩) := by
  decide +kernel

/-- The remainder starts on the day in reg. 3(b), so far as it is still to commence. -/
theorem englishLeaseholdRemainderIsAppointedSeparately :
    Leasehold.section54Appointment .england .otherPurposes .ruledOut =
      .established (.beginningOfDay ⟨2027, 4, 1, by decide⟩) := by
  decide +kernel

/-- The English order does not answer the same question about Wales. -/
theorem englishLeaseholdAppointmentDoesNotApplyToWales :
    Leasehold.section54Appointment .wales .makingSection20BRegulations .unverified =
      .outsideRule := by
  decide +kernel

theorem englishLeaseholdRemainderRequiresEarlierCommencementEvidence :
    Leasehold.section54Appointment .england .otherPurposes .unverified =
      .needsEvidence .earlierCommencement := by
  decide +kernel

theorem englishLeaseholdRemainderExcludesPurposesAlreadyCommenced :
    Leasehold.section54Appointment .england .otherPurposes .established =
      .outsideRule := by
  decide +kernel

private def lastDayBeforeArbitrationAmendment : PlainDate := ⟨2025, 7, 31, by decide +kernel⟩
private def firstDayOfArbitrationAmendment : PlainDate := ⟨2025, 8, 1, by decide +kernel⟩

-- These are synthetic proceedings on either side of the actual statutory boundary.
theorem earlierArbitrationIsSaved :
    Arbitration.versionAt firstDayOfArbitrationAmendment
      (.arbitration (some lastDayBeforeArbitrationAmendment)) .ruledOut =
      .established .former := by
  decide +kernel

theorem laterCourtProceedingConnectedToEarlierAwardIsSaved :
    Arbitration.versionAt firstDayOfArbitrationAmendment
      (.court (some firstDayOfArbitrationAmendment)
        (.awardInArbitration (some lastDayBeforeArbitrationAmendment))) .ruledOut =
      .established .former := by
  decide +kernel

theorem earlierCourtProceedingIsSavedWithoutEvidenceOfItsConnection :
    Arbitration.versionAt firstDayOfArbitrationAmendment
      (.court (some lastDayBeforeArbitrationAmendment) .unverified) .ruledOut =
      .established .former := by
  decide +kernel

theorem unconnectedProceedingStartingOnAmendmentDayUsesNewRestriction :
    Arbitration.appealRestrictionAt firstDayOfArbitrationAmendment .northernIreland
      (.court (some firstDayOfArbitrationAmendment) .noConnection)
      (.otherUnderPartOne .established) .ruledOut =
      .established ⟨.amended, .onlyInAccordanceWithPartOne⟩ := by
  decide +kernel

theorem courtConnectionMattersForProceedingsOnAmendmentDay :
    Arbitration.versionAt firstDayOfArbitrationAmendment
      (.court (some firstDayOfArbitrationAmendment) .unverified) .ruledOut =
      .needsEvidence .connectionToArbitration := by
  decide +kernel

theorem arbitrationScopeExcludesScottishProceedings :
    Arbitration.appealRestrictionAt firstDayOfArbitrationAmendment .scotland
      (.court (some firstDayOfArbitrationAmendment) .noConnection) .stayUnderSection9 .ruledOut =
      .outsideRule := by
  decide +kernel

private def fictitiousAssentDay : PlainDate := ⟨2025, 12, 31, by decide +kernel⟩

theorem westminsterDefaultStartsOnAssentDay :
    commencementFor .parliamentAct .established (some fictitiousAssentDay) .noProvision =
      .established (.beginningOfDay fictitiousAssentDay) := by
  decide +kernel

theorem welshActDefaultStartsOnFollowingDay :
    commencementFor .welshAct .established (some fictitiousAssentDay) .noProvision =
      .established (.beginningOfDay ⟨2026, 1, 1, by decide⟩) := by
  decide +kernel

theorem northernIrelandInstrumentDefaultStartsOnMakingDay :
    commencementFor .northernIrelandInstrument .established (some fictitiousAssentDay) .noProvision =
      .established (.beginningOfDay fictitiousAssentDay) := by
  decide +kernel

theorem ukInstrumentIsOutsideTheActOfParliamentDefault :
    commencementFor .ukSubordinateLegislation .established (some fictitiousAssentDay) .noProvision =
      .outsideRule := by
  decide +kernel

theorem requiringAnAppointmentDoesNotTriggerTheDefault :
    commencementFor .parliamentAct .established (some fictitiousAssentDay) .requiresAppointment =
      .needsEvidence .appointment := by
  decide +kernel

private def earlyInstant := CivilInstant.beginningOfDay lastDayBeforeArbitrationAmendment
private def lateInstant := CivilInstant.beginningOfDay firstDayOfArbitrationAmendment

theorem contraryIntentionDisplacesTheRepealDefault :
    savings1978 .established .established .repeal earlyInstant lateInstant
      (.accruedMatter (.accrued .right (some earlyInstant))) = .displaced := by
  decide +kernel

theorem repealOfARepealerDoesNotReviveWithoutExpressWords :
    repealOfRepealer1978 .established .established .ruledOut = .established .noRevival := by
  decide +kernel

theorem substitutionKeepsFormerRuleUntilReplacementCommences :
    effectiveRepealWithSubstitution1978 .established .established earlyInstant (some lateInstant) =
      .established lateInstant := by
  decide +kernel

/-- Structural reuse of an identifier does not erase the legal distinction between editions. -/
theorem reenactmentCarriesAnEligibleReferenceToTheSuccessorEdition :
    let former : Enactment := ⟨"section/1", "former"⟩
    let successor : Enactment := ⟨"section/1", "successor"⟩
    referenceAfterReenactment1978 ⟨former, successor, earlyInstant, .established, .established,
      .ruledOut⟩ lateInstant former .established = .established successor := by
  decide +kernel

/-- In the absence of corresponding subject matter, s. 29(3)(b) can keep the former
    provision effective for the particular surviving reference. -/
theorem northernIrelandCanPreserveFormerProvisionForReference :
    let former : Enactment := ⟨"old/section/1", "former"⟩
    let successor : Enactment := ⟨"new/section/2", "successor"⟩
    let referring : Enactment := ⟨"other/section/3", "current"⟩
    NorthernIreland.referenceAfterSubstitution
      ⟨former, successor, earlyInstant, .established, .established, .ruledOut⟩
      lateInstant former referring .established .established .noRelatedPortion =
      .established (.formerRemainsForReference former referring) := by
  decide +kernel

/-- A cross-border reference may keep its earlier meaning outside the restatement's scope. -/
theorem welshRestatementCanSupplementTheReference :
    let former : Enactment := ⟨"old/section/1", "former"⟩
    let successor : Enactment := ⟨"new/section/2", "successor"⟩
    Wales.referenceAfterReenactment
      ⟨former, successor, earlyInstant, .established, .established, .ruledOut⟩
      lateInstant former .established .originalStillApplies =
      .established (.includesReplacement former successor) := by
  decide +kernel

/-- In Scotland, the penalty provision can still apply to a breach that preceded expiry,
    including where the breach is a basis for a penalty independently of a statutory offence. -/
theorem scottishExpiryPreservesProceedingsForEarlierBreach :
    Scotland.savings .established .ruledOut .ruledOut .expiryOfTemporaryScottishInstrument
      lateInstant lateInstant
      (.penaltyProcess .breach .bringingOrCompletingProceedings (some earlyInstant)) =
      .established (.continuesForPenaltyProcess .bringingOrCompletingProceedings) := by
  decide +kernel

/-- The two official mapping tables link old s. 2B(4) to new s. 79(5). Schedule 14 para. 2 can
    govern a document made before repeal but served after repeal. The document is synthetic. -/
theorem postRepealServiceCanMoveListedBuildingReference :
    HistoricEnvironment.referenceInDocument
      (.beginningOfDay ⟨2024, 11, 6, by decide⟩) "ukpga/1990/9/section/2B/4"
      ⟨.occurred (.beginningOfDay ⟨2024, 11, 3, by decide⟩),
        .occurred (.beginningOfDay ⟨2024, 11, 5, by decide⟩), .didNotOccur⟩
      .ruledOut .replacementCoversTheReference =
      .established (.replacedBy ⟨"asc/2023/3/section/79/5", "from 2024-11-04"⟩) := by
  decide +kernel

/-- Section 49(3)(c) supplies the operative reading of the printed reference on the
    commencement day, in the continued rent arrears instrument. -/
theorem scottishRentArrearsReferenceUsesSuccessorOnCommencement :
    ScottishRentArrears.referenceUnderSection49
      (.beginningOfDay ⟨2022, 10, 1, by decide⟩) "ssi/2020/304" .regulation4TenancyPower =
      .established (.enactment "asp/2016/19/schedule/3/paragraph/12/4/b") := by
  decide +kernel

theorem scottishRentArrearsContinuationPreservesBothAuthoritiesAndSection48 :
    ScottishRentArrears.continuationUnderSection49
      (.beginningOfDay ⟨2022, 10, 1, by decide⟩) "ssi/2020/304" =
      .established ⟨"ssi/2020/304",
        ["ukpga/1988/43/section/18/4A/b", "asp/2016/19/schedule/3/paragraph/12/4/b"], true⟩ := by
  decide +kernel

theorem scottishRentArrearsTransitionIsUnavailableTheDayBeforeCommencement :
    ScottishRentArrears.continuationUnderSection49
      (.beginningOfDay ⟨2022, 9, 30, by decide⟩) "ssi/2020/304" = .outsideRule := by
  decide +kernel

theorem welshTemporaryExpiryUsesSection34Savings :
    Wales.savings .established .ruledOut .ruledOut .expiryOfTemporaryWelshLegislation
      lateInstant lateInstant
      (.accruedMatter (.accrued .liability (some earlyInstant))) =
      .established .accruedMatterUnaffected := by
  decide +kernel

theorem welshTemporaryExpiryIsNotDeemedRepealForSection33 :
    Wales.revivalUponEnding .established .ruledOut .expiryOfTemporaryWelshLegislation
      (some .ruleOfLawAbolished) lateInstant lateInstant = .outsideRule := by
  decide +kernel

theorem welshCrownRuleDoesNotNewlyApplySolelyThroughCarryover :
    Wales.crownConsequenceOfContinuation .established .ruledOut =
      .established .section28DoesNotNewlyApply := by
  decide +kernel

theorem welshContextCanDisplaceSection34Savings :
    Wales.savings .established .unverified .established .substitution
      lateInstant lateInstant .alreadyNotInForceOrExisting = .displaced := by
  decide +kernel

theorem scottishLawCanSaveAnExistingImmunityAndItsRemedy :
    Scotland.savings .established .ruledOut .ruledOut .revocationOfScottishInstrument
      lateInstant lateInstant (.proceedingForExistingRight .remedy .immunity (some earlyInstant)) =
      .established .mayInstituteContinueOrEnforce := by
  decide +kernel

theorem scottishPostRevocationBreachDoesNotQualifyForSection17 :
    Scotland.savings .established .ruledOut .ruledOut .revocationOfScottishInstrument
      earlyInstant lateInstant (.liabilityToPenalty .breach (some lateInstant)) = .outsideRule := by
  decide +kernel

theorem scottishIncorporationCanSurviveQualifiedReenactment :
    let former : Enactment := ⟨"old/section/1", "former"⟩
    let successor : Enactment := ⟨"new/section/2", "successor"⟩
    Scotland.useAfterReenactment
      ⟨former, successor, earlyInstant, .established, .established, .ruledOut⟩
      lateInstant former .established .applicationOrIncorporation =
      .established .applicationOrIncorporationUnaffected := by
  decide +kernel

private def fictitiousFormer : Enactment := ⟨"old/section/1", "former"⟩
private def fictitiousSuccessor : Enactment := ⟨"new/section/2", "successor"⟩
private def fictitiousReferrer : Enactment := ⟨"other/section/3", "current"⟩
private def fictitiousSubstitution : NorthernIreland.Substitution :=
  ⟨fictitiousFormer, fictitiousSuccessor, earlyInstant, .established, .established, .ruledOut⟩

theorem northernIrelandSavingAloneDoesNotContinueInstrument :
    NorthernIreland.savings .established .ruledOut .revocation earlyInstant lateInstant
      .continuationOfInstrumentMadeUnderFormerProvision =
      .established .section28DoesNotAuthorizeInstrumentContinuance := by
  decide +kernel

theorem northernIrelandSubstitutionCanContinueConsistentInstrument :
    NorthernIreland.authorityAfterSubstitution fictitiousSubstitution lateInstant
      .established .established .established (some fictitiousSuccessor) =
      .established fictitiousSuccessor := by
  decide +kernel

theorem northernIrelandSubstitutionNeedsEvidenceThatTheOldInstrumentWasInForce :
    NorthernIreland.authorityAfterSubstitution fictitiousSubstitution lateInstant
      .established .unverified .established (some fictitiousSuccessor) =
      .needsEvidence .previouslyInForce := by
  decide +kernel

theorem northernIrelandFallbackRequiresTheReferringProvisionToSurvive :
    NorthernIreland.referenceAfterSubstitution fictitiousSubstitution lateInstant fictitiousFormer
      fictitiousReferrer .ruledOut .established .noRelatedPortion = .outsideRule := by
  decide +kernel

theorem northernIrelandDoesNotPreserveFormerProvisionWhenCorrespondingMatterExists :
    NorthernIreland.referenceAfterSubstitution fictitiousSubstitution lateInstant fictitiousFormer
      fictitiousReferrer .established .established (.relatedPortion fictitiousSuccessor) =
      .established (.readAs fictitiousSuccessor) := by
  decide +kernel

theorem northernIrelandFollowsApplicableMitigationOnLaterPenalty :
    NorthernIreland.subjectAfterSubstitution fictitiousSubstitution lateInstant .established
      (.penaltyImposedOrAdjudgedAfterRepeal .established) =
      .established .imposeReducedOrMitigatedSanction := by
  decide +kernel

private def noticeStart : PlainDate := ⟨2026, 11, 25, by decide +kernel⟩
private def decisionDay : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩
private def listingProposalWithoutFinalNotice : HistoricEnvironment.InterimProtectionFacts :=
  ⟨.established, .ruledOut, some noticeStart, .noQualifyingFinalNoticeYet⟩

theorem interimProtectionStartsAtBeginningOfSpecifiedDay :
    HistoricEnvironment.deemedListedAt (.beginningOfDay noticeStart)
      listingProposalWithoutFinalNotice .townAndCountryPlanningAct1990 =
      .established true := by
  decide +kernel

theorem interimProtectionDoesNotApplyToSection138 :
    HistoricEnvironment.deemedListedAt (.beginningOfDay noticeStart)
      listingProposalWithoutFinalNotice (.historicEnvironmentActSection 138) = .outsideRule := by
  decide +kernel

theorem listedBuildingProposalMustAppearOnListDuringProtection :
    HistoricEnvironment.listMustInclude (.beginningOfDay noticeStart)
      listingProposalWithoutFinalNotice = .established true := by
  decide +kernel

theorem activeInterimProtectionRequiresCopyOnRequest :
    HistoricEnvironment.noticeCopyMustBeProvided (.beginningOfDay noticeStart)
      listingProposalWithoutFinalNotice .established = .established true := by
  decide +kernel

theorem validNegativeListingNoticeTriggersSchedule7OnSpecifiedDay :
    HistoricEnvironment.interimProtectionReachesSchedule7 (.beginningOfDay decisionDay)
      { listingProposalWithoutFinalNotice with
        conclusion := .notListedByNoticeToRequiredRecipients (some decisionDay) } =
      .established true := by
  decide +kernel

theorem interimProtectionExcludesScheduledMonument :
    HistoricEnvironment.interimProtectionAt (.beginningOfDay decisionDay)
      { listingProposalWithoutFinalNotice with buildingIsScheduledMonument := .established } =
      .outsideRule := by
  decide +kernel

theorem unknownDocumentServiceCanMatterWhenDocumentWasMadeBeforeRepeal :
    HistoricEnvironment.referenceInDocument (.beginningOfDay decisionDay)
      "ukpga/1990/9/section/2B/1"
      ⟨.occurred (.beginningOfDay ⟨2024, 10, 1, by decide⟩), .unverified, .didNotOccur⟩
      .ruledOut .replacementCoversTheReference = .needsEvidence .documentDate := by
  decide +kernel

theorem newWelshProvisionIncludesItsCounterpartForTheHistoricalPeriod :
    HistoricEnvironment.historicalReference (.beginningOfDay decisionDay)
      "asc/2023/3/section/79/4" (.beginningOfDay ⟨2024, 10, 1, by decide⟩) .established =
      .established ⟨⟨"asc/2023/3/section/79/4", "from 2024-11-04"⟩,
        ⟨"ukpga/1990/9/section/2B/5", "before 2024-11-04"⟩⟩ := by
  decide +kernel

/-- Scotland Act 1998 s. 28(3) fixes the legal time of assent at the beginning
    of the recorded day. See also RM (AP) v The Scottish Ministers [2012] UKSC 58,
    para. 24, on the default under the 1999 interpretation order. -/
theorem historicScottishDefaultBeginsOnAssentDay :
    Scope.primaryCommencement .scottishParliament
      (.day ⟨2003, 5, 23, by decide⟩) .ruledOut .noProvision =
      .established (.beginningOfDay ⟨2003, 5, 23, by decide⟩) := by
  decide +kernel

/-- A modern order made under both a Scottish Act and an Act of Parliament falls under
    the modern Scottish rule. The label of the instrument alone would be insufficient. -/
theorem modernJointScottishOrderUsesPart1 :
    Scope.instrumentRoute
      ⟨.order, .day ⟨2025, 1, 1, by decide⟩, .noneDevolvedWelsh, .established,
        [⟨[.scottishAct, .parliamentAct], .unverified, .unverified⟩]⟩ =
      .established (.standard .scottishInstrument) := by
  decide +kernel

theorem scottishInterpretationActIsWithinItsOwnScope :
    Scope.primaryRoute .interpretationAndLegislativeReformScotlandAct2010
      (.day ⟨2010, 6, 3, by decide⟩) = .established (.standard .scottishParliamentAct) := by
  decide +kernel

theorem historicScottishCommencementNeedsAssentDate :
    Scope.primaryCommencement .scottishParliament
      .unverified .ruledOut .noProvision = .needsEvidence .enactmentDate := by
  decide +kernel

theorem welshInterpretationActIsWithinItsOwnScope :
    Scope.primaryRoute .legislationWalesAct2019 (.day ⟨2019, 9, 10, by decide⟩) =
      .established (.standard .welshAct) := by
  decide +kernel

theorem scottishAssimilatedInstrumentNeedsMakingTimeOnIPCompletionDay :
    Scope.instrumentRoute
      ⟨.regulations, .day ⟨2020, 12, 31, by decide⟩, .noneDevolvedWelsh, .established,
        [⟨[.scottishAct,.assimilatedDirect], .unverified, .unverified⟩]⟩ =
      .needsEvidence .instrumentMakingTime := by
  decide +kernel

theorem scottishAssimilatedInstrumentQualifiesAtIPCompletion :
    Scope.instrumentRoute
      ⟨.regulations, .instant ⟨⟨2020, 12, 31, by decide⟩, 82800⟩, .noneDevolvedWelsh,
        .established, [⟨[.scottishAct,.assimilatedDirect], .unverified, .unverified⟩]⟩ =
      .established (.standard .scottishInstrument) := by
  decide +kernel

theorem welshInstrumentCanContainLegislationUnderBothLegislatures :
    Scope.instrumentRoute
      ⟨.regulations, .day ⟨2026, 8, 1, by decide⟩, .onlyDevolvedWelsh, .established,
        [⟨[.welshActOrMeasure], .unverified, .unverified⟩,
         ⟨[.parliamentAct], .walesOnly, .ruledOut⟩]⟩ =
      .established (.standard .welshInstrument) := by
  decide +kernel

theorem jointWelshAndNonDevolvedMakersUse1978ForWestminsterInstrument :
    Scope.instrumentRoute
      ⟨.regulations, .day ⟨2026, 8, 1, by decide⟩, .jointWithOthers, .established,
        [⟨[.parliamentAct], .walesOnly, .ruledOut⟩]⟩ =
      .established (.standard .ukSubordinateLegislation) := by
  decide +kernel

theorem welshFisheriesInstrumentAtCutoverNeedsMakingTime :
    Scope.instrumentRoute
      ⟨.regulations, .day ⟨2021, 1, 23, by decide⟩, .onlyDevolvedWelsh, .established,
        [⟨[.parliamentAct], .walesAndWelshZoneOnly, .established⟩]⟩ =
      .needsEvidence .instrumentMakingTime := by
  decide +kernel

theorem welshFisheriesInstrumentCanApplyAcrossTheWelshZoneAfterCutover :
    Scope.instrumentRoute
      ⟨.regulations, .day ⟨2021, 1, 24, by decide⟩, .onlyDevolvedWelsh, .established,
        [⟨[.parliamentAct], .walesAndWelshZoneOnly, .established⟩]⟩ =
      .established (.standard .welshInstrument) := by
  decide +kernel

theorem northernIrelandJointExecutionUsesTheLatestExpressedDate :
    Scope.northernIrelandMakingDate
      [some ⟨2025, 7, 7, by decide⟩, some ⟨2025, 7, 2, by decide⟩] =
      .established ⟨2025, 7, 7, by decide⟩ := by
  decide +kernel

theorem exceptedOrderNeedsItsOwnInterpretationRule :
    Scope.instrumentRoute
      ⟨.orderInCouncil, .day ⟨2006, 6, 1, by decide⟩, .noneDevolvedWelsh, .established,
        [⟨[.orderPowerExceptedBy1978Section23], .unverified, .unverified⟩]⟩ =
      .outsideRule := by
  decide +kernel

theorem historicScottishOrderIncludesOtherLegislativeInstruments :
    Scope.instrumentRoute
      ⟨.other, .day ⟨2006, 6, 1, by decide⟩, .noneDevolvedWelsh, .established,
        [⟨[.scottishAct], .unverified, .unverified⟩]⟩ =
      .established .pre2010ScottishInstrument := by
  decide +kernel

/-- S.I. 2020/1073 was made for Welsh pharmaceutical services by the Welsh Ministers
    using powers in the National Health Service (Wales) Act 2006. Regulation 1(3)
    appoints 1 October 2021 for its Parts 5 to 8. -/
private def welshPharmaceuticalFacts : Scope.InstrumentFacts :=
  ⟨.regulations, .day SourceDates.welshPharmaceuticalRegulationsMade,
    .onlyDevolvedWelsh, .established, [⟨[.parliamentAct], .walesOnly, .ruledOut⟩]⟩

theorem welshPharmaceuticalRegulationsUseWelshCommencementRule :
    Scope.instrumentRoute welshPharmaceuticalFacts = .established (.standard .welshInstrument) ∧
    Scope.instrumentCommencement welshPharmaceuticalFacts .ruledOut
      (.specifiedDay SourceDates.welshPharmaceuticalPartsFiveToEight) =
        .established (.beginningOfDay ⟨2021, 10, 1, by decide⟩) := by
  decide +kernel

namespace LeaseholdOrderTests

open UKLaw.Leasehold.Stages

private def power20CA : Purpose := .makeRegulations (.landlordAndTenantAct1985Section "20CA")

theorem earlyLeaseholdAppointmentNamesSubsectionsAndPowers :
    appointment .r2h {
      territory := .england, provision := .actSection 62 (some 3), purpose := some power20CA,
      purposeAppliesToProvision := .established } =
      .established (.beginningOfDay ⟨2026, 11, 6, by decide⟩) ∧
    appointment .r2h { territory := .england, provision := .actSection 62 (some 5), purpose := some power20CA } =
      .outsideRule ∧
    appointment .r2h { territory := .england, provision := .actSection 62 (some 6), purpose := some .other } =
      .outsideRule ∧
    appointment .r2h { territory := .england, provision := .actSection 62 (some 6), purpose := some power20CA } =
      .needsEvidence .subjectMatter := by
  decide +kernel

theorem section68AppointmentHasNoRegulationMakingRestriction :
    appointment .r2j { territory := .england, provision := .actSection 68, purpose := some .other } =
      .established (.beginningOfDay ⟨2026, 11, 6, by decide⟩) := by
  decide +kernel

theorem section58AprilAppointmentExcludesMatterRelatingToSection21 :
    appointment .r3dii {
      territory := .england, provision := .actSection 58 (some 2),
      relatesToSection21 := .established } = .outsideRule ∧
    appointment .r3dii {
      territory := .england, provision := .actSection 58 (some 2),
      relatesToSection21 := .ruledOut } = .established (.beginningOfDay ⟨2027, 4, 1, by decide⟩) ∧
    appointment .r3dii { territory := .england, provision := .actSection 58 (some 2) } =
      .needsEvidence .referenceContext := by
  decide +kernel

private def jointVentureLandlord : LandlordFacts := ⟨.ruledOut, .ruledOut, .established, .established⟩

private def socialLandlordServiceChargeCase : Context :=
  { territory := .england, provision := .actSection 55 (some 1), purpose := some .other,
    alreadyInForce := fun _ => .ruledOut, socialLandlord := jointVentureLandlord.isSocialLandlord }

theorem theTwoNovemberAppointmentsHandleTheSocialLandlordException :
    appointment .r4a socialLandlordServiceChargeCase = .outsideRule ∧
    appointment .r5a socialLandlordServiceChargeCase = .established (.beginningOfDay ⟨2028, 11, 1, by decide⟩) ∧
    appointment .r4a {socialLandlordServiceChargeCase with socialLandlord := .ruledOut} =
      .established (.beginningOfDay ⟨2027, 11, 1, by decide⟩) := by
  decide +kernel

theorem laterAppointmentRequiresUncommencedWording :
    appointment .r5a {socialLandlordServiceChargeCase with alreadyInForce := fun _ => .established} =
      .outsideRule ∧
    appointment .r5a {socialLandlordServiceChargeCase with alreadyInForce := fun _ => .unverified} =
      .needsEvidence .earlierCommencement := by
  decide +kernel

theorem consequentialAppointmentRequiresRelationToTheSpecifiedSchedulePart :
    appointment .r2k { territory := .england, provision := .actSection 70 } =
      .needsEvidence .referenceContext ∧
    appointment .r2k {
      territory := .england, provision := .actSection 70,
      relatesTo := fun target => if target = .appointments [.r2l] then .established else .ruledOut } =
      .established (.beginningOfDay ⟨2026, 11, 6, by decide⟩) := by
  decide +kernel

private def englishCosts : Context :=
  { territory := .england, provision := .actSection 62, alreadyInForce := fun _ => .ruledOut }

theorem litigationSavingDependsOnIssueDateAndAppointmentRemains :
    appointment .r3e englishCosts = .established (.beginningOfDay ⟨2027, 4, 1, by decide⟩) ∧
    saving .r6a englishCosts (some ⟨2027, 3, 31, by decide⟩) = .established .amendmentsHaveNoEffect ∧
    saving .r6a englishCosts (some ⟨2027, 4, 1, by decide⟩) = .outsideRule ∧
    saving .r6a englishCosts none = .needsEvidence .proceedingsCommencement := by
  decide +kernel

theorem existingLeaseSavingHasItsOwnSubjectAndEffect :
    saving .r6two {
      territory := .england, provision := .actSection 71,
      relatesTo := fun target => if target = .savings [.r6a, .r6b] then .established else .ruledOut }
        (some ⟨2027, 3, 31, by decide⟩) = .established .section71HasNoEffect ∧
    saving .r6two { territory := .england, provision := .actSection 71 }
        (some ⟨2027, 3, 31, by decide⟩) = .needsEvidence .referenceContext ∧
    saving .r6a { englishCosts with territory := .wales } (some ⟨2027, 3, 31, by decide⟩) = .outsideRule := by
  decide +kernel

end LeaseholdOrderTests

namespace AssimilatedLawTests

open UKLaw UKLaw.AssimilatedLaw

theorem selectedParagraphAndSiblingHaveDifferentOutcomes :
    let scope := Scope.only [["schedule", "7", "paragraph", "2", "5"]]
    sunsetUnderActAnd1143 .atEnd scope ⟨["schedule", "7", "paragraph", "2", "5"], [], true⟩
      .unmatched .greatBritain = .revoked ∧
    sunsetUnderActAnd1143 .atEnd scope ⟨["schedule", "7", "paragraph", "2"], [], true⟩
      .unmatched .greatBritain = .revokedInPart ∧
    sunsetUnderActAnd1143 .atEnd scope ⟨["schedule", "7", "paragraph", "2", "6"], [], true⟩
      .unmatched .greatBritain = .outsideListedExtent := by
  decide +kernel

theorem sunsetUsesBothTheLocationAndTerritoryIn1143 :
    let exceptions : List (String × SunsetException) := [("eur/2014/1144", .northernIrelandOnly)]
    let which := sunsetExceptionFor exceptions (some "eur/2014/1144")
    sunsetUnderActAnd1143 .beforeEnd .whole ⟨[], [], true⟩ which .greatBritain = .beforeSunset ∧
    sunsetUnderActAnd1143 .atEnd .whole ⟨[], [], true⟩ which .greatBritain = .revoked ∧
    sunsetUnderActAnd1143 .atEnd .whole ⟨[], [], true⟩ which .northernIreland = .disapplied ∧
    sunsetUnderActAnd1143 .atEnd .whole ⟨[], [], true⟩ (sunsetExceptionFor exceptions none)
      .northernIreland = .needsScopeEvidence := by
  decide +kernel

theorem sunsetAndTerminologyUseDifferentBoundaries :
    section4Sunset .atEnd .atEnd .section4Right .ruledOut = .lostBySection2 ∧
    section4Sunset .afterEnd .beforeEnd .section4Right .ruledOut = .earlierThingExcluded ∧
    schedule2TerminologyApplies .atEnd = false ∧
    schedule2TerminologyApplies .afterEnd = true := by
  decide +kernel

theorem luganoSavingRequiresRecognitionAndContinuingEffect :
    section4Sunset .afterEnd .afterEnd .section4Right (luganoSaving .established .established .established) =
      .specificallySaved ∧
    section4Sunset .afterEnd .afterEnd .section4Right (luganoSaving .established .established .unverified) =
      .needsSavingEvidence := by
  decide +kernel

end AssimilatedLawTests

namespace AppointedCommencementTests

open UKLaw.Interpretation.AppointedCommencement

theorem onlySomeParagraphsAreAppointedForTheSpecifiedPurpose :
    let start : PlainDate := ⟨2027, 2, 1, by decide +kernel⟩
    let stage : Appointment := ⟨⟨["section/7"], ["section/7/7/38A/a"]⟩, .namedDay start, none,
      [⟨"making-regulations", true⟩], .ordinary⟩
    stage.read "section/7" ⟨none, [("making-regulations", .established)]⟩ none = .partOfProvision ∧
    stage.read "section/7/3" ⟨none, []⟩ none = .needsCondition ∧
    stage.read "section/7/3" ⟨none, [("making-regulations", .established)]⟩ none = .date start .ordinary ∧
    stage.read "section/7/7/38A/a" ⟨none, [("making-regulations", .established)]⟩ none = .outsideScope := by
  decide +kernel

end AppointedCommencementTests
