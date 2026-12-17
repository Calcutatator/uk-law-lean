import UKLaw.Interpretation.Repeal

namespace UKLaw.Interpretation.Scotland

inductive EndingKind where
  | repealOfScottishAct
  | revocationOfScottishInstrument
  | expiryOfTemporaryScottishAct
  | expiryOfTemporaryScottishInstrument
  | treatedAsRepealOrRevocationBySpecificLegislation
deriving DecidableEq, Repr

inductive ExistingRight where
  | right
  | interest
  | title
  | immunity
  | privilege
  | obligation
  | liability
deriving DecidableEq, Repr

inductive PenalEvent where
  | offence
  | breach
deriving DecidableEq, Repr

inductive PenaltyProcess where
  | investigating
  | bringingOrCompletingProceedings
  | imposingPenaltyForfeitureOrPunishment
deriving DecidableEq, Repr

/-- Every constructor carries an already reviewed legal classification. An existing right,
    status or capacity must still exist at the relevant ending. A penal breach must be a
    breach under the former law for which there was liability to a penalty. -/
inductive SavingSubject where
  | earlierThingDoneOrSuffered (whenOccurred : Option CivilInstant)
  | existingRight (kind : ExistingRight) (whenAccrued : Option CivilInstant)
  | existingStatusOrCapacity (whenAcquired : Option CivilInstant)
  | amendmentMadeByEnactment (whenEffective : Option CivilInstant)
  | previousOperation (atTime : Option CivilInstant)
  | lawOrThingNoLongerInForceOrExisting
  | proceedingForExistingRight (kind : ProcessKind) (rightKind : ExistingRight)
      (whenAccrued : Option CivilInstant)
  | liabilityToPenalty (event : PenalEvent) (whenOccurred : Option CivilInstant)
  | penaltyProcess (event : PenalEvent) (purpose : PenaltyProcess) (whenOccurred : Option CivilInstant)
deriving DecidableEq, Repr

inductive SavingEffect where
  | earlierValidityAndConsequencesUnaffected
  | existingRightStatusOrCapacityUnaffected
  | amendmentUnaffected
  | previousOperationUnaffected
  | noRevival
  | mayInstituteContinueOrEnforce
  | penaltyLiabilityUnaffected
  | continuesForPenaltyProcess (purpose : PenaltyProcess)
deriving DecidableEq, Repr

private def assessSubject (ends : CivilInstant) : SavingSubject → Assessment SavingEffect
  | .earlierThingDoneOrSuffered time => prior time .earlierValidityAndConsequencesUnaffected
  | .existingRight _ time | .existingStatusOrCapacity time =>
    prior time .existingRightStatusOrCapacityUnaffected
  | .amendmentMadeByEnactment time => prior time .amendmentUnaffected
  | .previousOperation time => prior time .previousOperationUnaffected
  | .lawOrThingNoLongerInForceOrExisting => .established .noRevival
  | .proceedingForExistingRight _ _ time => prior time .mayInstituteContinueOrEnforce
  | .liabilityToPenalty _ time => prior time .penaltyLiabilityUnaffected
  | .penaltyProcess _ purpose time => prior time (.continuesForPenaltyProcess purpose)
where
  prior (time : Option CivilInstant) (effect : SavingEffect) :=
    match time with
    | none => .needsEvidence .accruedMatter
    | some occurred =>
      if compare occurred ends == .lt then .established effect else .outsideRule

/-- Interpretation and Legislative Reform (Scotland) Act 2010 ss. 1–2 and 15–18.
    Scope evidence establishes that Part 1 applies to the change, including the statutory
    classes of the ending and former law and any specific extension to a suspension. -/
def savings (applicable expressContrary contextOtherwise : Finding) (kind : EndingKind)
    (ends asOf : CivilInstant) (subject : SavingSubject) : Assessment SavingEffect :=
  if compare asOf ends == .lt then .outsideRule
  else underDefaultRule applicable (expressContrary.or contextOtherwise) <|
    match kind with
    | .repealOfScottishAct | .revocationOfScottishInstrument | .expiryOfTemporaryScottishAct |
      .expiryOfTemporaryScottishInstrument | .treatedAsRepealOrRevocationBySpecificLegislation =>
      assessSubject ends subject

inductive LegislativeUse where
  | reference
  | applicationOrIncorporation
deriving DecidableEq, Repr

inductive ReenactmentEffect where
  | referenceReadAs (successor : Enactment)
  | applicationOrIncorporationUnaffected
deriving DecidableEq, Repr

/-- Section 19(1)–(3). The other instrument is a qualifying Act of the Scottish Parliament
    or Scottish instrument. Section 19 distinguishes applying or incorporating the former
    legislation from using a reference which is read as naming the successor. -/
def useAfterReenactment (change : Reenactment) (asOf : CivilInstant)
    (usesFormer : Enactment) (otherScottishLegislation : Finding)
    (kind : LegislativeUse) : Assessment ReenactmentEffect :=
  if usesFormer != change.former then .outsideRule
  else match otherScottishLegislation with
    | .ruledOut => .outsideRule
    | .unverified => .needsEvidence .referenceContext
    | .established => (change.successorAt asOf).map fun successor =>
      match kind with
      | .reference => .referenceReadAs successor
      | .applicationOrIncorporation => .applicationOrIncorporationUnaffected

/-- Sections 19(4)–(5). Scope evidence includes that the thing continued is a qualifying
    Scottish instrument or something done under the old law or deemed done under it. -/
def authorityAfterReenactment (change : Reenactment) (asOf : CivilInstant)
    (underFormer couldBeUnderSuccessor : Finding) : Assessment Enactment :=
  continuedAuthority change asOf underFormer couldBeUnderSuccessor

end UKLaw.Interpretation.Scotland
