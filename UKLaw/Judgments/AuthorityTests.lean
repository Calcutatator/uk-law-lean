import UKLaw.Judgments.CaseStudies

namespace UKLaw.Judgments.Tests

open Std.Time
open CaseStudies

private def reviewDay : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩

private def atCourt (court : Court) (day : PlainDate := reviewDay) : Context :=
  { decidingCourt := court, onDay := day, relevance := .established, displacedOnPoint := .ruledOut }

/-- Jwanczuk [2025] UKSC 42, especially paras. 92, 96–101. Section 30
    of the Northern Ireland Act and s. 31 of the 2014 Act are distinct.
    The parallel contribution conditions did not make O'Donnell binding. -/
theorem odonnellIsPersuasiveInAnEnglishAppeal :
    authorityAt odonnellHolding
      {atCourt (.ewAppeal .civil) with crossBorder := .matchingNonTaxLegislation} =
        .persuasive .considerWithRespect ∧
    authorityAt odonnellHolding (atCourt .niHighCourt) = .binding ∧
    authorityAt jwanczukHolding (atCourt (.ewAppeal .civil)) = .binding ∧
    authorityAt jwanczukHolding
      {atCourt .niAppeal with crossBorder := .matchingNonTaxLegislation} =
        .persuasive .considerWithRespect := by
  decide +kernel

theorem revenuePracticeIsDistinctFromBindingAuthority :
    let earlier : Decision := ⟨.innerHouse, SourceDates.odonnell, .ratio⟩
    authorityAt earlier {atCourt (.ewAppeal .civil) with crossBorder := .uniformRevenueLegislation} =
      .normallyFollow .uniformRevenuePractice ∧
    authorityAt earlier {atCourt (.ewAppeal .civil) with crossBorder := .matchingNonTaxLegislation} =
      .persuasive .considerWithRespect := by
  decide +kernel

theorem devolutionStatuteAndOrdinaryScottishCriminalJurisdiction :
    authorityAt independenceReferenceHolding (atCourt .niHighCourt) = .binding ∧
    authorityAt independenceReferenceHolding (atCourt (.supremeCourt .devolutionMatter)) = .canReconsiderDevolutionMatter ∧
    authorityAt dalyKeirHolding (atCourt .justiciaryAppeal) = .binding ∧
    authorityAt jwanczukHolding
      {atCourt .justiciaryAppeal with crossBorder := .matchingNonTaxLegislation} =
        .persuasive .considerWithRespect := by
  decide +kernel

theorem scottishCompatibilityJurisdictionAnswersTheIssueAndRemits :
    compatibilityProcedure .appealSection288AA .ruledOut = .determineCompatibilityIssue ∧
    compatibilityProcedure .appealSection288AA .established = .mustRemitToHighCourt ∧
    compatibilityProcedure .referenceSection288ZB .established = .mustRemitToHighCourt ∧
    compatibilityProcedure .other .established = .outsideRoute ∧
    compatibilityProcedure .unverified .established = .needsEvidence := by
  decide +kernel

theorem unknownOrFutureDecisionCannotFixTheEarlierCourt :
    authorityAt sianDirection (atCourt .ewHighCourtSingleJudge SourceDates.ivey) = .notYetGiven ∧
    authorityAt sianDirection (atCourt .ewHighCourtSingleJudge SourceDates.sian) =
      .needsEvidence .earlierOnSameDay ∧
    authorityAt sianDirection
      {atCourt .ewHighCourtSingleJudge SourceDates.sian with handedDownEarlierSameDay := .established} =
      .bindingByDirection ∧
    authorityAt sianDirection {atCourt .ewHighCourtSingleJudge with displacedOnPoint := .unverified} =
      .needsEvidence .treatmentOnPoint := by
  decide +kernel

theorem overseasOpinionAloneCannotDisplaceADomesticPrecedent :
    let ctx := {atCourt .ewHighCourtSingleJudge with conflictingDomesticBindingAuthority := .established}
    authorityAt {sianDirection with proposition := .ratio} ctx = .excludedByBindingAuthority ∧
    authorityAt sianDirection ctx = .bindingByDirection ∧
    authorityAt sianDirection (atCourt .niHighCourt) = .needsEvidence .directionScope := by
  decide +kernel

theorem aLimitedSupremeCourtDirectionIsDifferentFromObiter :
    authorityAt iveyDirection (atCourt (.ewAppeal .criminal)) = .bindingByDirection ∧
    authorityAt {iveyDirection with proposition := .supremeCourtDirection .unverified}
      (atCourt (.ewAppeal .criminal)) = .needsEvidence .directionScope ∧
    authorityAt {iveyDirection with proposition := .obiter} (atCourt (.ewAppeal .criminal)) =
      .persuasive .ordinary ∧
    dishonestyUnderIvey .established .established = .established ∧
    dishonestyUnderIvey .unverified .established = .unverified := by
  decide +kernel

theorem earlierAppellateDecisionStandsWithoutARecognizedException :
    youngOutcome ⟨.ruledOut, .ruledOut, .ruledOut⟩ = .followEarlier ∧
    youngOutcome ⟨.established, .ruledOut, .ruledOut⟩ = .followHigherCourt ∧
    youngOutcome ⟨.ruledOut, .ruledOut, .established⟩ = .chooseBetweenOwnDecisions ∧
    youngOutcome ⟨.ruledOut, .established, .ruledOut⟩ = .mayDepartPerIncuriam ∧
    youngOutcome ⟨.ruledOut, .unverified, .ruledOut⟩ = .needsEvidence := by
  decide +kernel

theorem disputedDebtRequiresMoreThanPointingToAnArbitrationClause :
    let ctx := atCourt .ewHighCourtSingleJudge
    windingUpOnDisputedDebt ctx .established .generalArbitration .ruledOut = .noStayOrDismissalOnClauseAlone ∧
    windingUpOnDisputedDebt ctx .established .generalExclusiveJurisdiction .established =
      .debtRequiresSeparateResolution ∧
    windingUpOnDisputedDebt ctx .established .specificallyAddressesLiquidation .ruledOut =
      .specialWordingNeedsAssessment ∧
    windingUpOnDisputedDebt ctx .established .generalArbitration .unverified = .needsDebtEvidence := by
  decide +kernel

theorem jardineRejectsTheStatusBasedGroundAndLeavesOtherGroundsOpen :
    let ctx := atCourt .ewHighCourtSingleJudge
    shareholderPrivilege ctx .established .ruledOut = .shareholderStatusSuppliesNoOverride ∧
    shareholderPrivilege ctx .established .established = .needsSeparateGroundAssessment := by
  decide +kernel

theorem aJudgmentCanDisplaceEarlierLawForAnUnresolvedOldTransaction :
    let change : Treatment := ⟨.replacedByExpressDirectionOnPoint, .established, SourceDates.sian, .ordinary⟩
    let earlierEvent : PlainDate := SourceDates.ivey
    displacementIn change SourceDates.salford (some SourceDates.austin) .ruledOut = .noDisplacementByThisDecision ∧
    displacementIn change reviewDay (some earlierEvent) .ruledOut = .displacedOnPoint ∧
    displacementIn change reviewDay (some earlierEvent) .established = .suitAlreadyFinal ∧
    displacementIn {change with reach := .eventsOnOrAfter SourceDates.sian}
      reviewDay (some earlierEvent) .ruledOut = .noDisplacementByThisDecision ∧
    displacementIn {change with kind := .distinguished} reviewDay none .ruledOut =
      .noDisplacementByThisDecision := by
  decide +kernel

theorem contributionConditionDependsOnTheControllingReadingAndYear :
    let meets : ContributionYear := ⟨.established, .established, some 2500, some 100⟩
    let short : ContributionYear := {meets with earningsFactor := some 2499}
    bereavementContributionCondition .pensionsAct2014AsDecidedInJwanczuk
      .established [] .established .ruledOut .established = .ruledOut ∧
    bereavementContributionCondition .pensionsActNI2015AsDecidedInODonnell
      .established [] .established .ruledOut .established = .established ∧
    bereavementContributionCondition .pensionsAct2014AsDecidedInJwanczuk
      .established [short] .established .ruledOut .ruledOut = .ruledOut ∧
    bereavementContributionCondition .pensionsAct2014AsDecidedInJwanczuk
      .established [meets] .unverified .ruledOut .ruledOut = .established ∧
    bereavementContributionCondition .pensionsAct2014AsDecidedInJwanczuk
      .established [] .unverified .ruledOut .established = .unverified ∧
    bereavementContributionCondition .pensionsAct2014AsDecidedInJwanczuk
      .established [] .unverified .established .unverified = .established := by
  decide +kernel

theorem scottishReferenceSuppliesAuthorityAndPreservesTheVerdict :
    authorityAt referenceHolding (atCourt .justiciaryTrial SourceDates.wx) = .binding ∧
    authorityAt referenceHolding (atCourt .justiciaryAppeal SourceDates.wx) =
      .normallyFollow .scottishEnlargedCourt ∧
    effectOnOriginalVerdict .established = .existingVerdictUnaffected ∧
    distressCanCorroborate .established .established = .capableOfCorroboration ∧
    distressCanCorroborate .established .ruledOut = .notEstablishedByThisRule := by
  decide +kernel

end UKLaw.Judgments.Tests
