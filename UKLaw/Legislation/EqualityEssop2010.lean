import UKLaw.Legislation.EqualityDirect2010

/-!
Selected employment comparisons in Essop and Naeem [2017] UKSC 27.
Legal findings are inputs. Arithmetic never makes a finding of causation.
The appeal about a preliminary test and the appeal after trial have different objects.
-/
namespace UKLaw.Legislation.EqualityEssop2010

open Std.Time
open EqualityDirect2010 (Place domesticGB appointed reviewed)

def amendment : PlainDate := ⟨2024, 1, 1, by decide⟩

inductive Basis where
  | race | age | religion
deriving DecidableEq, Repr

inductive Employment where
  | terms | promotion
deriving DecidableEq, Repr

inductive Route where
  | section19 | section19A | reserved
deriving DecidableEq, Repr

/-- Single domestic act under the express GB text only, assuming jurisdiction,
employment and the necessary territorial connection. Reserve transitional
acts and any prior EU-law route for a person outside the affected group. -/
def route (day : PlainDate) (place : Place) (member : Finding) : Route :=
  if !domesticGB place || (compare day appointed).isLT || (compare reviewed day).isLT then .reserved
  else match member with
    | .established => .section19
    | .ruledOut => if (compare day amendment).isLT then .reserved else .section19A
    | .unverified => .reserved

/-- A potential group risk and its actual manifestation may be the same
disadvantage ([35]). The link to the practice must still be found. -/
inductive Harm where
  | failsAssessment | lowerPay | other
deriving DecidableEq, Repr

structure Impact where
  harm : Harm
  potential : Bool
  causedByPractice : Finding
deriving DecidableEq, Repr

/-- These facts can matter to proving a link, but are no further legal
requirements once the s.19 findings are given ([24–30,33,38–39]). -/
structure Context where
  whyDisparity : Finding
  sameReason : Finding
  everyoneDisadvantaged : Finding
  causePeculiarToGroup : Finding
deriving DecidableEq, Repr

structure Comparison where
  basis : Basis
  employment : Employment
  appliedToEmployee : Finding
  appliesOrWouldToNonSharers : Finding
  appliesOrWouldToSharers : Finding
  comparable : Finding
  groupDisparity : Finding
  group : Impact
  employee : Impact
  substantivelySame : Finding
  context : Context
deriving DecidableEq, Repr

def Comparison.matches (c : Comparison) : Finding :=
  if c.group.harm = .other || c.employee.harm = .other then .unverified
  else if c.group.harm = c.employee.harm then .established else .ruledOut

/-- The selected group and its comparator are supplied separately from
s.23(1) material comparability. Both actual and hypothetical effects count. -/
def Comparison.groupTest (c : Comparison) : Finding :=
  c.comparable.and (c.groupDisparity.and c.group.causedByPractice)

def Comparison.individualTest (c : Comparison) (r : Route) : Finding :=
  c.employee.causedByPractice.and (match r with
    | .section19 => c.matches
    | .section19A => c.substantivelySame
    | .reserved => .unverified)

def Comparison.elements (c : Comparison) (r : Route) : Finding :=
  match r with
  | .reserved => .unverified
  | _ =>
    let sharers := if r = .section19A then c.appliesOrWouldToSharers else .established
    c.appliedToEmployee.and <| c.appliesOrWouldToNonSharers.and <| sharers.and <|
      c.groupTest.and (c.individualTest r)

/-- Respondent's ultimate showing, after evaluation. An unanswered issue
at the preliminary stage does not mean the respondent has failed at trial. -/
structure Defence where
  legitimateAim : Finding
  proportionateMeans : Finding
deriving DecidableEq, Repr

def Defence.shown (d : Defence) := d.legitimateAim.and d.proportionateMeans

inductive Result where
  | missingElement | justified | indirect | openQuestions | reserved
deriving DecidableEq, Repr

def assess (c : Comparison) (d : Defence) (r : Route) : Result :=
  if r = .reserved then .reserved else
    match c.elements r with
    | .ruledOut => .missingElement
    | .unverified => .openQuestions
    | .established => match d.shown with
      | .established => .justified
      | .ruledOut => .indirect
      | .unverified => .openQuestions

def dated (day : PlainDate) (place : Place) (member : Finding) (c : Comparison) (d : Defence) :=
  assess c d (route day place member)

/-- S.39(2)(a),(b) only. Eligibility, the material conduct and absence
of an applicable exception must be supplied, not inferred from s.19. -/
structure EmploymentEvidence where
  employeeOfRespondent : Finding
  termsInIssue : Finding
  promotionAccessInIssue : Finding
  noExceptionApplies : Finding
deriving DecidableEq, Repr

def section39 (e : EmploymentEvidence) (c : Comparison) (d : Defence) (r : Route) : Finding :=
  let conduct := match c.employment with
    | .terms => e.termsInIssue
    | .promotion => e.promotionAccessInIssue
  let prohibited := match assess c d r with
    | .indirect => Finding.established
    | .justified | .missingElement => .ruledOut
    | .openQuestions | .reserved => .unverified
  e.employeeOfRespondent.and (conduct.and (e.noExceptionApplies.and prohibited))

theorem no_extra_reason_gate (c : Comparison) (d : Defence) (k : Context) :
    assess { c with context := k } d .section19 = assess c d .section19 := by rfl

theorem actual_and_potential (c : Comparison) (g i : Bool) :
    ({ c with group := { c.group with potential := g },
              employee := { c.employee with potential := i } } : Comparison).elements .section19 =
    c.elements .section19 := by rfl

private theorem both {a b : Finding} (h : a.and b = .established) :
    a = .established ∧ b = .established := by
  cases a <;> cases b <;> simp_all [Finding.and]

theorem indirect_requires_links (c : Comparison) (d : Defence) (r : Route)
    (h : assess c d r = .indirect) :
    c.group.causedByPractice = .established ∧ c.employee.causedByPractice = .established ∧
    d.shown = .ruledOut := by
  have he : c.elements r = .established ∧ d.shown = .ruledOut := by
    unfold assess at h
    split at h
    · contradiction
    · cases e : c.elements r <;> cases f : d.shown <;> simp_all
  obtain ⟨elems, noDefence⟩ := he
  unfold Comparison.elements at elems
  split at elems
  · contradiction
  · have tests := (both (both (both (both elems).2).2).2)
    exact ⟨(both (both tests.1).2).2, (both tests.2).1, noDefence⟩

/-- Civil employment tribunal proceedings only. S.136(2) is a mandatory
inference conditional on sufficient facts and failure of the s.136(3)
answer. No converse inference on the merits follows from its absence. -/
def mustInfer (sufficientFacts showsNoContravention : Finding) : Finding :=
  sufficientFacts.and (match showsNoContravention with
    | .established => .ruledOut
    | .ruledOut => .established
    | .unverified => .unverified)

/-- Essop [7–11,33–36]. Illustrative member of the pleaded group.
Court did not determine legal adequacy of the pool or the causal facts.
Observed pass-rate ratios in thousandths do not supply those findings. -/
inductive AssessmentGroup where
  | pooledEthnicity | from35
deriving DecidableEq, Repr

def passRatio : AssessmentGroup → Nat
  | .pooledEthnicity => 403
  | .from35 => 374

def essop (g : AssessmentGroup) : Comparison :=
  { basis := if g = .pooledEthnicity then .race else .age
    employment := .promotion
    appliedToEmployee := .established
    appliesOrWouldToNonSharers := .established
    appliesOrWouldToSharers := .established
    comparable := .unverified
    groupDisparity := if passRatio g < 1000 then .established else .unverified
    group := ⟨.failsAssessment, true, .unverified⟩
    employee := ⟨.failsAssessment, false, .unverified⟩
    substantivelySame := .unverified
    context := ⟨.unverified, .unverified, .ruledOut, .unverified⟩ }

def openDefence : Defence := ⟨.unverified, .unverified⟩

/-- The preliminary legal requirement imposed below, challenged in [10–11].
A reason may be evidence. Necessity of that proof is the disputed proposition. -/
def lowerTest (c : Comparison) : Finding :=
  (c.elements .section19).and (c.context.whyDisparity.and c.context.sameReason)

def resolvedLinks (c : Comparison) : Comparison :=
  { c with comparable := .established
           group := { c.group with causedByPractice := .established }
           employee := { c.employee with causedByPractice := .established } }

/-- A possible fact-finder's state disproves equivalence of the two rules.
It makes no factual finding about any of the claimants. -/
theorem extra_requirement_changes_test (g : AssessmentGroup) :
    (resolvedLinks (essop g)).elements .section19 = .established ∧
    lowerTest (resolvedLinks (essop g)) = .unverified := by cases g <;> decide

inductive Disposition where
  | allowAndRemit | dismiss | reviewRequired | reserved
deriving DecidableEq, Repr

def preliminary (actual : Result) (statutoryTest imposedTest : Finding) : Disposition :=
  if actual = .openQuestions && statutoryTest = .established && imposedTest != .established
  then .allowAndRemit else .reserved

def essopAppeal (g : AssessmentGroup) : Disposition :=
  let c := essop g
  let possible := resolvedLinks c
  preliminary (assess c openDefence .section19) (possible.elements .section19) (lowerTest possible)

theorem essop_remittal (g : AssessmentGroup) :
    assess (essop g) openDefence .section19 = .openQuestions ∧
    essopAppeal g = .allowAndRemit := by cases g <;> decide

/-- Naeem [12–16,40–42]. The affected set on these facts includes
salaried chaplains who started before 2002. A sessional-only worker
outside the incremental structure does not enter this comparison. -/
structure Chaplain where
  onIncrementalScale : Bool
  firstYear : Nat
deriving DecidableEq, Repr

def affected (p : Chaplain) : Bool := p.onIncrementalScale
def restrictedPool (p : Chaplain) : Bool := affected p && p.firstYear >= 2002

theorem earlier_staff (y : Nat) (h : y < 2002) :
    affected ⟨true, y⟩ = true ∧ restrictedPool ⟨true, y⟩ = false := by
  simp [affected, restrictedPool, h]

def payDay : PlainDate := ⟨2011, 4, 1, by decide⟩
def muslimMean := 31847
def christianMean := 33811

/-- The pay difference is descriptive. The two causal findings and
the suitability of the comparison come independently from [42]. -/
def naeem : Comparison :=
  { basis := .religion
    employment := .terms
    appliedToEmployee := .established
    appliesOrWouldToNonSharers := .established
    appliesOrWouldToSharers := .established
    comparable := .established
    groupDisparity := .established
    group := ⟨.lowerPay, false, .established⟩
    employee := ⟨.lowerPay, false, .established⟩
    substantivelySame := .unverified
    context := ⟨.established, .unverified, .unverified, .ruledOut⟩ }

/-- The Court of Appeal's additional requirement in [15,38] would reject
the case before ever asking about the employer's justification. -/
def peculiarCauseTest (c : Comparison) : Finding :=
  (c.elements .section19).and c.context.causePeculiarToGroup

theorem naeem_legal_correction :
    peculiarCauseTest naeem = .ruledOut ∧ naeem.elements .section19 = .established := by decide

/-- [44–47]. Separate non-consideration in fact from an appellate finding
of a failure to consider an obvious or properly raised alternative. -/
inductive Alternatives where
  | considered | notConsideredNoErrorShown | omissionHeldError | unresolved
deriving DecidableEq, Repr

def Alternatives.error : Alternatives → Finding
  | .considered | .notConsideredNoErrorShown => .ruledOut
  | .omissionHeldError => .established
  | .unresolved => .unverified

/-- Review is confined to the transition actually undertaken. A different
view of the merits does not establish an error of law. -/
structure Review where
  transitionAtIssue : Bool
  tribunal : Defence
  otherLegalError : Finding
  alternatives : Alternatives
  appellateViewOfMerits : Finding
deriving DecidableEq, Repr

def afterTrial (c : Comparison) (r : Route) (review : Review) : Disposition :=
  if !review.transitionAtIssue || r = .reserved then .reserved else
    match review.otherLegalError.or review.alternatives.error with
    | .established => .reviewRequired
    | .unverified => .reserved
    | .ruledOut => if assess c review.tribunal r = .justified then .dismiss else .reserved

def transition : Review :=
  ⟨true, ⟨.established, .established⟩, .ruledOut, .notConsideredNoErrorShown, .unverified⟩

/-- The negative findings mean no such error made out on appeal.
They do not certify every possible alternative was explored. -/
theorem naeem_justification_survived :
    naeem.groupTest = .established ∧ naeem.individualTest .section19 = .established ∧
    dated payDay .england .established naeem transition.tribunal = .justified ∧
    afterTrial naeem (route payDay .england .established) transition = .dismiss := by decide

theorem fresh_fact_finding_not_appellate (f : Finding) :
    afterTrial naeem .section19 { transition with appellateViewOfMerits := f } = .dismiss :=
  by rfl

theorem error_reopens_review (d : Defence) :
    afterTrial naeem .section19
      { transition with tribunal := d, alternatives := .omissionHeldError } = .reviewRequired := by rfl

end UKLaw.Legislation.EqualityEssop2010
