import UKLaw.Evidence
import UKLaw.Interpretation.Periods

namespace UKLaw.ThirdPartyRights1999

open Std.Time

inductive GoverningLaw where
  | englandAndWales
  | northernIreland
  | outsideAct
  | undetermined
deriving DecidableEq, Repr

def assentDay : PlainDate := ⟨1999, 11, 11, by decide +kernel⟩

/-- Section 10(2). The Act starts on assent. Contracts ordinarily enter its
    application when the six calendar months beginning with that day end. -/
def ordinaryApplicationDay : PlainDate :=
  (UKLaw.Interpretation.Periods.lastDayBeginningWith assentDay 6).addDays 1

def companyLawAmendmentDay : PlainDate := ⟨2009, 10, 1, by decide +kernel⟩
def singleCountyCourtDay : PlainDate := ⟨2014, 4, 22, by decide +kernel⟩

/-- The two insertions of section 6(2A) apply in their respective jurisdictions. -/
def partnershipExclusionStart : GoverningLaw → Option PlainDate
  | .englandAndWales => some ⟨2001, 4, 6, by decide +kernel⟩
  | .northernIreland => some ⟨2004, 9, 13, by decide +kernel⟩
  | _ => none

inductive CompanyConstitutionReference where
  | companiesAct1985Section14
  | northernIrelandOrder1986Article25
  | companiesAct2006Section33
deriving DecidableEq, Repr

/-- Section 6(2) and the original Northern Ireland modification in
    section 9(2). This chooses the provision cited by the edition in
    force on the supplied day. -/
def companyConstitutionReference (law : GoverningLaw) (day : PlainDate) : Option CompanyConstitutionReference :=
  if compare day assentDay == .lt then none else
    let updated := compare day companyLawAmendmentDay != .lt
    match law with
    | .englandAndWales => some (if updated then .companiesAct2006Section33 else .companiesAct1985Section14)
    | .northernIreland => some (if updated then .companiesAct2006Section33 else .northernIrelandOrder1986Article25)
    | _ => none

structure ApplicationFacts where
  law : GoverningLaw
  contractMade : PlainDate
  expresslyAdoptsAct : Finding
deriving Repr

/-- Section 10(2)–(4). The express election can apply only to a contract
    made on or after assent. The governing law needs separate evidence. -/
def actApplies (assessmentDay : PlainDate) (facts : ApplicationFacts) : Finding :=
  if compare facts.contractMade assentDay == .lt || compare assessmentDay facts.contractMade == .lt then
    .ruledOut
  else
    let applicableLaw := match facts.law with
      | .englandAndWales | .northernIreland => Finding.established
      | .outsideAct => Finding.ruledOut
      | .undetermined => Finding.unverified
    let withinTime := if compare facts.contractMade ordinaryApplicationDay == .lt then
      facts.expresslyAdoptsAct else .established
    applicableLaw.and withinTime

structure SeaCarriageFacts where
  contractForCarriageOfGoodsBySea : Finding
  evidencedByBillOfLadingOrSeaWaybill : Finding
  evidencedByCorrespondingElectronicTransaction : Finding
  undertakingInShipsDeliveryOrderOrEquivalent : Finding
deriving Repr

/-- Section 6(6)–(7). Document and electronic-equivalence findings use the
    definitions the Act imports from the Carriage of Goods by Sea Act 1992. -/
def seaCarriageException (facts : SeaCarriageFacts) : Finding :=
  let document := facts.evidencedByBillOfLadingOrSeaWaybill.or facts.evidencedByCorrespondingElectronicTransaction
  facts.contractForCarriageOfGoodsBySea.and (document.or facts.undertakingInShipsDeliveryOrderOrEquivalent)

structure EmploymentFacts where
  termOfEmploymentContract : Finding
  enforcingAgainstEmployee : Finding
  termOfWorkersContract : Finding
  enforcingAgainstWorker : Finding
  termOfRelevantAgencyContract : Finding
  enforcingAgainstAgencyWorker : Finding
deriving Repr

/-- Section 6(3)–(4). The employment exceptions depend on the kind of
    contract and the person against whom the term would be enforced. -/
def employmentException (facts : EmploymentFacts) : Finding :=
  let employee := facts.termOfEmploymentContract.and facts.enforcingAgainstEmployee
  let worker := facts.termOfWorkersContract.and facts.enforcingAgainstWorker
  let agency := facts.termOfRelevantAgencyContract.and facts.enforcingAgainstAgencyWorker
  employee.or (worker.or agency)

structure EnforcementFacts where
  bindingContractualTerm : Finding
  personIsThirdParty : Finding
  expresslyIdentifiedByNameClassOrDescription : Finding
  expressRightToEnforce : Finding
  termPurportsToBenefitPerson : Finding
  objectivelyIntendedToExcludePersonFromEnforcement : Finding
  meetsAllOtherRelevantContractTerms : Finding
  exclusionOrLimitationOfLiability : Finding
  contractOnNegotiableInstrument : Finding
  contractBindingCompanyAndMembersByConstitution : Finding
  incorporationDocumentOrGoverningAgreementOfLLP : Finding
  employment : EmploymentFacts
  seaCarriage : SeaCarriageFacts
  railRoadOrAirCarriageSubjectToSpecifiedConvention : Finding
deriving Repr

/-- Section 1(1)–(4) and (6) and section 6, using the reviewed operative
    exclusions. The benefit route carries the presumption identified in
    [2024] UKSC 41. The construction finding records whether a shared
    intention to exclude enforcement is established. -/
def sectionOneEnforceable (day : PlainDate) (application : ApplicationFacts) (facts : EnforcementFacts) : Finding :=
  let benefitRoute := facts.termPurportsToBenefitPerson.and facts.objectivelyIntendedToExcludePersonFromEnforcement.not
  let claimedRight := facts.expressRightToEnforce.or benefitRoute
  let carriage := (seaCarriageException facts.seaCarriage).or facts.railRoadOrAirCarriageSubjectToSpecifiedConvention
  let partnership : Finding := match partnershipExclusionStart application.law with
    | some start =>
        if compare day start == Ordering.lt then .ruledOut
        else facts.incorporationDocumentOrGoverningAgreementOfLLP
    | none => if application.law == GoverningLaw.undetermined then .unverified else .ruledOut
  let excluded := (facts.contractOnNegotiableInstrument.or facts.contractBindingCompanyAndMembersByConstitution).or
    (partnership.or (employmentException facts.employment))
  [actApplies day application, facts.bindingContractualTerm, facts.personIsThirdParty,
   facts.expresslyIdentifiedByNameClassOrDescription, claimedRight, facts.meetsAllOtherRelevantContractTerms, excluded.not,
   carriage.not.or facts.exclusionOrLimitationOfLiability].foldl Finding.and .established

/-- Section 1(5) uses the remedies available in an action for breach if
    the person were a party. Section 5 is a further adjustment at award. -/
def remedyAvailable (statutoryEnforcement breach availableIfParty : Finding) : Finding :=
  statutoryEnforcement.and (breach.and availableIfParty)

inductive AssentToTerm where
  | inPerson (communicatedToPromisor : Finding)
  | sent (receivedByPromisor : Finding)
  | absent
deriving Repr

inductive VariationClause where
  | statutory
  | permitsWithoutConsent
  | specifiedCircumstances (thoseCircumstancesApply : Finding)
  | undetermined
deriving Repr

structure VariationFacts where
  hasSectionOneRight : Finding
  agreedRescissionOrVariationWouldAffectRight : Finding
  assent : AssentToTerm
  promisorAwareOfActualReliance : Finding
  relianceReasonablyForeseeable : Finding
  actualReliance : Finding
  contractClause : VariationClause
deriving Repr

private def variationWithinSectionTwo (facts : VariationFacts) : Finding :=
  facts.hasSectionOneRight.and facts.agreedRescissionOrVariationWouldAffectRight

/-- Section 2(1)–(3). A sent communication counts on receipt. An express
    contractual variation term can replace the statutory triggers. -/
def consentRequired (facts : VariationFacts) : Finding :=
  let assent := match facts.assent with
    | .inPerson communicated | .sent communicated => communicated
    | .absent => .ruledOut
  let foreseeability := facts.relianceReasonablyForeseeable.and facts.actualReliance
  let requirement := match facts.contractClause with
    | .statutory => assent.or (facts.promisorAwareOfActualReliance.or foreseeability)
    | .permitsWithoutConsent => .ruledOut
    | .specifiedCircumstances applies => applies
    | .undetermined => .unverified
  (variationWithinSectionTwo facts).and requirement

/-- Section 2(4). This is a discretionary power on application. -/
def mayDispenseBecauseConsentUnavailable (facts : VariationFacts) (applicationByContractingParties
    whereaboutsCannotReasonablyBeAscertained incapableOfGivingConsent : Finding) : Finding :=
  (consentRequired facts).and
    (applicationByContractingParties.and (whereaboutsCannotReasonablyBeAscertained.or incapableOfGivingConsent))

/-- Section 2(5). This power concerns the consent ground in section
    2(1)(c) where actual reliance cannot reasonably be ascertained. -/
def mayDispenseWithRelianceGround (facts : VariationFacts)
    (applicationByContractingParties relianceCannotReasonablyBeAscertained : Finding) : Finding :=
  let statutoryGround := match facts.contractClause with
    | .statutory => facts.relianceReasonablyForeseeable
    | .undetermined => .unverified
    | _ => .ruledOut
  [variationWithinSectionTwo facts, statutoryGround, applicationByContractingParties,
   relianceCannotReasonablyBeAscertained].foldl Finding.and .established

/-- Sections 2(4)–(6). The actual order must cover the consent at issue.
    Requirements the court or tribunal imposed, including any compensation
    condition, must be satisfied. -/
def consentRequirementMet (required consentGiven orderDispensesWithAllRequiredConsent
    orderConditionsMet : Finding) : Finding :=
  required.not.or (consentGiven.or (orderDispensesWithAllRequiredConsent.and orderConditionsMet))

inductive DispensationCourts where
  | highCourtAndACountyCourt
  | highCourtAndTheCountyCourt
deriving DecidableEq, Repr

/-- The courts named by section 2(7) for a new application. The 2014
    amendment names the single county court for England and Wales. -/
def courtsForDispensation (law : GoverningLaw) (day : PlainDate) : Option DispensationCourts :=
  if compare day assentDay == .lt then none else
    match law with
    | .englandAndWales => some (if compare day singleCountyCourtDay == .lt then
        .highCourtAndACountyCourt else .highCourtAndTheCountyCourt)
    | .northernIreland => some .highCourtAndACountyCourt
    | _ => none

structure DefenceFacts where
  thirdPartyBroughtEnforcementProceedingsUnderSectionOne : Finding
  matterConnectedToContractAndRelevantToTerm : Finding
  availableAgainstPromisee : Finding
  expresslyProvidedAgainstThirdParty : Finding
  availableIfThirdPartyWereAContractingParty : Finding
  expresslyExcludedByContract : Finding
deriving Repr

/-- Section 3(1)–(5). The express positive route remains separate from
    the routes under subsections (2) and (4), which can be excluded. -/
def defenceOrSetOffAvailable (facts : DefenceFacts) : Finding :=
  let promiseeRoute := facts.matterConnectedToContractAndRelevantToTerm.and facts.availableAgainstPromisee
  let expressRoute := facts.expresslyProvidedAgainstThirdParty.and facts.availableAgainstPromisee
  let ordinaryRoutes := promiseeRoute.or facts.availableIfThirdPartyWereAContractingParty
  facts.thirdPartyBroughtEnforcementProceedingsUnderSectionOne.and
    (expressRoute.or (ordinaryRoutes.and facts.expresslyExcludedByContract.not))

/-- Section 3(4)(b) concerns a counterclaim on a matter outside the contract. -/
def statutoryCounterclaimAvailable (facts : DefenceFacts) (matterOutsideContract : Finding) : Finding :=
  [facts.thirdPartyBroughtEnforcementProceedingsUnderSectionOne, matterOutsideContract,
   facts.availableIfThirdPartyWereAContractingParty, facts.expresslyExcludedByContract.not].foldl Finding.and .established

/-- Section 3(6). The third party is the defendant in these proceedings. -/
def termAvailableToThirdPartyDefendant (statutoryRight couldInvokeTermIfContractingParty : Finding) : Finding :=
  statutoryRight.and couldInvokeTermIfContractingParty

/-- Section 5 requires the adjudicator to account for a recovery in respect
    of the third party's loss or the expense of making good the default.
    It leaves the appropriate reduction to the court or tribunal. -/
def mustAccountForPromiseeRecovery (actionUnderSectionOne recoveryForThirdPartyLoss
    recoveryForExpenseOfMakingGood : Finding) : Finding :=
  actionUnderSectionOne.and (recoveryForThirdPartyLoss.or recoveryForExpenseOfMakingGood)

/-- Section 7(2) concerns the particular section 2(2) restriction of the
    Unfair Contract Terms Act 1977, for negligence by breach of the term. -/
def disappliesUCTASectionTwoTwo (sectionOneEnforcement negligenceIsBreachOfContractTerm : Finding) : Finding :=
  sectionOneEnforcement.and negligenceIsBreachOfContractTerm

inductive LimitationRoute where
  | limitationActSection5
  | limitationActSection8
  | northernIrelandOrderArticle4a
  | northernIrelandOrderArticle15
deriving DecidableEq, Repr

/-- Sections 7(3) and 9(3). Frame a section 1 claim by the underlying
    simple contract or specialty, including the Northern Ireland substitution. -/
def limitationRoute (law : GoverningLaw) (specialty : Bool) : Option LimitationRoute :=
  match law, specialty with
  | .englandAndWales, false => some .limitationActSection5
  | .englandAndWales, true => some .limitationActSection8
  | .northernIreland, false => some .northernIrelandOrderArticle4a
  | .northernIreland, true => some .northernIrelandOrderArticle15
  | _, _ => none

structure ArbitrationFacts where
  writtenAgreementInSenseOfArbitrationAct : Finding
  rightToSubstantiveTermSubjectToArbitration : Finding
  disputeWithPromisorConcernsEnforcementOfSubstantiveTerm : Finding
  statutoryRightToArbitrateMatterWithPromisor : Finding
  exercisedThatRight : Finding
deriving Repr

def partyForSubstantiveClaim (facts : ArbitrationFacts) : Finding :=
  [facts.writtenAgreementInSenseOfArbitrationAct, facts.rightToSubstantiveTermSubjectToArbitration,
   facts.disputeWithPromisorConcernsEnforcementOfSubstantiveTerm].foldl Finding.and .established

/-- Section 8(2) applies where subsection (1) does not apply. If the
    arbitration right is exercised, it deems party status immediately
    before the exercise and only for the matter in question. -/
def deemedPartyImmediatelyBeforeExercise (facts : ArbitrationFacts) : Finding :=
  [facts.writtenAgreementInSenseOfArbitrationAct, (partyForSubstantiveClaim facts).not,
   facts.statutoryRightToArbitrateMatterWithPromisor, facts.exercisedThatRight].foldl Finding.and .established

/-- [2026] UKSC 36, paragraphs 60–65. The conditional benefit principle
    binds the person who chooses to assert the contractual right to the
    arbitration condition governing the asserted claim. The principle
    can operate where the right has a source outside the 1999 Act. -/
def boundByArbitrationThroughClaim (entitledToContractualBenefit assertedClaim
    arbitrationConditionAppliesToClaim : Finding) : Finding :=
  entitledToContractualBenefit.and (assertedClaim.and arbitrationConditionAppliesToClaim)

end UKLaw.ThirdPartyRights1999
