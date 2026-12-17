import UKLaw.Core

namespace UKLaw.Procurement

open Std.Time

def mainCommencementDay : PlainDate := ⟨2025, 2, 24, by decide +kernel⟩
def priorNoticeCutoff : PlainDate := ⟨2023, 5, 26, by decide +kernel⟩
def lastDayToChangeSavedSystem : PlainDate := ⟨2026, 2, 23, by decide +kernel⟩
def finalDayOfSavedSystem : PlainDate := ⟨2029, 2, 23, by decide +kernel⟩
def originalPublicationPlatformChangeDay : PlainDate := ⟨2026, 10, 1, by decide +kernel⟩
def publicationDeferralDay : PlainDate := ⟨2026, 7, 1, by decide +kernel⟩
def publicationPlatformChangeDay : PlainDate := ⟨2027, 5, 1, by decide +kernel⟩
def generalPaymentsComplianceStart : PlainDate := ⟨2026, 1, 1, by decide +kernel⟩
def welshPaymentsComplianceStart : PlainDate := ⟨2026, 4, 1, by decide +kernel⟩
def generalPaymentInformationStart : PlainDate := ⟨2026, 4, 1, by decide +kernel⟩

private def before (day cutoff : PlainDate) : Bool := compare day cutoff == .lt

private def opposite : Finding → Finding
  | .established => .ruledOut
  | .ruledOut => .established
  | .unverified => .unverified

inductive LegacyRegime where
  | defenceAndSecurity2011
  | publicContracts2015
  | concessions2016
  | utilities2016
deriving DecidableEq, Repr

/-- Each qualifying constructor describes the step cited in regulations
    3, 5, 7 and 8 of S.I. 2024/716. The associated evidence establishes
    compliance with the applicable legacy procedure. -/
inductive Step where
  | awardedContract
  | concludedFramework
  | establishedDynamicPurchasingSystem
  | soughtDefencePartBOffers
  | contactedOperatorForDefenceNegotiation
  | submittedDefenceRestrictedNotice
  | submittedDefenceNegotiatedNotice
  | submittedDefenceDialogueNotice
  | submittedPublicContractsPriorInformationCall
  | contactedOperatorForPublicContractsNegotiation
  | submittedPublicContractsContractNotice
  | submittedPublicContractsContestNotice
  | publishedVoluntaryTransparencyNotice
  | publishedContractOpportunityOnContractsFinder
  | submittedConcessionNotice
  | submittedConcessionsPriorInformationNotice
  | submittedUtilitiesPeriodicIndicativeCall
  | contactedOperatorForUtilitiesSpecialContract
  | contactedOperatorForUtilitiesNegotiation
  | submittedUtilitiesQualificationNotice
  | submittedUtilitiesContractNotice
  | submittedUtilitiesContestNotice
  | submittedUnpublishedVoluntaryTransparencyNotice
  | publishedPipelineNotice
  | other
deriving DecidableEq, Repr

def deadlineForSaving : LegacyRegime → Step → Option PlainDate
  | .defenceAndSecurity2011, .awardedContract | .defenceAndSecurity2011, .concludedFramework
  | .defenceAndSecurity2011, .soughtDefencePartBOffers
  | .defenceAndSecurity2011, .contactedOperatorForDefenceNegotiation
  | .defenceAndSecurity2011, .submittedDefenceRestrictedNotice
  | .defenceAndSecurity2011, .submittedDefenceNegotiatedNotice
  | .defenceAndSecurity2011, .submittedDefenceDialogueNotice => some mainCommencementDay
  | .publicContracts2015, .submittedPublicContractsPriorInformationCall
  | .utilities2016, .submittedUtilitiesPeriodicIndicativeCall => some priorNoticeCutoff
  | .publicContracts2015, .awardedContract | .publicContracts2015, .concludedFramework
  | .publicContracts2015, .establishedDynamicPurchasingSystem
  | .publicContracts2015, .contactedOperatorForPublicContractsNegotiation
  | .publicContracts2015, .submittedPublicContractsContractNotice
  | .publicContracts2015, .submittedPublicContractsContestNotice
  | .publicContracts2015, .publishedVoluntaryTransparencyNotice
  | .publicContracts2015, .publishedContractOpportunityOnContractsFinder => some mainCommencementDay
  | .concessions2016, .awardedContract | .concessions2016, .submittedConcessionNotice
  | .concessions2016, .submittedConcessionsPriorInformationNotice => some mainCommencementDay
  | .utilities2016, .awardedContract | .utilities2016, .concludedFramework
  | .utilities2016, .establishedDynamicPurchasingSystem
  | .utilities2016, .contactedOperatorForUtilitiesSpecialContract
  | .utilities2016, .contactedOperatorForUtilitiesNegotiation
  | .utilities2016, .submittedUtilitiesQualificationNotice
  | .utilities2016, .submittedUtilitiesContractNotice
  | .utilities2016, .submittedUtilitiesContestNotice => some mainCommencementDay
  | _, _ => none

structure StepEvidence where
  step : Step
  takenOn : Option PlainDate
  qualifyingLegacyStep : Finding
deriving DecidableEq, Repr

def savingForStep (regime : LegacyRegime) (evidence : StepEvidence) : Finding :=
  match deadlineForSaving regime evidence.step with
  | none => .ruledOut
  | some cutoff =>
    let timely := match evidence.takenOn with
      | none => .unverified
      | some day => if before day cutoff then .established else .ruledOut
    evidence.qualifyingLegacyStep.and timely

/-- A known qualifying step is sufficient. The negative conclusion uses
    a review of the record for all qualifying steps for that regime. -/
def savedUnder (regime : LegacyRegime) (evidence : List StepEvidence) (completeReview : Bool) : Finding :=
  let startingFinding := if completeReview then Finding.ruledOut else .unverified
  evidence.foldl (fun found step => found.or (savingForStep regime step)) startingFinding

inductive GoverningRegime where
  | saved (regime : LegacyRegime)
  | underProcurementAct
deriving DecidableEq, Repr

/-- The facts include classification within the Act's ordinary scope.
    A review of the relevant legacy regime supplies the saving evidence. -/
def regimeAfterTransition (onDay : PlainDate) (legacy : LegacyRegime) (saving ordinaryActScope : Finding) :
    Assessment GoverningRegime :=
  if before onDay mainCommencementDay then .outsideRule
  else match saving with
  | .established => .established (.saved legacy)
  | .unverified => .needsEvidence .transitionalRegulations
  | .ruledOut => match ordinaryActScope with
    | .established => .established .underProcurementAct
    | .ruledOut => .outsideRule
    | .unverified => .needsEvidence .applicableRegime

/-- Regulations 5(4)(b) and 8(4)(b)–(c) use the same end-day rules
    for saved dynamic purchasing systems and utilities qualification systems. -/
def savedSystemLastDay (existingLastDay : PlainDate) : PlainDate :=
  if before existingLastDay finalDayOfSavedSystem then existingLastDay else finalDayOfSavedSystem

def mayChangeSavedSystemPeriod (onDay : PlainDate) : Bool :=
  compare onDay lastDayToChangeSavedSystem != .gt

inductive SavedPublicContractInformation where
  | linkedToContractNotice
  | linkedToContractAwardNotice
  | aboutFrameworkAward
  | aboutBelowThresholdAward
deriving DecidableEq, Repr

inductive PublicationDestination where
  | contractsFinder
  | centralDigitalPlatform
  | requirementOmitted
deriving DecidableEq, Repr

/-- From 1 May 2027, S.I. 2026/360 as amended substitutes the platform for
    the surviving publication duties in saved regulations 108 and 112.
    Regulation 106 and the award-notice route in regulation 108(1)(a) are omitted. -/
def savedPublicationDestination (onDay : PlainDate) (information : SavedPublicContractInformation) :
    PublicationDestination :=
  if before onDay publicationPlatformChangeDay then .contractsFinder
  else match information with
  | .linkedToContractNotice | .linkedToContractAwardNotice => .requirementOmitted
  | .aboutFrameworkAward | .aboutBelowThresholdAward => .centralDigitalPlatform

structure ContractInformation where
  procurementActApplies : Finding
  publicContract : Finding
  enteredOn : PlainDate
  lightTouch : Finding
  privateUtility : Finding
  userChoiceDirectAward : Finding
  estimatedValuePence : Option Nat
  devolvedWelshOrTransferredNIAuthority : Finding
  reservedProcurementArrangement : Finding
  devolvedWelshOrTransferredNIArrangement : Finding
deriving DecidableEq, Repr

/-- Section 53(6) removes both section 53 duties in the specified cases. -/
def section53Applies (facts : ContractInformation) : Finding :=
  if before facts.enteredOn mainCommencementDay then .ruledOut
  else
    (facts.procurementActApplies.and facts.publicContract).and
      (opposite (facts.privateUtility.or facts.userChoiceDirectAward))

private def disclosureDeadline (enteredOn : PlainDate) (lightTouch : Finding)
    (lightTouchDays otherDays : Nat) : Assessment PlainDate :=
  match lightTouch with
  | .established => .established (enteredOn.addDays (Day.Offset.ofNat (lightTouchDays - 1)))
  | .ruledOut => .established (enteredOn.addDays (Day.Offset.ofNat (otherDays - 1)))
  | .unverified => .needsEvidence .subjectMatter

def contractDetailsNoticeDeadline (facts : ContractInformation) : Assessment PlainDate :=
  match section53Applies facts with
  | .established => disclosureDeadline facts.enteredOn facts.lightTouch 120 30
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .applicableRegime

/-- The £5 million comparison is strict. Section 53(4) limits the
    contract-copy duty for the listed devolved authorities and arrangements. -/
def section53CopyDuty (facts : ContractInformation) : Finding :=
  let aboveThreshold := match facts.estimatedValuePence with
    | none => Finding.unverified
    | some value => if value > 500000000 then .established else .ruledOut
  let authorityExemption := facts.devolvedWelshOrTransferredNIAuthority.and
    (opposite facts.reservedProcurementArrangement)
  let devolvedExemption := authorityExemption.or facts.devolvedWelshOrTransferredNIArrangement
  (section53Applies facts).and (aboveThreshold.and (opposite devolvedExemption))

def contractCopyDeadline (facts : ContractInformation) : Assessment PlainDate :=
  match section53CopyDuty facts with
  | .established => disclosureDeadline facts.enteredOn facts.lightTouch 180 90
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .subjectMatter

structure PaymentReportingScope where
  publicContractAwardedUnderAct : Finding
  devolvedWelshAuthority : Finding
  transferredNorthernIrelandAuthority : Finding
  devolvedWelshArrangement : Finding
  transferredNorthernIrelandArrangement : Finding
  reservedArrangement : Finding
  privateUtility : Finding
  utilitiesContract : Finding
  schoolAward : Finding
  concessionContract : Finding
deriving DecidableEq, Repr

/-- Regulation 2(3) of S.I. 2025/1316 defines the Welsh phase by the
    authority and arrangement. An arrangement can affect the result
    even when the authority is outside Wales. -/
def regulatedByWelshMinisters (scope : PaymentReportingScope) : Finding :=
  let exceptedArrangement := scope.reservedArrangement.or scope.transferredNorthernIrelandArrangement
  scope.devolvedWelshArrangement.or (scope.devolvedWelshAuthority.and (opposite exceptedArrangement))

def paymentsComplianceStart (scope : PaymentReportingScope) : Assessment PlainDate :=
  let excluded := (scope.transferredNorthernIrelandAuthority.or scope.privateUtility).or
    (scope.schoolAward.or scope.concessionContract)
  match scope.publicContractAwardedUnderAct.and (opposite excluded) with
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .subjectMatter
  | .established => match regulatedByWelshMinisters scope with
    | .established => .established welshPaymentsComplianceStart
    | .ruledOut => .established generalPaymentsComplianceStart
    | .unverified => .needsEvidence .territorialApplication

private def reportingHalfYearEnd (day : PlainDate) : PlainDate :=
  if compare day.month 3 != .gt then PlainDate.ofYearMonthDayClip day.year 3 31
  else if compare day.month 9 != .gt then PlainDate.ofYearMonthDayClip day.year 9 30
  else PlainDate.ofYearMonthDayClip (day.year + 1) 3 31

/-- Section 69 covers a payment made or a sum becoming payable during
    the period. Publication is due within a period beginning with the last day. -/
def paymentsComplianceDeadline (scope : PaymentReportingScope) (eventDay : PlainDate)
    (paymentMadeOrSumBecamePayable : Finding) : Assessment PlainDate :=
  (paymentsComplianceStart scope).andThen fun start =>
    if before eventDay start then .outsideRule
    else match paymentMadeOrSumBecamePayable with
    | .established => .established ((reportingHalfYearEnd eventDay).addDays 29)
    | .ruledOut => .outsideRule
    | .unverified => .needsEvidence .subjectMatter

inductive PaymentProcurementStep where
  | publishedTenderNotice
  | providedQualifyingUtilitiesNotice
  | publishedTransparencyNotice
  | contactedSupplierForFrameworkAwardWithoutEarlierNotice
  | publishedBelowThresholdTenderNotice
  | invitedBelowThresholdTenders
  | contactedSupplierForBelowThresholdAwardWithoutNoticeOrInvitation
  | other
deriving DecidableEq, Repr

/-- Regulation 6 of S.I. 2026/360 supplies the prior steps that preserve
    the earlier reading of the payment-information provisions. -/
def paymentInformationSavedByStep (step : PaymentProcurementStep) (occurred : Option PlainDate) (qualifies : Finding) :
    Finding :=
  if step == .other then .ruledOut
  else
    let timely := match occurred with
      | some day => if before day generalPaymentInformationStart then Finding.established else .ruledOut
      | none => .unverified
    timely.and qualifies

private def reportingQuarterEnd (day : PlainDate) : PlainDate :=
  if compare day.month 3 != .gt then PlainDate.ofYearMonthDayClip day.year 3 31
  else if compare day.month 6 != .gt then PlainDate.ofYearMonthDayClip day.year 6 30
  else if compare day.month 9 != .gt then PlainDate.ofYearMonthDayClip day.year 9 30
  else PlainDate.ofYearMonthDayClip day.year 12 31

/-- Section 70 and regulation 38A under the appointment in S.I. 2025/1316.
    A finding about earlier procurement steps concerns the procedure
    for this contract. The payment amount is expressed in pence. -/
def paymentInformationDeadline (scope : PaymentReportingScope) (paymentDay : PlainDate) (paymentPence : Nat)
    (savedFromPaymentAmendments : Finding) : Assessment PlainDate :=
  if before paymentDay generalPaymentInformationStart || paymentPence ≤ 3000000 then .outsideRule
  else
    let exceptedNI := scope.transferredNorthernIrelandAuthority.and
      (opposite (scope.reservedArrangement.or scope.devolvedWelshArrangement))
    let excluded := (scope.privateUtility.and scope.utilitiesContract).or
      ((scope.schoolAward.or scope.concessionContract).or (exceptedNI.or scope.transferredNorthernIrelandArrangement))
    let applies := (scope.publicContractAwardedUnderAct.and (opposite (regulatedByWelshMinisters scope))).and
      (opposite (excluded.or savedFromPaymentAmendments))
    match applies with
    | .established => .established ((reportingQuarterEnd paymentDay).addDays 29)
    | .ruledOut => .outsideRule
    | .unverified => .needsEvidence .applicableRegime

structure SuspensionEvidence where
  governedByAct : Finding
  enteringOrModifyingCoveredContract : Finding
  proceedingsCommencedDuringApplicableStandstill : Finding
  contractingAuthorityNotifiedDuringApplicableStandstill : Finding
  restrictionLiftedForThisAction : Finding
  firstInstanceProceedingsDisposedOf : Finding
  extensionOrderInEffect : Finding
deriving DecidableEq, Repr

/-- Section 101 concerns the statutory restriction. A court order under
    section 102 can lift or modify its application to a particular action. -/
def statutorySuspensionApplies (facts : SuspensionEvidence) : Finding :=
  let trigger := (facts.governedByAct.and facts.enteringOrModifyingCoveredContract).and
    (facts.proceedingsCommencedDuringApplicableStandstill.and facts.contractingAuthorityNotifiedDuringApplicableStandstill)
  let finalDisposal := facts.firstInstanceProceedingsDisposedOf.and (opposite facts.extensionOrderInEffect)
  trigger.and (opposite (facts.restrictionLiftedForThisAction.or finalDisposal))

theorem noticesHaveDistinctDeadlinesAndModes :
    savingForStep .publicContracts2015 ⟨.submittedPublicContractsContractNotice, some (mainCommencementDay.addDays (-1)), .established⟩ = .established ∧
    savingForStep .publicContracts2015 ⟨.submittedPublicContractsContractNotice, some mainCommencementDay, .established⟩ = .ruledOut ∧
    savingForStep .publicContracts2015 ⟨.submittedUnpublishedVoluntaryTransparencyNotice, some (mainCommencementDay.addDays (-1)), .established⟩ = .ruledOut ∧
    savingForStep .publicContracts2015 ⟨.publishedPipelineNotice, some (mainCommencementDay.addDays (-1)), .established⟩ = .ruledOut ∧
    savingForStep .utilities2016 ⟨.submittedUtilitiesPeriodicIndicativeCall, some priorNoticeCutoff, .established⟩ = .ruledOut ∧
    savingForStep .utilities2016 ⟨.submittedUtilitiesPeriodicIndicativeCall, some (priorNoticeCutoff.addDays (-1)), .established⟩ = .established :=
  by decide +kernel

theorem missingEvidenceCannotSelectTheNewRegime :
    regimeAfterTransition mainCommencementDay .concessions2016 (savedUnder .concessions2016 [] false) .established =
      .needsEvidence .transitionalRegulations ∧
    regimeAfterTransition mainCommencementDay .concessions2016 (savedUnder .concessions2016 [] true) .established =
      .established .underProcurementAct := by decide +kernel

theorem savedPurchasingSystemsUseAnEndDateAndASeparateFreezeDate :
    savedSystemLastDay (finalDayOfSavedSystem.addDays 1) = finalDayOfSavedSystem ∧
    savedSystemLastDay lastDayToChangeSavedSystem = lastDayToChangeSavedSystem ∧
    mayChangeSavedSystemPeriod lastDayToChangeSavedSystem = true ∧
    mayChangeSavedSystemPeriod (lastDayToChangeSavedSystem.addDays 1) = false :=
  by decide +kernel

theorem savedAwardPublicationChangesPlatformAtTheBoundary :
    before publicationDeferralDay originalPublicationPlatformChangeDay = true ∧
    savedPublicationDestination originalPublicationPlatformChangeDay .linkedToContractAwardNotice = .contractsFinder ∧
    savedPublicationDestination (publicationPlatformChangeDay.addDays (-1)) .aboutFrameworkAward = .contractsFinder ∧
    savedPublicationDestination publicationPlatformChangeDay .aboutFrameworkAward = .centralDigitalPlatform ∧
    savedPublicationDestination publicationPlatformChangeDay .aboutBelowThresholdAward = .centralDigitalPlatform ∧
    savedPublicationDestination publicationPlatformChangeDay .linkedToContractAwardNotice = .requirementOmitted ∧
    savedPublicationDestination publicationPlatformChangeDay .linkedToContractNotice = .requirementOmitted :=
  by decide +kernel

private def typicalPublicContract : ContractInformation := {
  procurementActApplies := .established
  publicContract := .established
  enteredOn := mainCommencementDay
  lightTouch := .ruledOut
  privateUtility := .ruledOut
  userChoiceDirectAward := .ruledOut
  estimatedValuePence := some 500000001
  devolvedWelshOrTransferredNIAuthority := .ruledOut
  reservedProcurementArrangement := .ruledOut
  devolvedWelshOrTransferredNIArrangement := .ruledOut
}

theorem contractDetailsAndContractCopyHaveSeparateDeadlines :
    contractDetailsNoticeDeadline typicalPublicContract = .established (mainCommencementDay.addDays 29) ∧
    contractCopyDeadline typicalPublicContract = .established (mainCommencementDay.addDays 89) ∧
    contractDetailsNoticeDeadline { typicalPublicContract with lightTouch := .established } =
      .established (mainCommencementDay.addDays 119) ∧
    contractCopyDeadline { typicalPublicContract with lightTouch := .established } =
      .established (mainCommencementDay.addDays 179) ∧
    contractCopyDeadline { typicalPublicContract with estimatedValuePence := some 500000000 } = .outsideRule :=
  by decide +kernel

theorem statutoryExemptionsHaveTheCorrectScope :
    contractDetailsNoticeDeadline { typicalPublicContract with devolvedWelshOrTransferredNIArrangement := .established } =
      .established (mainCommencementDay.addDays 29) ∧
    contractCopyDeadline { typicalPublicContract with devolvedWelshOrTransferredNIArrangement := .established } = .outsideRule ∧
    contractDetailsNoticeDeadline { typicalPublicContract with privateUtility := .established } = .outsideRule ∧
    contractCopyDeadline { typicalPublicContract with userChoiceDirectAward := .established } = .outsideRule :=
  by decide +kernel

private def generalPaymentScope : PaymentReportingScope := {
  publicContractAwardedUnderAct := .established
  devolvedWelshAuthority := .ruledOut
  transferredNorthernIrelandAuthority := .ruledOut
  devolvedWelshArrangement := .ruledOut
  transferredNorthernIrelandArrangement := .ruledOut
  reservedArrangement := .ruledOut
  privateUtility := .ruledOut
  utilitiesContract := .ruledOut
  schoolAward := .ruledOut
  concessionContract := .ruledOut
}

theorem firstPaymentsComplianceDeadlineDependsOnWelshArrangement :
    paymentsComplianceDeadline generalPaymentScope generalPaymentsComplianceStart .established =
      .established ⟨2026, 4, 29, by decide +kernel⟩ ∧
    paymentsComplianceDeadline { generalPaymentScope with devolvedWelshArrangement := .established }
      welshPaymentsComplianceStart .established = .established ⟨2026, 10, 29, by decide +kernel⟩ ∧
    paymentsComplianceDeadline { generalPaymentScope with devolvedWelshAuthority := .established, reservedArrangement := .established }
      generalPaymentsComplianceStart .established = .established ⟨2026, 4, 29, by decide +kernel⟩ := by decide +kernel

theorem paymentInformationUsesStrictAmountAndEarlierProcedureTests :
    paymentInformationDeadline generalPaymentScope generalPaymentInformationStart 3000000 .ruledOut = .outsideRule ∧
    paymentInformationDeadline generalPaymentScope generalPaymentInformationStart 3000001 .ruledOut =
      .established ⟨2026, 7, 29, by decide +kernel⟩ ∧
    paymentInformationDeadline generalPaymentScope generalPaymentInformationStart 3000001
      (paymentInformationSavedByStep .publishedTransparencyNotice (some (generalPaymentInformationStart.addDays (-1))) .established) =
      .outsideRule ∧
    paymentInformationDeadline generalPaymentScope generalPaymentInformationStart 3000001
      (paymentInformationSavedByStep .publishedTransparencyNotice (some generalPaymentInformationStart) .established) =
      .established ⟨2026, 7, 29, by decide +kernel⟩ := by decide +kernel

theorem statutorySuspensionRequiresProceedingsAndNotificationDuringStandstill :
    statutorySuspensionApplies ⟨.established, .established, .established, .ruledOut, .ruledOut, .ruledOut, .ruledOut⟩ =
      .ruledOut ∧
    statutorySuspensionApplies ⟨.established, .established, .established, .established, .ruledOut, .ruledOut, .ruledOut⟩ =
      .established ∧
    statutorySuspensionApplies ⟨.established, .established, .established, .established, .ruledOut, .established, .ruledOut⟩ =
      .ruledOut ∧
    statutorySuspensionApplies ⟨.established, .established, .established, .established, .ruledOut, .established, .established⟩ =
      .established := by decide +kernel

end UKLaw.Procurement
