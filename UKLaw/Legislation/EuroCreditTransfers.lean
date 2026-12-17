import UKLaw.Legislation.ExitDayCommencement

namespace UKLaw.EuroCreditTransfers

open Std.Time AssimilatedLaw ExitDayCommencement

inductive RelevantLegislation where
  | sepaRegulation
  | paymentsInEuro2012
  | creditTransfersAmendment2018
deriving DecidableEq, Repr

/-- S.I. 2018/1199 reg. 15(1) turns on what appears to the Treasury.
    The scheme evidence concerns PSPs in EEA states complying with SEPA
    as it applies in the European Union. -/
structure SchemeEvidence where
  usingSchemesToComply : Finding
  differentRulesForUKTransfers : Finding
  lacksRepresentativesOfUKPSPs : Finding
deriving Repr

def conditionForPower (evidence : SchemeEvidence) : Finding :=
  evidence.usingSchemesToComply.and
    (evidence.differentRulesForUKTransfers.or evidence.lacksRepresentativesOfUKPSPs)

def commencement : Assessment Boundary :=
  (readReference ⟨.exitDay, .on⟩ (madeBeforeExit ⟨2018, 11, 19, by decide +kernel⟩) .ruledOut).map
    ExitReference.boundary

example : commencement = .established (.at ipCompletion) := by decide +kernel

inductive ExerciseEvidence where
  | noExerciseLocated
  | recordedExercise (effectiveAt : CivilInstant) (targets : List RelevantLegislation)
deriving Repr

inductive RevocationResult where
  | beforePowerCommenced
  | needsExerciseEvidence
  | outsideCitedInstrument
  | exerciseAppointed
  | revokedUnderCitedInstrument
deriving DecidableEq, Repr

/-- Read the effect of a separate statutory instrument made under reg. 15.
    The dates and targets of an exercise require that instrument's authority. -/
def revocationByExercise (when : CivilInstant) (item : RelevantLegislation)
    (exercise : ExerciseEvidence) : RevocationResult :=
  if compare when ipCompletion == .lt then .beforePowerCommenced
  else match exercise with
  | .noExerciseLocated => .needsExerciseEvidence
  | .recordedExercise effectiveAt targets =>
    if !targets.contains item then .outsideCitedInstrument
    else if compare when effectiveAt == .lt then .exerciseAppointed
    else .revokedUnderCitedInstrument

example : conditionForPower ⟨.established, .ruledOut, .established⟩ = .established := by decide +kernel
example : conditionForPower ⟨.established, .ruledOut, .unverified⟩ = .unverified := by decide +kernel

theorem unexercisedPowerDoesNotSupplyARevocation (when : CivilInstant) (item : RelevantLegislation) :
    revocationByExercise when item .noExerciseLocated ≠ .revokedUnderCitedInstrument := by
  unfold revocationByExercise
  split <;> simp

inductive ProviderLocation where
  | unitedKingdom
  | gibraltar
  | eea
  | elsewhere
deriving DecidableEq, Repr

def ProviderLocation.qualifying : ProviderLocation → Bool
  | .unitedKingdom | .gibraltar | .eea => true
  | .elsewhere => false

inductive TransactionProviders where
  | sole (location : ProviderLocation)
  | pair (payer payee : ProviderLocation)
deriving Repr

/-- Article 1(1) of the SEPA Regulation gives the provider geography. The
    type of transaction, euro denomination and exclusions are separate. -/
def providersWithinScope : TransactionProviders → Bool
  | .sole location => location == .unitedKingdom
  | .pair payer payee =>
    (payer == .unitedKingdom && payee.qualifying) || (payee == .unitedKingdom && payer.qualifying)

inductive ReachabilityCase where
  | creditTransferToPayee
  | directDebitOfPayer (availableToConsumerPayers : Finding)
deriving Repr

/-- Article 3. A UK-regulated provider reachable for the corresponding
    domestic transaction must also be reachable under a scheme extending to
    the qualifying area. Para. (3) limits the direct debit case. -/
def reachabilityDuty (transaction : ReachabilityCase) (withinRegulation domesticReachability : Finding)
    (ukRegulatedProvider : Finding) (initiatingProviderLocation : ProviderLocation) : Finding :=
  if !initiatingProviderLocation.qualifying then .ruledOut else
    let applicable := (withinRegulation.and domesticReachability).and ukRegulatedProvider
    match transaction with
    | .creditTransferToPayee => applicable
    | .directDebitOfPayer availableToConsumers => applicable.and availableToConsumers

example : reachabilityDuty .creditTransferToPayee .established .established .established .eea = .established :=
  by decide +kernel
example : reachabilityDuty (.directDebitOfPayer .ruledOut) .established .established .established .eea = .ruledOut :=
  by decide +kernel

inductive AccountSpecification where
  | payerMakingCreditTransfer
  | payeeAcceptingCreditTransfer
  | payeeCollectingByDirectDebit
deriving Repr

structure PaymentAccount where
  location : ProviderLocation
  reachableUnderArticle3 : Finding
deriving Repr

/-- Article 9 governs the payer for an outgoing credit transfer and the
    payee for an accepted transfer or a collection by direct debit. -/
def prohibitionOnSpecifyingState (transaction : AccountSpecification) (withinRegulation : Finding)
    (payerAccount payeeAccount : PaymentAccount) : Finding :=
  let account := match transaction with
    | .payerMakingCreditTransfer => payeeAccount
    | .payeeAcceptingCreditTransfer | .payeeCollectingByDirectDebit => payerAccount
  if account.location.qualifying then withinRegulation.and account.reachableUnderArticle3
  else .ruledOut

example : providersWithinScope (.pair .unitedKingdom .gibraltar) = true := by decide +kernel
example : providersWithinScope (.pair .eea .gibraltar) = false := by decide +kernel
example : prohibitionOnSpecifyingState .payeeCollectingByDirectDebit .established
    ⟨.eea, .unverified⟩ ⟨.unitedKingdom, .established⟩ = .unverified := by decide +kernel
example : prohibitionOnSpecifyingState .payerMakingCreditTransfer .established
    ⟨.unitedKingdom, .established⟩ ⟨.eea, .ruledOut⟩ = .ruledOut := by decide +kernel

end UKLaw.EuroCreditTransfers
