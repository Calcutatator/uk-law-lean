import UKLaw.Legislation.ThirdPartyRights1999

open Std.Time UKLaw UKLaw.ThirdPartyRights1999

example : assentDay = ⟨1999, 11, 11, by decide +kernel⟩ ∧ ordinaryApplicationDay = ⟨2000, 5, 11, by decide +kernel⟩ ∧
    companyLawAmendmentDay = ⟨2009, 10, 1, by decide +kernel⟩ ∧ singleCountyCourtDay = ⟨2014, 4, 22, by decide +kernel⟩ ∧
    partnershipExclusionStart .englandAndWales = some ⟨2001, 4, 6, by decide +kernel⟩ ∧
    partnershipExclusionStart .northernIreland = some ⟨2004, 9, 13, by decide +kernel⟩ := by decide +kernel

private def subsectionReferences : List Nat := [2, 3]
private def publishedSubsections : List Nat := [1, 3, 4]

example : subsectionReferences.filter (fun n => !(publishedSubsections.contains n)) = [2] :=
  by decide +kernel

private def snapshot : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩

private def ordinaryContract : ApplicationFacts :=
  ⟨.englandAndWales, ordinaryApplicationDay, .ruledOut⟩

example : actApplies snapshot ordinaryContract = .established ∧
    actApplies snapshot { ordinaryContract with contractMade := assentDay } = .ruledOut ∧
    actApplies snapshot { ordinaryContract with contractMade := assentDay, expresslyAdoptsAct := .established } =
      .established ∧
    actApplies snapshot
      { ordinaryContract with contractMade := assentDay.addDays (-1), expresslyAdoptsAct := .established } =
      .ruledOut ∧
    actApplies snapshot { ordinaryContract with law := .northernIreland } = .established ∧
    actApplies snapshot { ordinaryContract with law := .outsideAct } = .ruledOut := by decide +kernel

private def ordinaryTerms : EnforcementFacts :=
  ⟨.established, .established, .established, .ruledOut, .established, .ruledOut, .established,
   .ruledOut, .ruledOut, .ruledOut, .ruledOut,
   ⟨.ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut⟩,
   ⟨.ruledOut, .ruledOut, .ruledOut, .ruledOut⟩, .ruledOut⟩

-- [2024] UKSC 41 paragraphs 98, 112 and 119. The term in the employment
-- contract benefits the identified union. The claim is against the employer.
private def checkOff : EnforcementFacts :=
  { ordinaryTerms with employment :=
      ⟨.established, .ruledOut, .ruledOut, .ruledOut, .ruledOut, .ruledOut⟩ }

-- The recorded year of the employee's start is enough for the application boundary.
private def coxContract (formation : PlainDate) : ApplicationFacts :=
  ⟨.englandAndWales, formation, .ruledOut⟩

example : sectionOneEnforceable snapshot (coxContract ⟨2002, 1, 1, by decide +kernel⟩) checkOff = .established ∧
    sectionOneEnforceable snapshot (coxContract ⟨2002, 12, 31, by decide +kernel⟩) checkOff = .established ∧
    sectionOneEnforceable snapshot ordinaryContract
      { checkOff with objectivelyIntendedToExcludePersonFromEnforcement := .established } = .ruledOut ∧
    sectionOneEnforceable snapshot ordinaryContract
      { checkOff with expresslyIdentifiedByNameClassOrDescription := .ruledOut } = .ruledOut ∧
    sectionOneEnforceable snapshot ordinaryContract
      { checkOff with employment :=
          ⟨.established, .established, .ruledOut, .ruledOut, .ruledOut, .ruledOut⟩ } = .ruledOut ∧
    sectionOneEnforceable snapshot ordinaryContract
      { ordinaryTerms with expressRightToEnforce := .established, termPurportsToBenefitPerson := .ruledOut } =
      .established := by decide +kernel

private def carriageTerms : EnforcementFacts :=
  { ordinaryTerms with seaCarriage := ⟨.established, .ruledOut, .ruledOut, .established⟩ }

private def llpTerms : EnforcementFacts :=
  { ordinaryTerms with incorporationDocumentOrGoverningAgreementOfLLP := .established }

example : sectionOneEnforceable snapshot ordinaryContract carriageTerms = .ruledOut ∧
    sectionOneEnforceable snapshot ordinaryContract { carriageTerms with exclusionOrLimitationOfLiability := .established } =
      .established ∧
    sectionOneEnforceable snapshot ordinaryContract { ordinaryTerms with contractOnNegotiableInstrument := .established } =
      .ruledOut ∧
    sectionOneEnforceable ⟨2003, 6, 1, by decide +kernel⟩ ordinaryContract llpTerms = .ruledOut ∧
    sectionOneEnforceable ⟨2003, 6, 1, by decide +kernel⟩
      { ordinaryContract with law := .northernIreland } llpTerms = .established ∧
    sectionOneEnforceable snapshot { ordinaryContract with law := .northernIreland } llpTerms = .ruledOut :=
  by decide +kernel

private def sentConsent : VariationFacts :=
  ⟨.established, .established, .sent .ruledOut, .ruledOut, .ruledOut, .ruledOut, .statutory⟩

private def uncertainReliance : VariationFacts :=
  { sentConsent with relianceReasonablyForeseeable := .established, actualReliance := .unverified }

example : consentRequired sentConsent = .ruledOut ∧
    consentRequired { sentConsent with assent := .sent .established } = .established ∧
    consentRequired { sentConsent with promisorAwareOfActualReliance := .established } = .established ∧
    consentRequired { uncertainReliance with actualReliance := .established } = .established ∧
    consentRequired { uncertainReliance with contractClause := .permitsWithoutConsent } = .ruledOut ∧
    consentRequired { sentConsent with contractClause := .specifiedCircumstances .established } = .established ∧
    mayDispenseBecauseConsentUnavailable { sentConsent with assent := .sent .established }
      .established .established .ruledOut = .established ∧
    mayDispenseWithRelianceGround uncertainReliance .established .established = .established ∧
    consentRequirementMet .established .ruledOut .established .ruledOut = .ruledOut ∧
    consentRequirementMet .established .ruledOut .established .established = .established := by decide +kernel

example : courtsForDispensation .englandAndWales (singleCountyCourtDay.addDays (-1)) = some .highCourtAndACountyCourt ∧
    courtsForDispensation .englandAndWales singleCountyCourtDay = some .highCourtAndTheCountyCourt ∧
    courtsForDispensation .northernIreland singleCountyCourtDay = some .highCourtAndACountyCourt ∧
    companyConstitutionReference .northernIreland (companyLawAmendmentDay.addDays (-1)) =
      some .northernIrelandOrder1986Article25 ∧
    companyConstitutionReference .northernIreland companyLawAmendmentDay = some .companiesAct2006Section33 ∧
    limitationRoute .northernIreland false = some .northernIrelandOrderArticle4a ∧
    limitationRoute .northernIreland true = some .northernIrelandOrderArticle15 ∧
    limitationRoute .englandAndWales true = some .limitationActSection8 := by decide +kernel

private def expressDefence : DefenceFacts :=
  ⟨.established, .ruledOut, .established, .established, .ruledOut, .established⟩

example : defenceOrSetOffAvailable expressDefence = .established ∧
    defenceOrSetOffAvailable { expressDefence with expresslyProvidedAgainstThirdParty := .ruledOut } = .ruledOut ∧
    statutoryCounterclaimAvailable
      { expressDefence with
        availableIfThirdPartyWereAContractingParty := .established
        expresslyExcludedByContract := .ruledOut } .established = .established ∧
    termAvailableToThirdPartyDefendant .established .ruledOut = .ruledOut ∧
    mustAccountForPromiseeRecovery .established .ruledOut .established = .established ∧
    disappliesUCTASectionTwoTwo .established .ruledOut = .ruledOut ∧
    remedyAvailable .established .established .unverified = .unverified := by decide +kernel

private def arbitration : ArbitrationFacts :=
  ⟨.established, .ruledOut, .ruledOut, .established, .established⟩

example : deemedPartyImmediatelyBeforeExercise arbitration = .established ∧
    deemedPartyImmediatelyBeforeExercise { arbitration with exercisedThatRight := .ruledOut } = .ruledOut ∧
    partyForSubstantiveClaim
      { arbitration with
        rightToSubstantiveTermSubjectToArbitration := .established
        disputeWithPromisorConcernsEnforcementOfSubstantiveTerm := .established } = .established ∧
    deemedPartyImmediatelyBeforeExercise
      { arbitration with
        rightToSubstantiveTermSubjectToArbitration := .established
        disputeWithPromisorConcernsEnforcementOfSubstantiveTerm := .established } = .ruledOut ∧
    boundByArbitrationThroughClaim .established .established .established = .established ∧
    boundByArbitrationThroughClaim .established .ruledOut .established = .ruledOut := by decide +kernel
