import UKLaw.Interpretation.InstrumentDates

namespace UKLaw.Interpretation.EventCommencement

open Std.Time

/-- The calendar rule in the election legislation for the year in question.
    A caller needs evidence that the default or a substitution controls. -/
inductive OrdinaryDayRule where
  | firstThursdayInMay
  | substitutedDay (day : PlainDate)
deriving DecidableEq, Repr

def firstThursday (year : Nat) : PlainDate :=
  (PlainDate.ofYearMonthDayClip (Int.ofNat year) 5 1).withWeekday .thursday

structure Facts where
  made : Option PlainDate
  laid : Option PlainDate
  ordinaryDays : List (Nat × OrdinaryDayRule)
deriving DecidableEq, Repr

inductive ElectionArea where
  | england
  | unspecified
  | other
deriving DecidableEq, Repr

inductive Trigger where
  | instrumentDate (date : InstrumentDates.Expression)
  | daysAfterLaying (days : Nat)
  | ordinaryDay (area : ElectionArea) (year : Nat)
deriving DecidableEq, Repr

inductive Reading where
  | day (day : PlainDate)
  | needsMakingDay
  | needsLayingDay
  | needsOrdinaryDay
  | needsTerritory
  | needsPurpose
  | needsSubdivision
  | invalidDay
  | unknownTiming
  | noClause
  | overlap
deriving DecidableEq, Repr

def ordinaryDay (facts : Facts) (year : Nat) : Reading :=
  match facts.ordinaryDays.filter (fun row => row.1 == year) with
  | [(_, .firstThursdayInMay)] => .day (firstThursday year)
  | [(_, .substitutedDay day)] =>
    if day.year == Int.ofNat year then .day day else .needsOrdinaryDay
  | _ => .needsOrdinaryDay

def readTrigger (facts : Facts) (trigger : Trigger) : Reading :=
  match trigger with
  | .ordinaryDay .england year => ordinaryDay facts year
  | .ordinaryDay _ _ => .needsTerritory
  | .daysAfterLaying offset => match facts.laid with
    | none => .needsLayingDay
    | some day => .day (day.addDays (Day.Offset.ofNat offset))
  | .instrumentDate expression => match InstrumentDates.determineDay expression facts.made with
    | .calendarDay day => .day day
    | .requiresMakingDay => .needsMakingDay
    | .invalidCalendarDay => .invalidDay
    | .unresolvedWording => .unknownTiming

inductive Scope where
  | all
  | only (articles : List String)
  | except (articles : List String)
deriving DecidableEq, Repr

private def covers (entry query : String) : Bool :=
  entry == query || query.startsWith (entry ++ "/")

def Scope.includes (scope : Scope) (provision : String) : Bool :=
  match scope with
  | .all => true
  | .only entries => entries.any (covers · provision)
  | .except entries => !(entries.any (covers · provision))

def Scope.subdivides (scope : Scope) (provision : String) : Bool :=
  let child (entries : List String) := entries.any (·.startsWith (provision ++ "/"))
  match scope with
  | .all => false
  | .only entries => child entries && !(scope.includes provision)
  | .except entries => child entries && scope.includes provision

/-- Where `earlier` is present, it describes the date for proceedings
    specified in the clause. `trigger` covers all other purposes in that case. -/
structure Appointment where
  scope : Scope
  trigger : Trigger
  earlier : Option Trigger
  triggerPath : String
deriving DecidableEq, Repr

def Appointment.read (appointment : Appointment) (facts : Facts) (qualifies : Finding) : Reading :=
  match appointment.earlier, qualifies with
  | none, _ | some _, .ruledOut => readTrigger facts appointment.trigger
  | some early, .established => readTrigger facts early
  | some _, .unverified => .needsPurpose

/-- Applicability is evaluated for the supplied article or paragraph and purpose.
    This gives the day specified by the schedule. Revocation and other sources
    of continuing effect are separate facts. -/
def readStart (appointments : List Appointment) (facts : Facts) (article : String) (qualifies : Finding) : Reading :=
  if appointments.any (fun c => c.scope.subdivides article) then .needsSubdivision else
  match appointments.filter (fun c => c.scope.includes article) with
  | [] => .noClause
  | [appointment] => appointment.read facts qualifies
  | _ => .overlap

/-- A textual year substitution addresses exactly one phrase and requires
    the expected former year at that location. Applying it leaves the
    separately worded preparatory stage alone. -/
def changeYear (appointments : List Appointment) (path : String) (former replacement : Nat) : Option (List Appointment) :=
  if path.isEmpty then none else
  match appointments.filter (·.triggerPath == path) with
  | [appointment] => match appointment.trigger with
    | .ordinaryDay area year =>
      if year == former then
        some (appointments.map fun app =>
          if app.triggerPath == path then { app with trigger := .ordinaryDay area replacement } else app)
      else none
    | _ => none
  | _ => none

inductive Activation where
  | scheduled
  | commencedByDay
  | revokedBeforeStart
  | sameDaySequenceUnknown
deriving DecidableEq, Repr

/-- Day-level reading for an amendment authority with a stated commencement
    and a reviewed whole revocation. Same-day sequencing needs a time or
    another rule to determine priority. Subsequent repeal and savings are
    dealt with separately. -/
def activation (start : PlainDate) (revoked : Option PlainDate) (asOf : PlainDate) : Activation :=
  if let some ending := revoked then
    if (compare ending asOf).isLE then
      match compare ending start with
      | .lt => .revokedBeforeStart
      | .eq => .sameDaySequenceUnknown
      | .gt => if (compare start asOf).isLE then .commencedByDay else .scheduled
    else if (compare start asOf).isLE then .commencedByDay else .scheduled
  else if (compare start asOf).isLE then .commencedByDay else .scheduled

theorem noDefaultWithoutCalendarEvidence (made laid : Option PlainDate) (year : Nat) :
    readTrigger ⟨made, laid, []⟩ (.ordinaryDay .england year) = .needsOrdinaryDay := rfl

theorem unverifiedPurposeStaysOpen (scope : Scope) (early late : Trigger) (path : String) (facts : Facts) :
    (Appointment.mk scope late (some early) path).read facts .unverified = .needsPurpose := rfl

theorem needsLayingEvidence (made : Option PlainDate) (days : Nat) (daysOfElection : List (Nat × OrdinaryDayRule)) :
    readTrigger ⟨made, none, daysOfElection⟩ (.daysAfterLaying days) = .needsLayingDay := rfl

theorem revocationBeforeStartPrecludesActivation (start revoked asOf : PlainDate)
    (before : compare revoked start = .lt) (byDay : (compare revoked asOf).isLE = true) :
    activation start (some revoked) asOf = .revokedBeforeStart := by
  simp [activation, byDay, before]

end UKLaw.Interpretation.EventCommencement
