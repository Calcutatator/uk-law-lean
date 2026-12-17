import UKLaw.Interpretation.InstrumentDates

namespace UKLaw.Interpretation.AppointedCommencement

open Std.Time

private def within (parent child : String) : Bool :=
  parent == child || child.startsWith (parent ++ "/")

inductive Coverage where
  | outside
  | entire
  | part
deriving DecidableEq, Repr

/-- Roots and exceptions refer to a reviewed provision hierarchy. Parts and
    ranges can be expanded against the cited edition of the parent Act. -/
structure Provisions where
  included : List String
  excluded : List String
deriving DecidableEq, Repr

def Provisions.coverage (provisions : Provisions) (query : String) : Coverage :=
  let excluded := provisions.excluded.any (within · query)
  let live := provisions.included.filter fun p => !(provisions.excluded.any (within · p))
  if excluded then .outside
  else if live.any (within · query) then
    if provisions.excluded.any (within query ·) then .part else .entire
  else if live.any (within query ·) then .part else .outside

inductive Territory where
  | england
  | wales
  | scotland
  | northernIreland
deriving DecidableEq, Repr

structure Context where
  territory : Option Territory
  facts : List (String × Finding)
deriving DecidableEq, Repr

def Context.fact (context : Context) (name : String) : Finding :=
  match context.facts.filter (fun row => row.1 == name) with
  | [(_, answer)] => answer
  | _ => .unverified

/-- A positive condition needs evidence that the specified use or case meets
    it. The complementary condition requires evidence of the opposite. -/
structure Condition where
  name : String
  holds : Bool
deriving DecidableEq, Repr

def Condition.evaluate (condition : Condition) (context : Context) : Finding :=
  match context.fact condition.name, condition.holds with
  | .established, true | .ruledOut, false => .established
  | .ruledOut, true | .established, false => .ruledOut
  | .unverified, _ => .unverified

inductive Kind where
  | ordinary
  | remainder
deriving DecidableEq, Repr

inductive Reading where
  | outsideScope
  | partOfProvision
  | needsTerritory
  | needsCondition
  | needsMakingDay
  | unresolvedTiming
  | date (day : PlainDate) (kind : Kind)
deriving DecidableEq, Repr

structure Appointment where
  provisions : Provisions
  when : InstrumentDates.Expression
  territories : Option (List Territory)
  conditions : List Condition
  kind : Kind
deriving DecidableEq, Repr

/-- Read one appointment. A date for a remainder does not establish when a
    particular part first commenced. The date only describes this order.
    Other appointments, later changes and continuing force are separate. -/
def Appointment.read (appointment : Appointment) (provision : String) (context : Context)
    (made : Option PlainDate) (textuallyLimitedProvisions : List String := []) : Reading :=
  match appointment.provisions.coverage provision with
  | .outside => .outsideScope
  | .part => .partOfProvision
  | .entire =>
    if textuallyLimitedProvisions.any (within provision ·) then .partOfProvision else
    let territory := match appointment.territories, context.territory with
      | none, _ => Finding.established
      | some _, none => .unverified
      | some allowed, some actual => if allowed.contains actual then .established else .ruledOut
    let scope := appointment.conditions.foldl (fun found condition => found.and (condition.evaluate context)) territory
    match scope, territory with
    | .ruledOut, _ => .outsideScope
    | .unverified, .unverified => .needsTerritory
    | .unverified, _ => .needsCondition
    | .established, _ =>
      match InstrumentDates.determineDay appointment.when made with
      | .calendarDay day => .date day appointment.kind
      | .requiresMakingDay => .needsMakingDay
      | _ => .unresolvedTiming

inductive Status where
  | scheduled (day : PlainDate) (kind : Kind)
  | appointedByDay (day : PlainDate) (kind : Kind)
  | undetermined (reason : Reading)
deriving DecidableEq, Repr

def Reading.statusBy (reading : Reading) (asOf : PlainDate) : Status :=
  match reading with
  | .date day kind => if compare day asOf == .gt then .scheduled day kind else .appointedByDay day kind
  | other => .undetermined other

theorem missingConditionEvidenceIsNotRefutation (name : String) (holds : Bool) :
    Condition.evaluate ⟨name, holds⟩ ⟨none, []⟩ = .unverified := rfl

theorem aRemainderKeepsItsQualification (start asOf : PlainDate) (byDay : compare start asOf ≠ .gt) :
    (Reading.date start .remainder).statusBy asOf = .appointedByDay start .remainder := by
  simp [Reading.statusBy, byDay]

end UKLaw.Interpretation.AppointedCommencement
