import UKLaw.Interpretation.NorthernIrelandPeriods

/-! Financial Assistance Act (Northern Ireland) 2009. Review the statutory
conditions for making scheme regulations separately from actual enactment,
post-making scrutiny, eligibility and payment. -/
namespace UKLaw.Legislation.NorthernIrelandFinancialAssistance2009

open Std.Time
open UKLaw.Interpretation.NorthernIrelandPeriods

def assent : PlainDate := ⟨2009, 2, 4, by decide⟩
def operation := assent.addDays 1
def limitedPlanning : PlainDate := ⟨2015, 2, 13, by decide⟩
def generalPlanning : PlainDate := ⟨2015, 4, 1, by decide⟩
def renamed : PlainDate := ⟨2016, 5, 8, by decide⟩
def reviewed : PlainDate := ⟨2026, 12, 11, by decide⟩

def inScope (d : PlainDate) : Bool :=
  (compare d operation).isGE && (compare d reviewed).isLE

inductive OfficeName where
  | firstAndDeputy | executiveOffice
deriving DecidableEq, Repr

def nameOn (d : PlainDate) : Option OfficeName :=
  if !inScope d then none
  else if (compare d renamed).isLT then some .firstAndDeputy else some .executiveOffice

/-- S.5 public-body definition, statutory undertaker limb. The special
planning stage concerns making subordinate legislation. Reserve that
interval unless applicability to the particular use is established. -/
structure Undertaker where
  under1991Order : Finding
  under2011Act : Finding
  limitedPurposeApplies : Finding
deriving DecidableEq, Repr

def undertaker (d : PlainDate) (u : Undertaker) : Finding :=
  if !inScope d then .unverified
  else if (compare d limitedPlanning).isLT then u.under1991Order
  else if (compare d generalPlanning).isGE then u.under2011Act
  else match u.limitedPurposeApplies with
    | .established => u.under2011Act
    | .ruledOut => u.under1991Order
    | .unverified => if u.under1991Order = u.under2011Act then u.under1991Order else .unverified

structure Body where
  niDepartment : Finding
  establishedByOrUnderStatute : Finding
  statutoryUndertaker : Undertaker
  whollyOrMainlyPublic : Finding
  prescribedByOffice : Finding
deriving DecidableEq, Repr

def publicBody (d : PlainDate) (b : Body) : Finding :=
  b.niDepartment.or <| b.establishedByOrUnderStatute.or <|
    (undertaker d b.statutoryUndertaker).or (b.whollyOrMainlyPublic.and b.prescribedByOffice)

structure FunctionAssignment where
  body : Body
  differentFromMaker : Finding
  consultedBeforeMaking : Finding
deriving DecidableEq, Repr

/-- Only bodies on which functions are imposed are supplied. Require a
complete list separately. A doubtful trigger with consultation already
established cannot fail this consultation requirement. -/
def consulted (d : PlainDate) (a : FunctionAssignment) : Finding :=
  match a.differentFromMaker.and (publicBody d a.body) with
  | .ruledOut => .established
  | .established => a.consultedBeforeMaking
  | .unverified => if a.consultedBeforeMaking = .established then .established else .unverified

def consultations (d : PlainDate) : List FunctionAssignment → Finding
  | [] => .established
  | a :: rest => (consulted d a).and (consultations d rest)

theorem one_omission_blocks (d : PlainDate) (a : FunctionAssignment) (rest : List FunctionAssignment)
    (h : consulted d a = .ruledOut) : consultations d (a :: rest) = .ruledOut := by
  simp [consultations, h, Finding.and]

inductive Route where
  | exceptional | objectiveNeed
deriving DecidableEq, Repr

def months : Route → Nat
  | .exceptional => 3
  | .objectiveNeed => 6

/-- The ministerial determinations themselves are evidence. The function
does not determine social need, policy desirability or actual circumstances. -/
structure Determination where
  joint : Finding
  written : Finding
  schemeAppropriate : Finding
  exceptionalCircumstances : Finding
  desirableToPreventControlOrMitigate : Finding
  objectiveNeedForPovertyExclusionOrDeprivation : Finding
  noArrangements : Finding
  ineffectiveInadequateOrOtherwiseUnsatisfactory : Finding
  likelyToBeUnsatisfactory : Finding
deriving DecidableEq, Repr

def determined (r : Route) (x : Determination) : Finding :=
  let special := match r with
    | .exceptional => x.exceptionalCircumstances.and x.desirableToPreventControlOrMitigate
    | .objectiveNeed => x.objectiveNeedForPovertyExclusionOrDeprivation.and
        (x.noArrangements.or (x.ineffectiveInadequateOrOtherwiseUnsatisfactory.or x.likelyToBeUnsatisfactory))
  x.joint.and (x.written.and (x.schemeAppropriate.and special))

/-- The designation relates to this kind of assistance. An unresolved
or defective purported designation does not establish absence of one. -/
inductive Designation where
  | absent
  | designated (joint written makerIsDesignatedNIDepartment : Finding)
  | unresolved
deriving DecidableEq, Repr

structure Authority where
  designation : Designation
  makerIsOffice : Finding
  approvalByOffice : Finding
deriving DecidableEq, Repr

def authorised (a : Authority) : Finding :=
  match a.designation with
  | .absent => a.makerIsOffice
  | .designated joint written correct =>
    joint.and (written.and (correct.and a.approvalByOffice))
  | .unresolved => .unverified

theorem designation_requires_approval (j w m office : Finding) :
    authorised ⟨.designated j w m, office, .ruledOut⟩ = .ruledOut := by
  cases j <;> cases w <;> cases m <;> rfl

/-- S.1(5) triggers a post-making negative procedure. S.2(5) requires
a draft laid before the Assembly and approved by resolution before making. -/
def priorScrutiny (r : Route) (laid approved : Finding) : Finding :=
  match r with
  | .exceptional => .established
  | .objectiveNeed => laid.and approved

/-- Sections 1(2), 2(2), read with the NI 1954 Act s.39. The ordinary
last day is always available, even if a holiday extension is uncertain. -/
def window (d : PlainDate) (r : Route) (defaults : Finding) : Option Period :=
  calendarMonths d (months r) (included .reckonedFrom defaults false)

def inTime (determination making : PlainDate) (r : Route) (defaults : Finding)
    (holiday : PlainDate → Finding) (bound : Nat) : Finding :=
  if !inScope determination || !inScope making then .unverified
  else match window determination r defaults with
    | none => .unverified
    | some w =>
      if (compare making w.first).isLT then .ruledOut
      else if (compare making w.last).isLE then .established
      else match applyExtension .deadlineForAct defaults w.last holiday bound with
        | none => .unverified
        | some finalDay => if (compare making finalDay).isLE then .established else .ruledOut

structure Proposal where
  route : Route
  findings : Determination
  authority : Authority
  forStatutoryPurpose : Finding
  byRegulations : Finding
  draftLaid : Finding
  draftApproved : Finding
  assignmentsComplete : Finding
  assignments : List FunctionAssignment
  anotherPowerExists : Finding
deriving DecidableEq, Repr

def completeEvidence (f : Finding) : Finding :=
  if f = .established then .established else .unverified

def substantive (p : Proposal) (making : PlainDate) : Finding :=
  (determined p.route p.findings).and <| (authorised p.authority).and <|
    p.forStatutoryPurpose.and <| p.byRegulations.and <|
      (priorScrutiny p.route p.draftLaid p.draftApproved).and <|
        (completeEvidence p.assignmentsComplete).and (consultations making p.assignments)

/-- A positive answer concerns the selected pre-making conditions only.
An incomplete account of the assignments limits the evidence, so it
cannot by itself amount to failure of consultation. -/
def mayMake (p : Proposal) (determination making : PlainDate) (defaults : Finding)
    (holiday : PlainDate → Finding) (bound : Nat) : Finding :=
  if !inScope determination || !inScope making then .unverified
  else (substantive p making).and
    (inTime determination making p.route defaults holiday bound)

theorem other_powers_immaterial (p : Proposal) (d m : PlainDate) (defaults other : Finding)
    (holiday : PlainDate → Finding) (n : Nat) :
    mayMake { p with anotherPowerExists := other } d m defaults holiday n =
    mayMake p d m defaults holiday n := by rfl

private theorem both {a b : Finding} (h : a.and b = .established) :
    a = .established ∧ b = .established := by
  cases a <;> cases b <;> simp_all [Finding.and]

theorem objective_requires_prior_vote (p : Proposal) (d m : PlainDate) (defaults : Finding)
    (holiday : PlainDate → Finding) (n : Nat) (r : p.route = .objectiveNeed)
    (h : mayMake p d m defaults holiday n = .established) :
    p.draftLaid = .established ∧ p.draftApproved = .established := by
  unfold mayMake at h
  split at h
  · contradiction
  · have pre := (both h).1
    unfold substantive at pre
    have vote := (both (both (both (both (both pre).2).2).2).2).1
    simp only [r, priorScrutiny] at vote
    exact both vote

/-- 1954 Act s.41(6). The timing of an Assembly resolution (including
the longer of 30 days and 10 sitting days) and its passage are findings.
This is a view of the annulment consequence only, never of general validity. -/
inductive NegativeOutcome where
  | otherRoute | unverified | noAnnulmentShown | priorActsProtected | voidFromResolution
deriving DecidableEq, Repr

def annulment (r : Route) (timelyResolution : Finding) (resolution act : PlainDate) : NegativeOutcome :=
  if r = .objectiveNeed then .otherRoute else
  match timelyResolution with
  | .unverified => .unverified
  | .ruledOut => .noAnnulmentShown
  | .established =>
    match compare act resolution with
    | .lt => .priorActsProtected
    | .eq => .unverified
    | .gt => .voidFromResolution

/-- S.3(2). Only a scheme explicitly specifying a positive number of
calendar months from making is considered. Expiry is automatic. -/
def expiry (made : PlainDate) (specifiedMonths : Option Nat) (defaults : Finding) : Option PlainDate :=
  match specifiedMonths with
  | none => none
  | some count =>
    (calendarMonths made count (included .reckonedFrom defaults false)).map Period.following

/-- S.3(2) permits express provision for outstanding matters. Section
28(2),(4) independently preserves an accrued right, subject to the 1954
Act defaults. No general extension of the scheme is inferred. -/
structure Saving where
  outstandingMatterOrProceeding : Finding
  coveredByExpressSaving : Finding
  accruedRight : Finding
  defaultsApply : Finding
deriving DecidableEq, Repr

def savedBasis (s : Saving) : Finding :=
  let explicit := s.outstandingMatterOrProceeding.and s.coveredByExpressSaving
  let automatic := if s.defaultsApply = .established then s.accruedRight else .unverified
  explicit.or automatic

theorem accrued_independent_of_express (pending clause : Finding) :
    savedBasis ⟨pending, clause, .established, .established⟩ = .established := by
  cases pending <;> cases clause <;> rfl

/-! Emergency Fuel Payment Regulations (Northern Ireland) 2025, Sch.1.
The conflict check separates making an application from its receipt.
It does not decide which reading a court would adopt. -/

def april : PlainDate := ⟨2025, 4, 11, by decide⟩
def june : PlainDate := ⟨2025, 6, 30, by decide⟩

structure DelayedClaim where
  firstApplication : PlainDate
  received : PlainDate
  otherwiseEligible : Finding
  unpaidByApril : Finding
  formAndDetails : Finding
  satisfiedAndUnpaid : Finding
deriving DecidableEq, Repr

inductive Reading where
  | enforceAprilApplication | paragraphSixAlone
deriving DecidableEq, Repr

/-- Conditional comparison on claims made after non-receipt by 11 April
was established. The second branch deliberately isolates paragraph 6.
It is a diagnostic counterfactual, not a purported disapplication. -/
def delayed (c : DelayedClaim) (reading : Reading) : Finding :=
  if (compare c.firstApplication april).isLE || (compare c.received c.firstApplication).isLT
      || (compare c.received reviewed).isGT then .unverified
  else if reading = .enforceAprilApplication || (compare c.received june).isGT then .ruledOut
  else c.otherwiseEligible.and (c.unpaidByApril.and (c.formAndDetails.and c.satisfiedAndUnpaid))

theorem later_first_application_fails_literal (c : DelayedClaim)
    (afterApril : (compare c.firstApplication april).isLE = false)
    (chronology : (compare c.received c.firstApplication).isLT = false)
    (captured : (compare c.received reviewed).isGT = false) :
    delayed c .enforceAprilApplication = .ruledOut := by
  simp [delayed, afterApril, chronology, captured]

def juneClaim : DelayedClaim := ⟨june, june, .established, .established, .established, .established⟩

theorem competing_readings :
    delayed juneClaim .enforceAprilApplication = .ruledOut ∧
    delayed juneClaim .paragraphSixAlone = .established := by decide

/-- Literal replacement in S.R. 2025/45 reg.2(4) retains the definite
article preceding the two words selected for replacement. -/
def replacePlace (original oldPlace newPlace : List String) (start : Nat) : Option (List String) :=
  let rest := original.drop start
  if rest.take oldPlace.length = oldPlace then
    some (original.take start ++ newPlace ++ rest.drop oldPlace.length)
  else none

end UKLaw.Legislation.NorthernIrelandFinancialAssistance2009
