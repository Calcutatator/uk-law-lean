import UKLaw.Interpretation.Repeal

namespace UKLaw.Interpretation.NorthernIreland

inductive EndingKind where
  | repeal
  | revocation
  | statutoryDeclarationOfCessation
  | expiryLapseOrOtherCessation
deriving DecidableEq, Repr

inductive SavingSubject where
  | generalMatter (subject : UKLaw.Interpretation.SavingSubject)
  | offenceAgainstFormerProvision (committed : Option CivilInstant)
  | continuationOfInstrumentMadeUnderFormerProvision
  | inferenceOfPreviousForceFromRepeal
deriving DecidableEq, Repr

inductive SavingEffect where
  | generalProtection (effect : UKLaw.Interpretation.SavingEffect)
  | offenceUnaffected
  | section28DoesNotAuthorizeInstrumentContinuance
  | repealDoesNotDeclarePriorForce
deriving DecidableEq, Repr

/-- Interpretation Act (Northern Ireland) 1954 ss. 2, 27 and 28. A statutory declaration
    of cessation has the same effect as a repeal to the extent declared. Expiry or lapse is
    assessed as if the enactment had ended by repeal or revocation at that time. The mere
    presence of a specific saving is insufficient to displace these defaults under s. 28(5). -/
def savings (applies contraryIntention : Finding) (kind : EndingKind) (ends asOf : CivilInstant)
    (subject : SavingSubject) : Assessment SavingEffect :=
  if compare asOf ends == .lt then .outsideRule
  else underDefaultRule applies contraryIntention <|
    match subject with
    | .generalMatter subject =>
      (generalProtectionAt ends subject).map .generalProtection
    | .offenceAgainstFormerProvision time =>
      match time with
      | none => .needsEvidence .accruedMatter
      | some atTime =>
        if compare atTime ends == .lt then .established .offenceUnaffected else .outsideRule
    | .continuationOfInstrumentMadeUnderFormerProvision =>
      .established .section28DoesNotAuthorizeInstrumentContinuance
    | .inferenceOfPreviousForceFromRepeal =>
      match kind with
      | .revocation => .outsideRule
      | .repeal | .statutoryDeclarationOfCessation => .established .repealDoesNotDeclarePriorForce
      | .expiryLapseOrOtherCessation => .outsideRule

/-- Section 29(1) applies to a reference in another statutory provision, statutory
    instrument or statutory document. The repealing or revoking enactment re-enacts the
    predecessor with or without modification. -/
def referenceAfterReenactment (change : Reenactment) (asOf : CivilInstant)
    (printedReference : Enactment) (eligibleStatutoryText : Finding) : Assessment Enactment :=
  if printedReference != change.former then .outsideRule
  else match eligibleStatutoryText with
    | .ruledOut => .outsideRule
    | .unverified => .needsEvidence .referenceContext
    | .established => change.successorAt asOf

/-- The relationship and timing are assessed for the scope of the particular question.
    A substitution can qualify for s. 29(2)–(3) even when it does not re-enact the subject
    of a surviving reference. -/
structure Substitution where
  former : Enactment
  successor : Enactment
  effectiveAt : CivilInstant
  applicable : Finding
  substitutesByAmendmentRevisionOrConsolidation : Finding
  contraryIntention : Finding

private def afterSubstitution (change : Substitution) (asOf : CivilInstant)
    (result : Assessment α) : Assessment α :=
  if compare asOf change.effectiveAt == .lt then .outsideRule
  else underDefaultRule change.applicable change.contraryIntention <|
    match change.substitutesByAmendmentRevisionOrConsolidation with
    | .established => result
    | .ruledOut => .outsideRule
    | .unverified => .needsEvidence .replacement

inductive SubjectMatterMatch where
  | relatedPortion (provision : Enactment)
  | noRelatedPortion
  | unverified
deriving DecidableEq, Repr

inductive SubstitutedReference where
  | readAs (relatedPortion : Enactment)
  | formerRemainsForReference (former referring : Enactment)
deriving DecidableEq, Repr

/-- Interpretation Act (Northern Ireland) 1954 s. 29(3)(b). Where the source provision
    survives and the transaction, matter or thing is subsequent, a match must be to the
    related part of the successor. With no related part, the former provision survives
    only so far as necessary for the particular referring provision. -/
def referenceAfterSubstitution (change : Substitution) (asOf : CivilInstant)
    (printedReference referringProvision : Enactment) (referringProvisionSurvives subsequent : Finding)
    (relatedText : SubjectMatterMatch) : Assessment SubstitutedReference :=
  if printedReference != change.former then .outsideRule
  else afterSubstitution change asOf <|
    match referringProvisionSurvives, subsequent, relatedText with
    | .ruledOut, _, _ | _, .ruledOut, _ => .outsideRule
    | .unverified, _, _ => .needsEvidence .referenceContext
    | .established, .unverified, _ => .needsEvidence .subsequentMatter
    | .established, .established, .unverified => .needsEvidence .subjectMatter
    | .established, .established, .relatedPortion part => .established (.readAs part)
    | .established, .established, .noRelatedPortion =>
      .established (.formerRemainsForReference change.former referringProvision)

inductive SubstitutionSubject where
  | officersAndPersonsActing
  | bondOrSecurity (consistent : Finding)
  | officesBooksPapersAndThingsInUse (consistent : Finding)
  | proceedingsAlreadyTaken (consistent : Finding)
  | recoveryEnforcementOrOtherProceeding (procedureAdaptable : Finding)
  | penaltyImposedOrAdjudgedAfterRepeal (reducedOrMitigated : Finding)
deriving DecidableEq, Repr

inductive SubstitutionEffect where
  | continueAsIfAppointedUnderSuccessor
  | bondOrSecurityRemainsInForce
  | continueToUseAsBefore
  | continueProceedingsUnderSuccessor
  | followSuccessorProcedureSoFarAsAdaptable
  | imposeReducedOrMitigatedSanction
deriving DecidableEq, Repr

/-- Section 29(2). The caller establishes the named subject's relationship to the former
    provision. A finding of consistency is limited to the particular aspect continued,
    and mitigation is limited to a sanction imposed or adjudged after repeal or revocation. -/
def subjectAfterSubstitution (change : Substitution) (asOf : CivilInstant)
    (subjectUnderFormer : Finding) (subject : SubstitutionSubject) : Assessment SubstitutionEffect :=
  afterSubstitution change asOf <|
    whenKnown subjectUnderFormer .predecessorAuthority <|
      match subject with
      | .officersAndPersonsActing => .established .continueAsIfAppointedUnderSuccessor
      | .bondOrSecurity consistent =>
        whenKnown consistent .consistencyWithSubstitution (.established .bondOrSecurityRemainsInForce)
      | .officesBooksPapersAndThingsInUse consistent =>
        whenKnown consistent .consistencyWithSubstitution (.established .continueToUseAsBefore)
      | .proceedingsAlreadyTaken consistent =>
        whenKnown consistent .consistencyWithSubstitution (.established .continueProceedingsUnderSuccessor)
      | .recoveryEnforcementOrOtherProceeding adaptable =>
        whenKnown adaptable .consistencyWithSubstitution
          (.established .followSuccessorProcedureSoFarAsAdaptable)
      | .penaltyImposedOrAdjudgedAfterRepeal mitigated =>
        whenKnown mitigated .penaltyMitigation (.established .imposeReducedOrMitigatedSanction)
where
  whenKnown (finding : Finding) (evidence : EvidenceNeeded) (result : Assessment SubstitutionEffect) :=
    match finding with
    | .established => result
    | .ruledOut => .outsideRule
    | .unverified => .needsEvidence evidence

/-- Section 29(3)(a). A statutory instrument, statutory document, decision or other listed
    act has like effect under its corresponding successor authority insofar as it was
    in force at commencement of the substitution and is consistent with the new law. -/
def authorityAfterSubstitution (change : Substitution) (asOf : CivilInstant)
    (madeUnderFormer inForceAtSuccessorCommencement consistentWithSuccessor : Finding)
    (correspondingAuthority : Option Enactment) : Assessment Enactment :=
  afterSubstitution change asOf <|
    match madeUnderFormer, inForceAtSuccessorCommencement, consistentWithSuccessor, correspondingAuthority with
    | .ruledOut, _, _, _ | _, .ruledOut, _, _ | _, _, .ruledOut, _ => .outsideRule
    | .unverified, _, _, _ => .needsEvidence .predecessorAuthority
    | .established, .unverified, _, _ => .needsEvidence .previouslyInForce
    | .established, .established, .unverified, _ => .needsEvidence .consistencyWithSubstitution
    | .established, .established, .established, none => .needsEvidence .successorAuthority
    | .established, .established, .established, some provision => .established provision

end UKLaw.Interpretation.NorthernIreland
