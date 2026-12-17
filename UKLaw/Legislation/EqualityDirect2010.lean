import UKLaw.Core

/-! Equality Act 2010. One ground, one reason for treatment, one comparison and
one domestic job refusal on the reviewed day. Findings are supplied by a fact
finder. Neither jurisdiction nor disputed facts follow from a postcode or label. -/
namespace UKLaw.Legislation.EqualityDirect2010

open Std.Time

def appointed : PlainDate := ⟨2010, 10, 1, by decide⟩
def positiveActionFull : PlainDate := ⟨2011, 4, 6, by decide⟩
def marriageChange : PlainDate := ⟨2014, 3, 13, by decide⟩
def civilPartnerChange : PlainDate := ⟨2019, 12, 2, by decide⟩
def maternityChange : PlainDate := ⟨2024, 1, 1, by decide⟩
def reviewed : PlainDate := ⟨2026, 12, 11, by decide⟩

inductive Place where
  | england | wales | scotland | northernIreland | other
deriving DecidableEq, Repr

def domesticGB : Place → Bool
  | .england | .wales | .scotland => true
  | _ => false

inductive Ground where
  | age | disability | genderReassignment | marriage | pregnancyMaternity
  | race | religionBelief | sex | sexualOrientation
deriving DecidableEq, Repr

/-- S.13(2) as read with Seldon [2012] UKSC 16 [51,55,59–62].
All findings concern the employer's actual justification taken as a whole.
Reasonable necessity includes weighing impact and less discriminatory alternatives.
A ruled-out element means A has failed on it after assessment of the evidence. -/
structure AgeCase where
  publicInterestObjective : Finding
  consistentWithSocialPolicy : Finding
  actuallyPursued : Finding
  legitimateInContext : Finding
  appropriateMeans : Finding
  reasonablyNecessary : Finding
deriving DecidableEq, Repr

def AgeCase.shown (a : AgeCase) : Finding :=
  a.publicInterestObjective.and <| a.consistentWithSocialPolicy.and <|
    a.actuallyPursued.and <| a.legitimateInContext.and <|
      a.appropriateMeans.and a.reasonablyNecessary

/-- An actual or hypothetical comparator. The second field covers all material
differences apart from those tested separately. For non-disability grounds
it includes any relevant ability differences. The last field covers only
the two contrasts in s.23(3)–(4) if otherwise material. -/
structure Comparison where
  hypothetical : Bool
  otherMaterialDifference : Finding
  materialAbilityDifference : Finding
  materialUnionDifference : Finding
  lessFavourable : Finding
deriving DecidableEq, Repr

def Comparison.material (c : Comparison) (g : Ground) : Finding :=
  c.otherMaterialDifference.or <|
    (if g = .disability then c.materialAbilityDifference else .ruledOut).or
      (if g = .sexualOrientation then .ruledOut else c.materialUnionDifference)

/-- A single aspect of the sex comparison. Special treatment is disregarded
under s.13(6)(b). Any independent difference is assessed separately. -/
inductive SexReason where
  | independent
  | womanBreastfeeding
  | manRelyingOnlyOnSpecialTreatment
  | womanPregnancyOrQualifyingIllness (inOrAfterProtectedPeriod : Finding)
  | womanMaternityLeaveUnder18
  | unknown
deriving DecidableEq, Repr

/-- S.18(7). Illness must have been suffered during the protected period as
a result of pregnancy. Leave means a reason in s.18(3) or (4), including
equivalent leave. Timing and entitlement are supplied, not inferred. -/
def SexReason.displaced : SexReason → Finding
  | .womanPregnancyOrQualifyingIllness timing => timing
  | .womanMaternityLeaveUnder18 => .established
  | .unknown => .unverified
  | _ => .ruledOut

structure Claim where
  ground : Ground
  actorShares : Finding
  becauseOfGround : Finding
  comparison : Comparison
  age : AgeCase
  nonDisabledAndOnlyDisabledPreference : Finding := .unverified
  becauseOfOwnMarriageOrCivilPartnership : Finding := .unverified
  segregated : Finding := .unverified
  sexReason : SexReason := .unknown
deriving DecidableEq, Repr

/-- S.13(4) requires B's own status. S.13(6)(a) brings less favourable
treatment because a woman is breastfeeding within the sex route.
The assessment still tests for less favourable treatment. -/
def reason (q : Claim) : Finding :=
  match q.ground with
  | .marriage => q.becauseOfOwnMarriageOrCivilPartnership
  | .sex => if q.sexReason = .womanBreastfeeding then .established else q.becauseOfGround
  | _ => q.becauseOfGround

inductive Definition where
  | direct | noDirectOnThisBasis | justifiedAge | needComparison | needEvidence
  | separatePregnancyRoute
deriving DecidableEq, Repr

def ordinaryComparison (g : Ground) (c : Comparison) : Definition :=
  match c.material g with
  | .established => .needComparison
  | .unverified => .needEvidence
  | .ruledOut => match c.lessFavourable with
    | .established => .direct
    | .ruledOut => .noDirectOnThisBasis
    | .unverified => .needEvidence

/-- S.13(5) supplies the less favourable treatment for segregation because
of race. A failed comparison does not settle a possible segregation claim. -/
def treatment (q : Claim) : Definition :=
  let compared := ordinaryComparison q.ground q.comparison
  if q.ground = .race then
    match q.segregated with
    | .established => .direct
    | .unverified => if compared = .direct then .direct else .needEvidence
    | .ruledOut => compared
  else compared

def excluded (q : Claim) : Finding :=
  match q.ground with
  | .disability => q.nonDisabledAndOnlyDisabledPreference
  | .sex => if q.sexReason = .manRelyingOnlyOnSpecialTreatment then .established else .ruledOut
  | _ => .ruledOut

def justification (g : Ground) (a : AgeCase) : Finding :=
  if g = .age then a.shown else .ruledOut

/-- S.13 for Part 5, distinct from whether s.39 is contravened.
S.17 is outside this work setting. S.25(5) and s.18(7) reserve a separate route. -/
def direct (q : Claim) : Definition :=
  if q.ground = .pregnancyMaternity then .separatePregnancyRoute
  else if q.ground = .sex && q.sexReason.displaced = .established then .separatePregnancyRoute
  else if q.ground = .sex && q.sexReason.displaced = .unverified then .needEvidence
  else if reason q = .ruledOut || excluded q = .established then .noDirectOnThisBasis
  else if reason q = .unverified || excluded q = .unverified then .needEvidence
  else match treatment q with
    | .direct => match justification q.ground q.age with
      | .established => .justifiedAge
      | .ruledOut => .direct
      | .unverified => .needEvidence
    | other => other

/-- Sch.9 para.1. The requirement concerns the characteristic at issue.
For marriage and gender reassignment only the negative requirement in
para.1(3) qualifies. The employer must show each required element. -/
structure Requirement where
  negativeForm : Bool
  occupationalInContext : Finding
  proportionateLegitimateAim : Finding
  actuallyUnmet : Finding
  reasonableGroundsForDoubt : Finding
deriving DecidableEq, Repr

def Requirement.shown (r : Requirement) (g : Ground) : Finding :=
  if r.negativeForm != (g = .marriage || g = .genderReassignment) then .ruledOut
  else r.occupationalInContext.and <| r.proportionateLegitimateAim.and <|
    if g = .sex then r.actuallyUnmet else r.actuallyUnmet.or r.reasonableGroundsForDoubt

/-- S.159. Preference for someone with this characteristic over B who lacks
it. Each of the first two findings includes both reasonable belief and its linked
statutory aim. No effect on prohibitions in other enactments, s.159(6). -/
structure Preference where
  disadvantageAndAim : Finding
  lowParticipationAndAim : Finding
  differentialBecauseOfStatus : Finding
  asQualified : Finding
  noPreferentialPolicy : Finding
  proportionate : Finding
deriving DecidableEq, Repr

def Preference.permitted (p : Preference) : Finding :=
  (p.disadvantageAndAim.or p.lowParticipationAndAim).and <|
    p.differentialBecauseOfStatus.and <| p.asQualified.and <|
      p.noPreferentialPolicy.and p.proportionate

inductive ExceptionCase (α : Type) where
  | absent | unknown | raised (facts : α)
deriving DecidableEq, Repr

def ExceptionCase.check (f : α → Finding) : ExceptionCase α → Finding
  | .absent => .ruledOut
  | .unknown => .unverified
  | .raised facts => f facts

structure Refusal where
  day : PlainDate
  place : Place
  coveredDomesticEmployment : Finding
  refusalToOffer : Finding
  otherExceptionsExcluded : Finding
  occupational : ExceptionCase Requirement
  positiveAction : ExceptionCase Preference
deriving DecidableEq, Repr

inductive Result where
  | outside | unresolved | definitionResult (value : Definition)
  | exceptionApplies | prohibitedUnder39
deriving DecidableEq, Repr

def exceptions (r : Refusal) (g : Ground) : Finding :=
  (r.occupational.check (·.shown g)).or (r.positiveAction.check Preference.permitted)

/-- S.39(1)(c). An ordinary domestic recruitment decision only. Special
settings, other exceptions and applicable transitional rules require
external review. No ruling on alternative claims or procedural burdens. -/
def assess (r : Refusal) (q : Claim) : Result :=
  if r.day != reviewed || !domesticGB r.place then .outside
  else match r.coveredDomesticEmployment.and (r.refusalToOffer.and r.otherExceptionsExcluded) with
    | .ruledOut => .outside
    | .unverified => .unresolved
    | .established =>
      if direct q != .direct then .definitionResult (direct q)
      else match exceptions r q.ground with
        | .established => .exceptionApplies
        | .unverified => .unresolved
        | .ruledOut => .prohibitedUnder39

theorem actorStatusIrrelevant (r : Refusal) (q : Claim) (status : Finding) :
    assess r {q with actorShares := status} = assess r q := by rfl

theorem hypotheticalAllowed (g : Ground) (c : Comparison) :
    ordinaryComparison g {c with hypothetical := true} =
    ordinaryComparison g {c with hypothetical := false} := by rfl

theorem unionContrastIgnored (c : Comparison) (f : Finding) :
    ordinaryComparison .sexualOrientation {c with materialUnionDifference := f} =
    ordinaryComparison .sexualOrientation c := by rfl

theorem abilityMatters (c : Comparison) :
    ordinaryComparison .disability {c with materialAbilityDifference := .established} =
      .needComparison := by
  cases h : c.otherMaterialDifference <;> simp [ordinaryComparison, Comparison.material, Finding.or]

theorem ageShownExactly (a : AgeCase) :
    a.shown = .established ↔
      a.publicInterestObjective = .established ∧ a.consistentWithSocialPolicy = .established ∧
      a.actuallyPursued = .established ∧ a.legitimateInContext = .established ∧
      a.appropriateMeans = .established ∧ a.reasonablyNecessary = .established := by
  have both (x y : Finding) : x.and y = .established ↔ x = .established ∧ y = .established := by
    cases x <;> cases y <;> decide
  simp only [AgeCase.shown, both]

theorem onlyAge (g : Ground) (a : AgeCase) (h : justification g a = .established) :
    g = .age ∧ a.shown = .established := by
  unfold justification at h
  split at h <;> simp_all

theorem noAutomaticJustification (a : AgeCase) :
    {a with reasonablyNecessary := .ruledOut}.shown = .ruledOut := by
  have h (x : Finding) : x.and .ruledOut = .ruledOut := by cases x <;> rfl
  simp [AgeCase.shown, h]

theorem ageConclusion (q : Claim) (g : q.ground = .age)
    (cause : q.becauseOfGround = .established)
    (comparison : ordinaryComparison .age q.comparison = .direct) :
    direct q = match q.age.shown with
      | .established => .justifiedAge
      | .ruledOut => .direct
      | .unverified => .needEvidence := by
  simp [direct, g, reason, cause, excluded, treatment, comparison, justification]

theorem raceSegregation (q : Claim) :
    direct {q with ground := .race, becauseOfGround := .established, segregated := .established} =
      .direct := by rfl

theorem sexRequiresActualFailure (r : Requirement) :
    {r with actuallyUnmet := .ruledOut}.shown .sex = .ruledOut := by
  have h (x : Finding) : x.and .ruledOut = .ruledOut := by cases x <;> rfl
  simp [Requirement.shown, h]

theorem noBlanketPreference (p : Preference) :
    {p with noPreferentialPolicy := .ruledOut}.permitted = .ruledOut := by
  have h (x : Finding) : x.and .ruledOut = .ruledOut := by cases x <;> rfl
  simp [Preference.permitted, h, show ∀ x, Finding.ruledOut.and x = .ruledOut by intro x; rfl]

theorem northernIrelandOutside (r : Refusal) (q : Claim) :
    assess {r with place := .northernIreland} q = .outside := by
  simp [assess, domesticGB]

theorem prohibitionRequiresDirectAndNoException (r : Refusal) (q : Claim)
    (h : assess r q = .prohibitedUnder39) :
    direct q = .direct ∧ exceptions r q.ground = .ruledOut ∧ r.day = reviewed ∧
      domesticGB r.place = true := by
  unfold assess at h
  split at h
  · contradiction
  · rename_i hdom
    simp at hdom
    split at h <;> try contradiction
    split at h <;> try contradiction
    split at h <;> simp_all

end UKLaw.Legislation.EqualityDirect2010
