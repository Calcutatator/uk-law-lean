import UKLaw.Legislation.ProtectedDisclosures

/-! GB prescribed persons. ERA s 43FA and SI 2017/507 as amended by
SI 2022/1324. This reports what the *recipient reasonably believes*,
which cannot be inferred just from the worker's own reasonable belief.
The UK-wide module on individual protection separately models art 67F. -/
namespace UKLaw.Legislation.DisclosureReports
open Std.Time

inductive Recipient where
  | commonMP | scottishMP | crownMinister | welshMinister | scottishMinister
  | smallerAuthorityAuditor | largerAuthorityAuditor | other | unresolved
deriving DecidableEq, Repr

/-- Regulation 2, using the categories in force from 15 December 2022. -/
def mustReport (prescribed : Finding) (kind : Recipient) : Finding :=
  match kind with
  | .largerAuthorityAuditor | .other => prescribed
  | .unresolved => prescribed.and .unverified
  | _ => .ruledOut

/-- Regulations 3–4. The year supplied is the year the period opens.
Use only periods wholly within this version of the regulation. -/
def opens (year : Nat) := PlainDate.ofYearMonthDayClip (Int.ofNat year) 4 1

def during (year : Nat) (d : PlainDate) : Bool :=
  compare d (opens year) != .lt && compare d (opens (year + 1)) == .lt

def lastPublicationDay (year : Nat) : PlainDate :=
  ((opens (year + 1)).addMonthsClip 6).addDays (-1)

structure Entry where
  received : PlainDate
  reasonToBelieveNotWorker : Finding
  reasonToBelieveOnBehalfOfEmployer : Finding
  reasonablyBelievesQualifying : Finding
  reasonablyBelievesWithinRemit : Finding
  /-- Occurrence and date of a decision to take further action must be
  established independently of the date of the actual action. -/
  decidedDuringPeriodToAct : Finding

def counted (year : Nat) (e : Entry) : Finding :=
  if during year e.received then
    ((e.reasonToBelieveNotWorker.or e.reasonToBelieveOnBehalfOfEmployer).not.and
      e.reasonablyBelievesQualifying).and e.reasonablyBelievesWithinRemit
  else .ruledOut

def further (year : Nat) (e : Entry) :=
  (counted year e).and e.decidedDuringPeriodToAct

/-- Unknowns are included only in the upper bound. Bounds on individual
counts need not all be simultaneously attainable. -/
def lower (p : Entry → Finding) (xs : List Entry) :=
  (xs.filter fun x => p x == .established).length

def upper (p : Entry → Finding) (xs : List Entry) :=
  (xs.filter fun x => p x != .ruledOut).length

theorem lowerLeUpper (p : Entry → Finding) (xs : List Entry) :
    lower p xs ≤ upper p xs := by
  induction xs with
  | nil => exact Nat.le_refl _
  | cons x xs ih =>
    unfold lower upper at *
    cases h : p x <;> simp [h] <;> omega

theorem actionSubset (year : Nat) (xs : List Entry) :
    lower (further year) xs ≤ lower (counted year) xs ∧
    upper (further year) xs ≤ upper (counted year) xs := by
  induction xs with
  | nil => exact ⟨Nat.le_refl _, Nat.le_refl _⟩
  | cons x xs ih =>
    unfold lower upper at *
    have step : further year x = (counted year x).and x.decidedDuringPeriodToAct := rfl
    cases h : counted year x <;> cases d : x.decidedDuringPeriodToAct <;>
      simp only [List.filter_cons, step, h, d] <;> simp [Finding.and] <;> omega

structure Report where
  inWriting : Finding
  publishedOn : PlainDate
  website : Finding
  otherMannerConsideredAppropriateForPublicAttention : Finding
  identifiesWorkerOrSubject : Finding
  summariesOfActionAndImpact : Finding
  explainsFunctionsAndObjectives : Finding
  reportedCount : Nat
  reportedActionCount : Nat

def countEvidence (p : Entry → Finding) (xs : List Entry) (n : Nat) : Finding :=
  if n < lower p xs || n > upper p xs then .ruledOut
  else if lower p xs == upper p xs then .established
  else .unverified

/-- Assess a report for the completed period on a complete receipt
inventory. A report published while the period is still running requires
review. Check application to the recipient separately with mustReport. -/
def reportAssessment (year : Nat) (xs : List Entry) (r : Report) : Finding :=
  if year < 2023 || compare r.publishedOn (opens (year + 1)) == .lt then .unverified
  else if compare r.publishedOn (lastPublicationDay year) == .gt ||
          r.reportedActionCount > r.reportedCount then .ruledOut
  else
    let content := (r.summariesOfActionAndImpact.and r.explainsFunctionsAndObjectives).and
      r.identifiesWorkerOrSubject.not
    let publication := r.inWriting.and (r.website.or r.otherMannerConsideredAppropriateForPublicAttention)
    let totals := (countEvidence (counted year) xs r.reportedCount).and
      (countEvidence (further year) xs r.reportedActionCount)
    (content.and publication).and totals

end UKLaw.Legislation.DisclosureReports
