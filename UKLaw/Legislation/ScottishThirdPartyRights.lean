import UKLaw.Evidence

namespace UKLaw.ScottishThirdPartyRights

open Std.Time

def assentDay : PlainDate := ⟨2017, 10, 30, by decide +kernel⟩
def principalStart : PlainDate := ⟨2018, 2, 26, by decide +kernel⟩

/-- Section 13 and S.S.I. 2018/8 regulation 2. -/
def sectionStart (number : Nat) : Option PlainDate :=
  if 12 ≤ number && number ≤ 14 then some (assentDay.addDays 1)
  else if 1 ≤ number && number ≤ 11 then some principalStart
  else none

structure Formation where
  contractConstituted : PlainDate
  undertakingAdded : Option PlainDate
deriving Repr

/-- Section 1(5) uses the date the undertaking was added when it was
    absent from the contract as constituted. -/
def relevantDay (formation : Formation) : PlainDate :=
  formation.undertakingAdded.getD formation.contractConstituted

structure ApplicationFacts where
  scotsLawGoverns : Finding
  undertakingConstituted : PlainDate
  appliesToEarlierUndertakingByContract : Finding
deriving Repr

/-- Sections 1–9 and 12. The two dates take their meaning from the law
    of the contract and the evidence of constitution of the undertaking. -/
def sectionsOneToNineApply (day : PlainDate) (facts : ApplicationFacts) : Finding :=
  if compare day principalStart == .lt || compare day facts.undertakingConstituted == .lt then
    .ruledOut
  else if compare facts.undertakingConstituted principalStart == .lt then
    facts.scotsLawGoverns.and facts.appliesToEarlierUndertakingByContract
  else
    facts.scotsLawGoverns

structure AcquisitionFacts where
  personIsContractingParty : Finding
  undertakingByContractingPartyForPersonsBenefit : Finding
  personallyNamed : Finding
  matchesDescriptionInContract : Finding
  expressIntentionAtRelevantTime : Finding
  impliedIntentionAtRelevantTime : Finding
  otherRequirementsForEnforceableObligationMet : Finding
deriving Repr

/-- Sections 1 and 2. The undertaking may concern performance, restraint,
    indemnification or limiting liability or enforcement. The person need
    only be identifiable when claiming the right. Notice, revocability and
    satisfaction of a condition are separate from acquisition. -/
def acquiresRight (day : PlainDate) (application : ApplicationFacts) (facts : AcquisitionFacts) : Finding :=
  [sectionsOneToNineApply day application, facts.personIsContractingParty.not,
   facts.undertakingByContractingPartyForPersonsBenefit,
   facts.personallyNamed.or facts.matchesDescriptionInContract,
   facts.expressIntentionAtRelevantTime.or facts.impliedIntentionAtRelevantTime,
   facts.otherRequirementsForEnforceableObligationMet].foldl Finding.and .established

inductive Condition where
  | unconditional
  | conditional (requiredEventOrNonEventOccurred : Finding)
deriving Repr

/-- Section 2(2). This assesses invocation on the terms of a subsisting
    undertaking. The event may be a required occurrence or non-occurrence. -/
def conditionAllowsInvocation (rightAcquired : Finding) : Condition → Finding
  | .unconditional => rightAcquired
  | .conditional fulfilled => rightAcquired.and fulfilled

structure NoticeFacts where
  contractingPartyNotifiedRightHolderBeforeChange : Finding
  dependsOnEventOrNonEvent : Finding
  conditionUncertainAtNotice : Finding
  contractingPartyWarnedOfThisChangeAtNotice : Finding
deriving Repr

structure RelianceFacts where
  actedOrRefrainedInRelianceBeforeChange : Finding
  effectOfRelianceWasMaterial : Finding
  contractingPartiesAcquiesced : Finding
  contractingPartiesCouldReasonablyForeseeReliance : Finding
  applyingChangeWouldMateriallyDisadvantageHolder : Finding
  contractPermitsChange : Finding
  contractProvidesThatRelianceDoesNotAffectPower : Finding
  holderKnewOrOughtToKnowProvisionBeforeReliance : Finding
deriving Repr

structure ChangeFacts where
  undertakingCancelledOrModifiedByParties : Finding
  contractProhibitsThisChange : Finding
  claimArisesFromPreChangeEventOrNonEvent : Finding
  contractAllowsRetroactiveEffect : Finding
  rightHolderAssentedToThisChange : Finding
  notice : NoticeFacts
  reliance : RelianceFacts
deriving Repr

/-- Section 4. The protection follows the part of the invocation that
    arises from the event or non-event before the change. -/
def protectsEarlierEvent (facts : ChangeFacts) : Finding :=
  facts.claimArisesFromPreChangeEventOrNonEvent.and facts.contractAllowsRetroactiveEffect.not

/-- Section 5. The notice must precede the change and concern a right
    already acquired. The warning and assent relate to the actual change. -/
def protectsAfterNotice (facts : ChangeFacts) : Finding :=
  let notice := facts.notice
  let conditionStillUncertain := notice.dependsOnEventOrNonEvent.and notice.conditionUncertainAtNotice
  [notice.contractingPartyNotifiedRightHolderBeforeChange, conditionStillUncertain.not,
   notice.contractingPartyWarnedOfThisChangeAtNotice.not,
   facts.rightHolderAssentedToThisChange.not].foldl Finding.and .established

/-- Section 6(1)–(4). The effect of relying and the adverse effect of
    applying the change are separate materiality requirements. -/
def protectsReliance (facts : ChangeFacts) : Finding :=
  let reliance := facts.reliance
  let partiesCouldExpectReliance := reliance.contractingPartiesAcquiesced.or
    reliance.contractingPartiesCouldReasonablyForeseeReliance
  let knownReservation := [reliance.contractPermitsChange, reliance.contractProvidesThatRelianceDoesNotAffectPower,
    reliance.holderKnewOrOughtToKnowProvisionBeforeReliance].foldl Finding.and .established
  [reliance.actedOrRefrainedInRelianceBeforeChange, reliance.effectOfRelianceWasMaterial,
   partiesCouldExpectReliance, reliance.applyingChangeWouldMateriallyDisadvantageHolder,
   knownReservation.not, facts.rightHolderAssentedToThisChange.not].foldl Finding.and .established

/-- Sections 3–6. Applies to a change in so far as it affects the specified
    invocation. The original terms can survive on any of the three grounds. -/
def changeAffectsInvocation (invokingUnderStatutoryRight : Finding) (facts : ChangeFacts) : Finding :=
  let statutoryProtection := (protectsEarlierEvent facts).or
    ((protectsAfterNotice facts).or (protectsReliance facts))
  [invokingUnderStatutoryRight, facts.undertakingCancelledOrModifiedByParties,
   facts.contractProhibitsThisChange.not, statutoryProtection.not].foldl Finding.and .established

inductive Plea where
  | personalBarOnChangingUndertaking
  | waiverOfPowerToChangeUndertaking
  | other
deriving Repr

/-- Section 6(5). This governs the plea in legal proceedings on the right. -/
def pleaBarred (invokingUnderStatutoryRight : Finding) : Plea → Finding
  | .personalBarOnChangingUndertaking | .waiverOfPowerToChangeUndertaking => invokingUnderStatutoryRight
  | .other => .ruledOut

/-- Section 7. The comparator is the remedy for breach available to
    a contracting party on the same undertaking in its favour. -/
def remedyAvailable (hasStatutoryRight breach remedyAvailableToParty contractProvidesOtherwise : Finding) : Finding :=
  [hasStatutoryRight, breach, remedyAvailableToParty,
   contractProvidesOtherwise.not].foldl Finding.and .established

/-- Section 8. As well as being available against a contracting party,
    the defence must be relevant to the undertaking. -/
def defenceAvailable (claimUnderStatutoryRight defenceAvailableAgainstParty relevantToUndertaking
    contractProvidesOtherwise : Finding) : Finding :=
  [claimUnderStatutoryRight, defenceAvailableAgainstParty, relevantToUndertaking,
   contractProvidesOtherwise.not].foldl Finding.and .established

structure ArbitrationFacts where
  agreementCoversMatter : Finding
  disputeConcernsUndertakingInvokedUnderStatutoryRight : Finding
  hasStatutoryRightToInvokeArbitrationUndertaking : Finding
  didWhatAgreementRequiresToSubmitDispute : Finding
  soughtSistOnBasisOfAgreement : Finding
deriving Repr

/-- Section 9(1)–(4). One route follows the undertaking already being
    invoked. The other concerns the right to arbitration itself and
    requires submission or a request to sist on the basis of the agreement. -/
def deemedArbitrationParty (facts : ArbitrationFacts) : Finding :=
  let invokedArbitration := facts.didWhatAgreementRequiresToSubmitDispute.or facts.soughtSistOnBasisOfAgreement
  let directRoute := facts.hasStatutoryRightToInvokeArbitrationUndertaking.and invokedArbitration
  facts.agreementCoversMatter.and (facts.disputeConcernsUndertakingInvokedUnderStatutoryRight.or directRoute)

/-- Section 9(5). Bringing legal proceedings supplies no renunciation.
    Any independent act of renunciation requires its own evidence. -/
def arbitrationRightAfterFiling (hasArbitrationRight renouncedApartFromFiling : Finding) : Finding :=
  hasArbitrationRight.and renouncedApartFromFiling.not

/-- Section 10 classifies the undertaking for the Prescription and
    Limitation (Scotland) Act 1973. Either kind of enforceable right can
    establish that classification. -/
def obligationForPrescription (day : PlainDate) (enforceableUnderStatute enforceableUnderCommonLaw : Finding) : Finding :=
  if compare day principalStart == .lt then .ruledOut else
    enforceableUnderStatute.or enforceableUnderCommonLaw

/-- The Engine Yard [2024] CSOH 13 paragraphs 22–23 and 29. A benefit
    incidental to a term made for another purpose cannot establish an
    earlier common-law right. Any other common-law requirements are
    supplied separately. -/
def formerRightOnFormation (outsideContract intendedSubstantiveBenefit otherCommonLawRequirementsMet : Finding) : Finding :=
  outsideContract.and (intendedSubstantiveBenefit.and otherCommonLawRequirementsMet)

structure Replacement where
  statutoryReplacementTookEffect : PlainDate
  gaveFormerHolderAnEnforceableStatutoryRightToSameUndertaking : Finding
deriving Repr

/-- Section 11(2). The evidence identifies when the qualification of the
    old right took effect through a modification. It concerns the person
    who held the common-law right then and the same undertaking. -/
def commonLawRightDisplaced (day : PlainDate) (event : Replacement) : Finding :=
  if compare day principalStart == .lt || compare day event.statutoryReplacementTookEffect == .lt then
    .ruledOut
  else event.gaveFormerHolderAnEnforceableStatutoryRightToSameUndertaking

/-- Section 11(1)–(3). Pass the displacement evidence with the older right
    even if the right is transferred or the statutory right is relinquished.
    Absence of a replacement record means the undertaking has been checked
    and no qualifying change exists. Other common-law requirements remain. -/
def commonLawRightMayBeInvoked (day contractConstituted : PlainDate) (hasFormerRight : Finding)
    (replacement : Option Replacement) : Finding :=
  if compare day contractConstituted == .lt || compare contractConstituted principalStart != .lt then
    .ruledOut
  else
    let displaced := (replacement.map (commonLawRightDisplaced day)).getD .ruledOut
    hasFormerRight.and displaced.not

end UKLaw.ScottishThirdPartyRights
