import UKLaw.Interpretation.Repeal

namespace UKLaw.Interpretation.Wales

inductive RemainingScope where
  | originalStillApplies
  | replacementCoversTheReference
  | unverified
deriving DecidableEq, Repr

inductive ReferenceReading where
  | replacedBy (successor : Enactment)
  | includesReplacement (former successor : Enactment)
deriving DecidableEq, Repr

/-- Legislation (Wales) Act 2019 ss. 3–4, 35(1)–(2) and 37. The repeal and the re-enactment
    may be in different qualifying Welsh enactments. The caller establishes the scope of
    the relevant reference and whether express provision or context requires another reading. -/
def referenceAfterReenactment (change : Reenactment) (asOf : CivilInstant)
    (printedReference : Enactment) (inEnactmentInstrumentOrDocument : Finding)
    (scope : RemainingScope) : Assessment ReferenceReading :=
  if printedReference != change.former then .outsideRule
  else match change.successorAt asOf with
    | .established successor =>
      match inEnactmentInstrumentOrDocument, scope with
      | .ruledOut, _ => .outsideRule
      | .unverified, _ | .established, .unverified => .needsEvidence .referenceContext
      | .established, .replacementCoversTheReference => .established (.replacedBy successor)
      | .established, .originalStillApplies =>
        .established (.includesReplacement change.former successor)
    | .outsideRule => .outsideRule
    | .displaced => .displaced
    | .needsEvidence fact => .needsEvidence fact

inductive EndingKind where
  | repealOrRevocation
  | substitution
  | limitationOfApplicationOrEffect
  | provisionForCessation
  | expiryOfTemporaryWelshLegislation
deriving DecidableEq, Repr

inductive FormerLawRemoved where
  | enactmentRepealedOrRevoked
  | ruleOfLawAbolished
deriving DecidableEq, Repr

/-- Sections 4(3)(c), 33 and 37. An enactment's earlier removal of an enactment or a rule of
    law does not reverse when the removing enactment is repealed. Expiry is excluded from
    the s. 37(2) deeming for s. 33. Only express contrary provision can displace this rule. -/
def revivalUponEnding (applies expressContrary : Finding) (kind : EndingKind)
    (earlierRemoval : Option FormerLawRemoved) (ends asOf : CivilInstant) :
    Assessment RevivalEffect :=
  if compare asOf ends == .lt then .outsideRule
  else if kind == .expiryOfTemporaryWelshLegislation then .outsideRule
  else
    underDefaultRule applies expressContrary <|
      match earlierRemoval with
      | some _ => .established .noRevival
      | none => .needsEvidence .repeal

inductive SavingSubject where
  | alreadyNotInForceOrExisting
  | previousOperation (atTime : Option CivilInstant)
  | doneOrSufferedUnderEnactment (atTime : Option CivilInstant)
  | accruedMatter (matter : AccruedMatter)
  | investigationProceedingOrRemedy (kind : ProcessKind) (matter : AccruedMatter)
deriving DecidableEq, Repr

/-- Sections 4, 34 and 37. The ending has the legal effect identified by its kind in the
    assessed scope. An event done or suffered under the provision is preserved as it was.
    The label does not establish that it was lawful. -/
def savings (applies expressContrary contextOtherwise : Finding) (kind : EndingKind)
    (ends asOf : CivilInstant) (subject : SavingSubject) : Assessment SavingEffect :=
  if compare asOf ends == .lt then .outsideRule
  else
    underDefaultRule applies (expressContrary.or contextOtherwise) <|
      match kind with
      | .repealOrRevocation | .substitution | .limitationOfApplicationOrEffect |
        .provisionForCessation | .expiryOfTemporaryWelshLegislation =>
        match subject with
        | .alreadyNotInForceOrExisting => .established .noRevival
        | .previousOperation atTime | .doneOrSufferedUnderEnactment atTime =>
          savingForEarlierFacts atTime ends .previousEffectUnaffected
        | .accruedMatter matter => savingForEarlierFacts matter.time ends matter.effect
        | .investigationProceedingOrRemedy _ matter =>
          savingForEarlierFacts matter.time ends .mayInstituteContinueOrEnforce

/-- Section 35(3)–(4) covers only instruments or other acts that could have been made or done
    under the replacement. This result identifies the authority under which they are deemed
    made or done. It does not settle whether that authority binds the Crown. -/
def authorityAfterReenactment (change : Reenactment) (asOf : CivilInstant)
    (underFormer couldBeUnderSuccessor : Finding) : Assessment Enactment :=
  continuedAuthority change asOf underFormer couldBeUnderSuccessor

inductive CrownConsequence where
  | section28DoesNotNewlyApply
  | priorApplicationUnaffected
deriving DecidableEq, Repr

/-- Section 35(5), inserted in 2025, prevents continuation under s. 35(3) from newly
    applying s. 28. This assesses that consequence only where the subsection in force
    governs an established continued instrument. -/
def crownConsequenceOfContinuation (section35Subsection5Applies previouslyUnderSection28 : Finding) :
    Assessment CrownConsequence :=
  underDefaultRule section35Subsection5Applies .ruledOut <|
    match previouslyUnderSection28 with
    | .established => .established .priorApplicationUnaffected
    | .ruledOut => .established .section28DoesNotNewlyApply
    | .unverified => .needsEvidence .previousCrownApplication

end UKLaw.Interpretation.Wales
