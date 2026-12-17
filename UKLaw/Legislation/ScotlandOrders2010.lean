import UKLaw.Interpretation.Periods

/-! Public Services Reform (Scotland) Act 2010 ss.133–134.
Only the specified waiting period, extension chain and saving are modelled.
Appointment scopes across the other Acts use ProvisionLifecycle separately. -/

namespace UKLaw.Legislation.ScotlandOrders2010

open Std.Time

inductive Subject where
  | sectionNo (n : Nat) | scheduleNo (n : Nat)
deriving DecidableEq, Repr

def assent : PlainDate := ⟨2010, 4, 28, by decide⟩
def firstStart : PlainDate := ⟨2010, 8, 1, by decide⟩
def through : PlainDate := ⟨2026, 12, 11, by decide⟩

/-- S.134(8) restricts the making of the order for the listed provisions.
A positive answer addresses only this restriction. -/
def restricted : Subject → Bool
  | .sectionNo n => [3,130,131].contains n
  | .scheduleNo n => [2,3].contains n

def waitingPeriodPassed (subjects : List Subject) (made : PlainDate) : Bool :=
  !(subjects.any restricted) ||
    compare made (Interpretation.Periods.lastDayBeginningWith assent 12) == .gt

/-- S.134(3) names the entire list, whose last appointed day was 1 August 2010. -/
def subjectToSunset : Subject → Bool
  | .sectionNo n => 14 ≤ n && n ≤ 30
  | .scheduleNo n => 5 ≤ n && n ≤ 7

def fiveYears (start : PlainDate) : PlainDate :=
  Interpretation.Periods.lastDayBeginningWith start 60

/-- S.134(3) uses 'after the date'. The first order was already made
and effective before even the fifth anniversary. The model tests that
stronger sufficient condition without resolving the original boundary. -/
def initialCheckThrough : PlainDate := fiveYears firstStart

structure Extension where
  made : PlainDate
  draftLaidAndApproved : Finding
deriving DecidableEq, Repr

/-- Article 1 in each of the three instruments. -/
def Extension.effective (o : Extension) : PlainDate := o.made.addDays 1

/-- Each article 2 and s.134(5)(b) count from making. -/
def Extension.lastIncluded (o : Extension) : PlainDate := fiveYears o.made

structure Coverage where
  effective : PlainDate
  lastIncluded : PlainDate
deriving DecidableEq, Repr

/-- Sufficient test for uninterrupted coverage. Require the previous order
to be effective, the new one made before the end and effective by that end,
and a genuine extension. Failure leaves the chain unverified. -/
def advance (c : Coverage) (o : Extension) : Option Coverage :=
  if o.draftLaidAndApproved == .established &&
      compare o.made c.effective != .lt && compare o.made c.lastIncluded != .gt &&
      compare o.effective c.lastIncluded != .gt && compare o.lastIncluded c.lastIncluded == .gt
    then some ⟨o.effective, o.lastIncluded⟩ else none

theorem advanceUsesMakingDay (before after : Coverage) (o : Extension)
    (h : advance before o = some after) : after.lastIncluded = fiveYears o.made := by
  unfold advance at h
  split at h
  · cases h
    rfl
  · contradiction

theorem insufficientApproval (c : Coverage) (o : Extension) :
    advance c {o with draftLaidAndApproved := .unverified} = none := by
  simp [advance]

def chain (orders : List Extension) : Option Coverage :=
  orders.foldl (fun c o => c.bind (advance · o)) (some ⟨firstStart, initialCheckThrough⟩)

def year2015 : Extension := ⟨⟨2015, 6, 3, by decide⟩, .established⟩
def year2020 : Extension := ⟨⟨2020, 5, 5, by decide⟩, .established⟩
def year2025 : Extension := ⟨⟨2025, 3, 27, by decide⟩, .established⟩
def recorded := [year2015, year2020, year2025]

inductive Result where
  | outsideClause | beforeStart | sunsetAverted | unresolved | beyondReview
deriving DecidableEq, Repr

/-- Is automatic expiry under s.134(3) averted by the evidence on this date?
The conclusion says nothing about amendments, separate repeals or valid use. -/
def inspect (subject : Subject) (day : PlainDate) : Result :=
  if !subjectToSunset subject then .outsideClause
  else if compare day firstStart == .lt then .beforeStart
  else if compare day through == .gt then .beyondReview
  else
    match chain (recorded.filter (fun o => compare o.effective day != .gt)) with
    | none => .unresolved
    | some c => if compare day c.lastIncluded == .gt then .unresolved else .sunsetAverted

theorem otherSubjectsExcluded (s : Subject) (d : PlainDate)
    (h : subjectToSunset s = false) : inspect s d = .outsideClause := by
  simp [inspect, h]

/-- S.134(6) preserves an order already made under s.14 or s.17(1)
against this specific expiry. It cannot itself renew an enabling power. -/
inductive Origin where
  | section14 | section17sub1 | other
deriving DecidableEq, Repr

def savedFromThisExpiry (origin : Origin) (alreadyMade : Finding) : Finding :=
  match origin with
  | .section14 | .section17sub1 => alreadyMade
  | .other => .ruledOut

theorem savingDoesNotAuthoriseFutureOrders (origin : Origin) :
    savedFromThisExpiry origin .ruledOut = .ruledOut := by
  cases origin <;> rfl

end UKLaw.Legislation.ScotlandOrders2010
