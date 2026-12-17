import UKLaw.Core

namespace UKLaw.Interpretation

/-- In the applicable scope, a default rule yields to an established exception.
    Incomplete evidence for either question is explicit. -/
def underDefaultRule (applicable contrary : Finding) (result : Assessment α) : Assessment α :=
  match applicable, contrary with
  | .ruledOut, _ => .outsideRule
  | .unverified, _ => .needsEvidence .applicableRegime
  | .established, .established => .displaced
  | .established, .unverified => .needsEvidence .contraryIntention
  | .established, .ruledOut => result

inductive Ending where
  | repeal
  | expiryOfTemporaryEnactment
deriving DecidableEq, Repr

inductive AccruedKind where
  | right
  | privilege
  | obligation
  | liability
deriving DecidableEq, Repr

inductive SanctionKind where
  | penalty
  | forfeiture
  | punishment
deriving DecidableEq, Repr

inductive ProcessKind where
  | investigation
  | legalProceeding
  | remedy
deriving DecidableEq, Repr

/-- The underlying matter must actually have the legal character named by the constructor.
    For example, an expectation of a future right does not establish an accrued right. -/
inductive AccruedMatter where
  | accrued (kind : AccruedKind) (whenAccrued : Option CivilInstant)
  | sanctionForOffence (kind : SanctionKind) (offenceOccurred : Option CivilInstant)
deriving DecidableEq, Repr

inductive SavingSubject where
  | thingNotInForceOrExistingAtTheEnding
  | previousOperation (whenOperative : Option CivilInstant)
  | dulyDoneOrSuffered (whenOccurred : Option CivilInstant)
  | accruedMatter (matter : AccruedMatter)
  | investigationProceedingOrRemedy (kind : ProcessKind) (inRespectOf : AccruedMatter)
deriving DecidableEq, Repr

inductive SavingEffect where
  | noRevival
  | previousEffectUnaffected
  | accruedMatterUnaffected
  | mayImposeSanction
  | mayInstituteContinueOrEnforce
deriving DecidableEq, Repr

def savingForEarlierFacts (whenOccurred : Option CivilInstant) (ends : CivilInstant)
    (effect : SavingEffect) : Assessment SavingEffect :=
  match whenOccurred with
  | none => .needsEvidence .accruedMatter
  | some occurred =>
    if compare occurred ends == .lt then .established effect else .outsideRule

def AccruedMatter.time : AccruedMatter → Option CivilInstant
  | .accrued _ time | .sanctionForOffence _ time => time

def AccruedMatter.effect : AccruedMatter → SavingEffect
  | .accrued _ _ => .accruedMatterUnaffected
  | .sanctionForOffence _ _ => .mayImposeSanction

def generalProtectionAt (ending : CivilInstant) : SavingSubject → Assessment SavingEffect
  | .thingNotInForceOrExistingAtTheEnding => .established .noRevival
  | .previousOperation time | .dulyDoneOrSuffered time =>
    savingForEarlierFacts time ending .previousEffectUnaffected
  | .accruedMatter matter => savingForEarlierFacts matter.time ending matter.effect
  | .investigationProceedingOrRemedy _ matter =>
    savingForEarlierFacts matter.time ending .mayInstituteContinueOrEnforce

/-- Interpretation Act 1978 s. 16(1)(a)–(e) and (2). The caller establishes the legal facts
    about the underlying matter and that this provision applies to the repeal or expiry.
    The commencement enquiry and subject-specific savings are separate. -/
def savings1978 (applies : Finding) (contraryIntention : Finding) (event : Ending)
    (ends asOf : CivilInstant) (subject : SavingSubject) : Assessment SavingEffect :=
  if compare asOf ends == .lt then .outsideRule
  else match applies, contraryIntention with
  | .ruledOut, _ => .outsideRule
  | .unverified, _ => .needsEvidence .applicableRegime
  | .established, .established => .displaced
  | .established, .unverified => .needsEvidence .contraryIntention
  | .established, .ruledOut =>
    match event with
    | .repeal | .expiryOfTemporaryEnactment => generalProtectionAt ends subject

inductive RevivalEffect where
  | noRevival
  | expressRevivalProvisionGoverns
deriving DecidableEq, Repr

/-- Interpretation Act 1978 s. 15. Express revival words need a separate model of their
    actual scope and commencement. This rule does not infer a revival date. -/
def repealOfRepealer1978 (applies : Finding) (repealsRepealingEnactment : Finding)
    (expressWordsReviving : Finding) : Assessment RevivalEffect :=
  match applies, repealsRepealingEnactment, expressWordsReviving with
  | .ruledOut, _, _ | .established, .ruledOut, _ => .outsideRule
  | .unverified, _, _ => .needsEvidence .applicableRegime
  | .established, .unverified, _ => .needsEvidence .repeal
  | .established, .established, .unverified => .needsEvidence .contraryIntention
  | .established, .established, .ruledOut => .established .noRevival
  | .established, .established, .established => .established .expressRevivalProvisionGoverns

/-- Interpretation Act 1978 s. 17(1). For a specified territorial and purpose scope,
    a repeal coupled with substitution cannot take effect before either the repealing
    provision or the replacement enters into force. -/
def effectiveRepealWithSubstitution1978 (applies : Finding) (substitutes : Finding)
    (repealStartsAt : CivilInstant) (replacementStartsAt : Option CivilInstant) :
    Assessment CivilInstant :=
  match applies, substitutes, replacementStartsAt with
  | .ruledOut, _, _ | .established, .ruledOut, _ => .outsideRule
  | .unverified, _, _ => .needsEvidence .applicableRegime
  | .established, .unverified, _ => .needsEvidence .replacement
  | .established, .established, none => .needsEvidence .commencementText
  | .established, .established, some replacement =>
    .established (if compare repealStartsAt replacement == .lt then replacement else repealStartsAt)

/-- Reviewed provision identity including the edition relevant to the asserted relationship.
    This permits replacement at the same structural address. -/
structure Enactment where
  id : String
  edition : String
deriving DecidableEq, Repr

structure Reenactment where
  former : Enactment
  successor : Enactment
  effectiveAt : CivilInstant
  applies : Finding
  repealsAndReenacts : Finding
  contraryIntention : Finding
deriving DecidableEq, Repr

def Reenactment.successorAt (change : Reenactment) (asOf : CivilInstant) : Assessment Enactment :=
  if compare asOf change.effectiveAt == .lt then .outsideRule
  else match change.applies, change.repealsAndReenacts, change.contraryIntention with
    | .ruledOut, _, _ | .established, .ruledOut, _ => .outsideRule
    | .unverified, _, _ => .needsEvidence .applicableRegime
    | .established, .unverified, _ => .needsEvidence .replacement
    | .established, .established, .unverified => .needsEvidence .contraryIntention
    | .established, .established, .established => .displaced
    | .established, .established, .ruledOut => .established change.successor

/-- Interpretation Act 1978 s. 17(2)(a) and s. 23(3). A document's eligibility is a separate
    input because the source kind and the scope of s. 23(3) matter. -/
def referenceAfterReenactment1978 (change : Reenactment) (asOf : CivilInstant)
    (printedReference : Enactment) (eligibleSource : Finding) : Assessment Enactment :=
  if printedReference != change.former then .outsideRule
  else match eligibleSource with
    | .ruledOut => .outsideRule
    | .unverified => .needsEvidence .referenceContext
    | .established => change.successorAt asOf

/-- A continuity claim is limited to the instrument or action that could have been made or
    done under the successor. Each application establishes the scope of its own statute. -/
def continuedAuthority (change : Reenactment) (asOf : CivilInstant)
    (underFormer : Finding) (couldBeUnderSuccessor : Finding) : Assessment Enactment :=
  match underFormer, couldBeUnderSuccessor with
  | .ruledOut, _ | _, .ruledOut => .outsideRule
  | .unverified, _ => .needsEvidence .predecessorAuthority
  | .established, .unverified => .needsEvidence .successorAuthority
  | .established, .established => change.successorAt asOf

/-- Interpretation Act 1978 s. 17(2)(b). -/
def authorityAfterReenactment1978 := continuedAuthority

end UKLaw.Interpretation
