import UKLaw.Evidence
import UKLaw.Interpretation.AppointedCommencement
import UKLaw.Interpretation.Periods

namespace UKLaw.Legislation.ConsumerGoods

open Std.Time
open UKLaw.Interpretation.AppointedCommencement (Territory)
open UKLaw.Interpretation.Periods (lastDayBeginningWith)

def commencement : PlainDate := ⟨2015, 10, 1, by decide +kernel⟩

inductive ContractKind where
  | sale | conditionalSale | hire | hirePurchase | transfer
deriving DecidableEq, Repr

private def ContractKind.isSale : ContractKind → Bool
  | .sale | .conditionalSale => true
  | _ => false

inductive Regime where
  | formerLawSaved | chapterTwo | publicAuctionLimited | outsideChapter | unresolved
deriving DecidableEq, Repr

structure ScopeFacts where
  qualifyingTraderConsumerGoodsContract : Finding
  currencyLegalExecutionOrSecurityContract : Finding
  deedWithOnlyPresumedConsideration : Finding
  gratuitousContract : Finding
  secondHandGoodsAtPublicAuction : Finding
  individualsCanAttendInPerson : Finding
deriving DecidableEq, Repr

/-- Sections 1–3 and S.I. 2015/1630 arts. 3(a) and 6. The saved law
    applies by date of the contract, including where delivery occurs later. -/
def regime (contractDay : PlainDate) (territory : Territory) (kind : ContractKind)
    (facts : ScopeFacts) : Regime :=
  let territorialExclusion :=
    if territory == .scotland then facts.gratuitousContract else facts.deedWithOnlyPresumedConsideration
  let inScope := facts.qualifyingTraderConsumerGoodsContract.and
    (facts.currencyLegalExecutionOrSecurityContract.or territorialExclusion).not
  match inScope with
  | .ruledOut => .outsideChapter
  | .unverified => .unresolved
  | .established =>
    if compare contractDay commencement == .lt then .formerLawSaved
    else if !kind.isSale then .chapterTwo
    else
      match facts.secondHandGoodsAtPublicAuction.and facts.individualsCanAttendInPerson with
      | .established => .publicAuctionLimited
      | .ruledOut => .chapterTwo
      | .unverified => .unresolved

/-- Sections 9(2)–(4) and 9(6)–(7). Reasonable quality and the
    circumstances affecting a public statement are assessed case by case. -/
def qualityBreach (reasonableQuality defectSpecificallyDisclosed inspectionOughtToReveal
    defectApparentOnReasonableExaminationOfContractSample : Finding) : Finding :=
  let excepted := defectSpecificallyDisclosed.or
    (inspectionOughtToReveal.or defectApparentOnReasonableExaminationOfContractSample)
  reasonableQuality.not.and excepted.not

def publicStatementConsidered (statementAboutSpecificCharacteristics
    traderUnawareAndCouldNotReasonablyKnow statementWithdrawnOrCorrectedBeforeContract
    decisionCouldNotHaveBeenInfluenced : Finding) : Finding :=
  let exception := traderUnawareAndCouldNotReasonablyKnow.or
    (statementWithdrawnOrCorrectedBeforeContract.or decisionCouldNotHaveBeenInfluenced)
  statementAboutSpecificCharacteristics.and exception.not

/-- Section 10. The purpose must have been made known before formation,
    either to the trader or under the specified credit broker route. -/
def purposeBreach (purposeMadeKnownAsRequired reasonablyFitForPurpose noOrUnreasonableReliance : Finding) :
    Finding :=
  purposeMadeKnownAsRequired.and (reasonablyFitForPurpose.not.and noOrUnreasonableReliance.not)

def sampleBreach (contractBySample matchesSample differencesDisclosedBeforeContract
    hiddenDefectMakingQualityUnsatisfactory : Finding) : Finding :=
  let mismatch := matchesSample.not.and differencesDisclosedBeforeContract.not
  contractBySample.and (mismatch.or hiddenDefectMakingQualityUnsatisfactory)

def modelBreach (contractRefersToSeenOrExaminedModel matchesModel differencesDisclosedBeforeContract :
    Finding) : Finding :=
  contractRefersToSeenOrExaminedModel.and (matchesModel.not.and differencesDisclosedBeforeContract.not)

def installationBreach (includedInContract carriedOutByOrUnderTraderResponsibility correctlyInstalled :
    Finding) : Finding :=
  includedInContract.and (carriedOutByOrUnderTraderResponsibility.and correctlyInstalled.not)

def digitalContentBreach (goodsIncludeDigitalContent contentConforms : Finding) : Finding :=
  goodsIncludeDigitalContent.and contentConforms.not

inductive BreachKind where
  | quality | fitness | description | mainCharacteristicsInfo | sample | model | digitalContent
  | installation | statedRequirement | otherPrecontractInformation | rightToSupply
deriving DecidableEq, Repr

structure Breach where
  kind : BreachKind
  established : Finding
  originatesInConsumerMaterials : Finding
deriving DecidableEq, Repr

structure RemedyBasis where
  shortTermRejection : Finding
  repairOrReplacement : Finding
  reductionOrFinalRejection : Finding
  rejectionForLackOfRightToSupply : Finding
  precontractInformationCosts : Finding
deriving DecidableEq, Repr

private def aggregate (select : BreachKind → Bool) (materialException : Bool)
    (breaches : List Breach) : Finding :=
  let relevant := breaches.filter fun breach => select breach.kind
  let entry := fun (breach : Breach) =>
    if materialException then breach.established.and breach.originatesInConsumerMaterials.not
    else breach.established
  (relevant.map entry).foldr Finding.or .ruledOut

private def shortTermBreach : BreachKind → Bool
  | .quality | .fitness | .description | .sample | .model | .digitalContent => true
  | _ => false

/-- Section 19 supplies remedy classes. Sections 20–26 impose the
    conditions of exercise and preserve additional remedies. -/
def remedyBasis (applicable : Regime) (breaches : List Breach) : RemedyBasis :=
  let general := match applicable with
    | .chapterTwo => Finding.established
    | .unresolved => .unverified
    | _ => .ruledOut
  let information := if applicable == .publicAuctionLimited then Finding.established else general
  let characteristics := information.and (aggregate (· == .mainCharacteristicsInfo) true breaches)
  let short := (general.and (aggregate shortTermBreach true breaches)).or characteristics
  let repair := (general.and (aggregate
    (fun kind => shortTermBreach kind || kind == .installation || kind == .statedRequirement) true breaches)
    ).or characteristics
  ⟨short, repair, repair,
    general.and (aggregate (· == .rightToSupply) false breaches),
    information.and (aggregate (· == .otherPrecontractInformation) false breaches)⟩

def informationBreachCostCap (costsIncurred priceOrValueOfConsideration : Nat) : Nat :=
  min costsIncurred priceOrValueOfConsideration

/-- Section 19(14)–(15) deems nonconformity on delivery for the repair,
    replacement and final-remedy branches during the six-month window,
    subject to the contrary-proof and incompatibility conditions. -/
def presumedNonconformityOnDelivery (delivered observed : PlainDate)
    (observedNonconformity provedConformityAtDelivery incompatiblePresumption : Finding) : Finding :=
  if compare observed delivered == .lt ||
      compare observed (lastDayBeginningWith delivered 6) == .gt then .ruledOut
  else observedNonconformity.and (provedConformityAtDelivery.or incompatiblePresumption).not

private def laterDay (a b : PlainDate) : PlainDate :=
  if compare a b == .lt then b else a

inductive Trigger where
  | occurred (day : PlainDate) | outstanding | unverified
deriving DecidableEq, Repr

/-- Common trigger for sections 22(3) and 24(11). For hire,
    hire-purchase and conditional sale the first fact is possession.
    In other cases it is ownership. Supply none for the installation
    notice only when the contract requires no such notice. -/
def lastInitialEvent (transfer delivery : Trigger) (installationNotice : Option Trigger) : Trigger :=
  let events := [transfer, delivery] ++ installationNotice.toList
  if events.contains .outstanding then .outstanding
  else if events.contains .unverified then .unverified
  else
    match transfer, delivery with
    | .occurred a, .occurred b =>
      match installationNotice with
      | some (.occurred c) => .occurred (laterDay (laterDay a b) c)
      | _ => .occurred (laterDay a b)
    | _, _ => .unverified

structure WaitingPeriod where
  requestedOrAgreed : PlainDate
  receiptOfGoods : Trigger
  suppliedGoodsFailToConform : Finding
deriving DecidableEq, Repr

inductive RejectionClock where
  | through (lastDay : PlainDate)
  | waitingForInitialEvents
  | paused
  | unresolved
deriving DecidableEq, Repr

/-- Calculate the ordinary clock through completed, successive waiting
    periods and recognise a repair outstanding on the assessment date.
    Intersecting waits or waits beginning before the initial trigger
    need their own facts and interpretation. -/
private def runClock (assessment initial deadline : PlainDate) (lastReceipt : Option PlainDate) :
    List WaitingPeriod → RejectionClock
  | [] => .through deadline
  | wait :: rest =>
    let requested := wait.requestedOrAgreed
    if compare requested assessment == .gt || compare requested deadline == .gt then .through deadline
    else if compare requested initial != .gt ||
        lastReceipt.any (fun day => compare requested day != .gt) then .unresolved
    else
      match wait.receiptOfGoods with
      | .outstanding => .paused
      | .unverified => .unresolved
      | .occurred received =>
        if compare received requested == .lt then .unresolved
        else if compare received assessment == .gt then .paused
        else
          let length := Day.Offset.ofInt (received.toEpochDay.val - requested.toEpochDay.val + 1)
          let extended := deadline.addDays length
          let sevenDaysAfter := received.addDays 7
          let next := match wait.suppliedGoodsFailToConform with
            | .established => some (laterDay extended sevenDaysAfter)
            | .ruledOut => some extended
            | .unverified =>
              if compare extended sevenDaysAfter != .lt then some extended else none
          match next with
          | some day => runClock assessment initial day (some received) rest
          | none => .unresolved

/-- Section 22. The first clock day is the day after the last trigger.
    The listed waits describe requests for the same goods in order. -/
def shortTermClock (assessment : PlainDate) (lastEvent : Trigger)
    (perishablePeriodDays : Option Nat) (waits : List WaitingPeriod) : RejectionClock :=
  match lastEvent with
  | .outstanding => .waitingForInitialEvents
  | .unverified => .unresolved
  | .occurred last =>
    let duration := min 30 (perishablePeriodDays.getD 30)
    if duration == 0 then .unresolved
    else runClock assessment last (last.addDays (Day.Offset.ofNat duration)) none waits

def withinShortTermTime (day : PlainDate) (clock : RejectionClock) (agreedLaterDeadline : Option PlainDate) :
    Finding :=
  if agreedLaterDeadline.any (fun deadline => compare day deadline != .gt) then .established
  else
    match clock with
    | .through deadline => if compare day deadline == .gt then .ruledOut else .established
    | .waitingForInitialEvents | .paused => .established
    | .unresolved => .unverified

/-- Sections 23(6)–(7). The consumer can exercise the short-term right
    during a requested repair or replacement once a reasonable time has
    been given or allowing that time would cause significant inconvenience. -/
def afterGivingRepairOpportunity (repairOrReplacementRequested reasonableTimeGiven
    significantInconvenienceFromAllowingTime : Finding) : Finding :=
  repairOrReplacementRequested.not.or (reasonableTimeGiven.or significantInconvenienceFromAllowingTime)

def repairOrReplacementAvailable (remedyBasis impossible disproportionateComparedToOther : Finding) :
    Finding :=
  remedyBasis.and (impossible.or disproportionateComparedToOther).not

structure FinalRemedyFacts where
  priorRepairOrReplacementRequestedOrAgreed : Finding
  goodsDeliveredOrMadeAvailableInResponse : Finding
  suppliedGoodsFailToConform : Finding
  neitherRepairNorReplacementCanBeRequired : Finding
  consumerRequiredRepairOrReplacement : Finding
  traderFailedReasonableTimeOrInconvenienceRequirement : Finding
deriving DecidableEq, Repr

/-- Section 24(5)–(7). Completion at the consumer's premises is notified
    by the trader. Delivery or making available concerns the response to
    the request, regardless of whether the same fault remains. -/
def finalRemedyAvailable (basis : Finding) (facts : FinalRemedyFacts) : Finding :=
  let failedAttempt := facts.priorRepairOrReplacementRequestedOrAgreed.and
    (facts.goodsDeliveredOrMadeAvailableInResponse.and facts.suppliedGoodsFailToConform)
  let delayedOrInconvenient := facts.consumerRequiredRepairOrReplacement.and
    facts.traderFailedReasonableTimeOrInconvenienceRequirement
  basis.and (failedAttempt.or (facts.neitherRepairNorReplacementCanBeRequired.or delayedOrInconvenient))

def priceReductionAvailable (finalChoice alreadyExercisedFinalRejection considerationDivisible
    requiredOriginalStateCanBeRestored : Finding) : Finding :=
  [finalChoice, alreadyExercisedFinalRejection.not, considerationDivisible,
    requiredOriginalStateCanBeRestored].foldr Finding.and .established

def priceReductionRefund (paid originalCharge appropriateReduction : Nat) : Nat :=
  paid - (originalCharge - appropriateReduction)

def refundLastDay (traderAgreedEntitlement : PlainDate) : PlainDate :=
  traderAgreedEntitlement.addDays 13

def refundMethodsAllowed (sameMeans consumerExpresslyAgreesOtherwise chargedFee : Finding) : Finding :=
  (sameMeans.or consumerExpresslyAgreesOtherwise).and chargedFee.not

def traderBearsReturnCost (reasonableCost returnedInPersonToPlaceOfPhysicalPossession : Finding) : Finding :=
  reasonableCost.and returnedInPersonToPlaceOfPhysicalPossession.not

def partialRejectionAllowed (hasRightToReject selectionIncludesConformingGoodsOutsideRejectedUnit
    divisionWouldImpairCommercialUnit selectionDividesUnit : Finding) : Finding :=
  hasRightToReject.and (selectionIncludesConformingGoodsOutsideRejectedUnit.not.and
    (divisionWouldImpairCommercialUnit.and selectionDividesUnit).not)

/-- Section 25 distinguishes delivery of too few goods from delivery
    of more than contracted. The section allows trade usage, special
    agreement or a course of dealing to govern the result. -/
structure QuantityOptions where
  rejectAll : Bool
  keepContractQuantityAndRejectSurplus : Bool
  mustPayContractRateIfAllAccepted : Bool
deriving DecidableEq, Repr

def quantityOptions (contracted delivered : Nat) : QuantityOptions :=
  match compare delivered contracted with
  | .lt => ⟨true, false, true⟩
  | .eq => ⟨false, false, false⟩
  | .gt => ⟨true, true, true⟩

/-- Section 26(2)–(5). A defective delivery under an agreed, separately
    priced instalment contract can engage the remedy supported by the
    terms and circumstances. Section 28 governs lateness. -/
def rejectDefectiveInstalment (agreedStatedInstalmentsSeparatelyPaid
    defectiveDeliveryApartFromDelay termsAndCircumstancesPermitRejection : Finding) : Finding :=
  agreedStatedInstalmentsSeparatelyPaid.and
    (defectiveDeliveryApartFromDelay.and termsAndCircumstancesPermitRejection)

/-- Section 20(20) limits the severable-obligation qualification to
    England and Wales and Northern Ireland, subject to the contract and
    instalment conditions in that subsection. -/
def severableQualification (territory : Territory) (finalRight : Bool) (kind : ContractKind)
    (severableContract defectiveInstalmentRuleApplies : Finding) : Finding :=
  if territory == .scotland || (finalRight && kind.isSale) then .ruledOut
  else severableContract.and defectiveInstalmentRuleApplies.not

/-- Sections 24(9)–(13). The vehicle evidence follows the definition
    applicable in the territory, including the statutory adaptation exception. -/
def motorVehicleException (motorVehicleUnderTerritorialDefinition adaptedForDisability
    usableByOnlyOneSuchPersonAtATime : Finding) : Finding :=
  motorVehicleUnderTerritorialDefinition.and (adaptedForDisability.and usableByOnlyOneSuchPersonAtATime).not

def deductionForUseAllowed (rejection : PlainDate) (lastEvent : Trigger)
    (motorVehicle descriptionSpecifiedByOrder actualUse heldOnlyThroughFailedAgreedCollection : Finding) :
    Finding :=
  let afterSixMonths : Finding := match lastEvent with
    | .occurred last =>
      if compare rejection last != .gt then .unverified
      else if compare rejection (lastDayBeginningWith (last.addDays 1) 6) == .gt then
        .established else .ruledOut
    | .outstanding => .unverified
    | .unverified => .unverified
  let eligible := afterSixMonths.or (motorVehicle.or descriptionSpecifiedByOrder)
  actualUse.and (heldOnlyThroughFailedAgreedCollection.not.and eligible)

def defaultDeliveryLastDay (contractDay : PlainDate) : PlainDate :=
  contractDay.addDays 30

/-- Section 28(5)–(8). The facts concern an applicable delivery duty,
    including any agreed time or period and any later appropriate deadline. -/
def terminationForLateDelivery (breachedDeliveryTime traderRefused essentialFromCircumstances
    essentialCommunicatedBeforeContract missedAppropriateExtraDeadline : Finding) : Finding :=
  let immediate := traderRefused.or (essentialFromCircumstances.or essentialCommunicatedBeforeContract)
  breachedDeliveryTime.and (immediate.or missedAppropriateExtraDeadline)

/-- Section 29. The use of a consumer-commissioned carrier advances
    passing of risk where the trader did not name that carrier as an option. -/
def riskPassed (consumerOrDesigneeHasPhysicalPossession deliveredToCarrier
    carrierCommissionedByConsumer carrierNamedByTrader : Finding) : Finding :=
  consumerOrDesigneeHasPhysicalPossession.or
    (deliveredToCarrier.and (carrierCommissionedByConsumer.and carrierNamedByTrader.not))

/-- Section 30. A qualifying business guarantee takes effect on
    delivery as an obligation of the guarantor. -/
def guaranteeBinding (goodsContract noExtraChargeBusinessUndertaking delivered : Finding) : Finding :=
  goodsContract.and (noExtraChargeBusinessUndertaking.and delivered)

structure GuaranteeContents where
  intelligibleContentsAndClaimDetails : Finding
  explainsStatutoryRights : Finding
  inEnglish : Finding
  nameAndAddress : Finding
  durationAndTerritory : Finding
deriving DecidableEq, Repr

def guaranteeContentsComply (offeredInUnitedKingdom : Finding) (contents : GuaranteeContents) : Finding :=
  [contents.intelligibleContentsAndClaimDetails, contents.explainsStatutoryRights,
    offeredInUnitedKingdom.not.or contents.inEnglish, contents.nameAndAddress,
    contents.durationAndTerritory].foldr Finding.and .established

/-- Section 31(1)–(5). This concerns the restrictions imposed by those
    subsections. A term of a hire contract affecting section 17 also
    needs the separate express-term and fairness assessment. -/
def prohibitedRestriction (kind : ContractKind) (sectionNumber : Nat)
    (restrictsLiabilityRightOrRemedyOrEvidence soleWrittenArbitrationAgreement : Finding) : Finding :=
  let listed := (9 ≤ sectionNumber && sectionNumber ≤ 17) || sectionNumber == 28 || sectionNumber == 29
  if !listed || (kind == .hire && sectionNumber == 17) then .ruledOut
  else restrictsLiabilityRightOrRemedyOrEvidence.and soleWrittenArbitrationAgreement.not

def prohibitedHireSectionSeventeenRestriction (expressTermExcludesStatutoryTerm
    inconsistentWithStatutoryTerm : Finding) : Finding :=
  expressTermExcludesStatutoryTerm.and inconsistentWithStatutoryTerm.not

/-- The narrow saved-law conclusion used in *J & H Ritchie v Lloyd*
    [2007] UKHL 9. The agreement and breach of a disclosure term are
    facts of that case. Section 35(6)(a) excludes acceptance by the
    mere request or agreement to repair. -/
def formerLawRejectionRetained (ordinaryRightToReject acceptanceApartFromRepairRequest
    bindingAcceptanceRequiredAfterRepair breachedConditionOfRepairArrangement : Finding) : Finding :=
  ordinaryRightToReject.and (acceptanceApartFromRepairRequest.not.and
    (bindingAcceptanceRequiredAfterRepair.not.or breachedConditionOfRepairArrangement))

/-- *Durkin* [2014] UKSC 21, paras. 25–27. The linked purpose of the
    credit supplied the implied term at issue. A valid rescission of
    the supply contract and notice to the lender supported rescission
    of that restricted-use credit agreement. -/
def durkinCreditRescission (restrictedUseCreditLinkedOnlyToThisSupply
    goodsContractValidlyRescinded notifiedLenderOfCreditRescission : Finding) : Finding :=
  restrictedUseCreditLinkedOnlyToThisSupply.and
    (goodsContractValidlyRescinded.and notifiedLenderOfCreditRescission)

end UKLaw.Legislation.ConsumerGoods
