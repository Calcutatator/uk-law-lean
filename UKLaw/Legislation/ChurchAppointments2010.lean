import UKLaw.Core

/-! Appointments by the Archbishops under the three 2010 Church Measures.
Only the specified instruments are modelled. A commencement event does not
establish continuing effect, territorial application or earlier use of powers. -/
namespace UKLaw.Legislation.ChurchAppointments2010

open Std.Time

def first : PlainDate := ⟨2010, 6, 1, by decide⟩
def remainder : PlainDate := ⟨2010, 6, 11, by decide⟩
def july : PlainDate := ⟨2010, 7, 1, by decide⟩
def september : PlainDate := ⟨2010, 9, 1, by decide⟩
def january : PlainDate := ⟨2011, 1, 1, by decide⟩
def repeal : PlainDate := ⟨2014, 5, 19, by decide⟩
def chancellorCutoff : PlainDate := ⟨1995, 3, 31, by decide⟩

inductive Target where
  | misc (sectionNo : Nat)
  | cathedrals (subsection10 : Nat)
  | firstSchedule (paragraph : Nat)
  | secondSchedule
  | vacancy (sectionNo : Nat)
  | benefices (sectionNo : Nat)
deriving DecidableEq, Repr

inductive Appointment where
  | named (day : PlainDate)
  | remainingOnly (day : PlainDate)
  | split
  | omittedFromSchedules
  | invalid
deriving DecidableEq, Repr

/-- 2010 Nos. 1, 2, 3, 6 and 7. No. 3 art. 2 appoints only the remainder
of s.4. The explanatory note uses an earlier date. -/
def appointment : Target → Appointment
  | .misc n =>
    if [3, 4, 9, 13].contains n then .named july
    else if [1, 2, 5, 6, 7, 11, 12].contains n then .named september
    else if n = 8 then .omittedFromSchedules
    else if n = 10 then .split
    else .invalid
  | .cathedrals 1 | .cathedrals 3 => .named july
  | .cathedrals 2 => .named september
  | .firstSchedule p => if 1 ≤ p ∧ p ≤ 10 then .named september else .invalid
  | .secondSchedule => .named september
  | .vacancy 1 | .vacancy 3 => .named first
  | .vacancy 4 => .remainingOnly remainder
  | .vacancy 2 | .benefices 1 | .benefices 2 => .named january
  | _ => .invalid

/-- Apply the instrument to a particular purpose. A previous commencement
is not replaced. Unknown prior operation leaves a remainder unresolved. -/
def newlyAppointed (a : Appointment) (previouslyInForce : Finding) : Option PlainDate :=
  match a with
  | .named day => some day
  | .remainingOnly day => if previouslyInForce = .ruledOut then some day else none
  | _ => none

inductive Area where
  | provincesExceptIslands | isleOfMan | channelIslands | outside
deriving DecidableEq, Repr

inductive Extent where
  | express | requiresLocalInstrument | excluded | invalid
deriving DecidableEq, Repr

/-- Textual extent only. Neither a local instrument nor its modifications are assumed. -/
def extent (t : Target) (area : Area) : Extent :=
  if appointment t = .invalid then .invalid
  else match area, t with
    | .outside, _ => .excluded
    | .provincesExceptIslands, _ => .express
    | .channelIslands, .misc n =>
      if [2, 5, 8, 10, 11].contains n then .excluded else .requiresLocalInstrument
    | .channelIslands, .cathedrals _ => .excluded
    | .channelIslands, _ => .requiresLocalInstrument
    | .isleOfMan, .misc n =>
      if [2, 4, 8, 13].contains n then .express
      else if [3, 5, 7].contains n then .requiresLocalInstrument else .excluded
    | .isleOfMan, .vacancy 2 | .isleOfMan, .benefices _ => .requiresLocalInstrument
    | .isleOfMan, .vacancy _ => .express
    | .isleOfMan, _ => .excluded

/-- Miscellaneous s.8 is absent from both lists. The subsequent repeal is a
separate historical event under the 2014 Measure, Sch.2 para.18(1). -/
def repealOfEightRecorded (asOf : PlainDate) : Bool := compare asOf repeal != .lt

/-- S.5(2) concerns the reach of (1)(b) and (c) once commenced. -/
def chancellorInWindow (appointmentDay : PlainDate) : Bool :=
  compare appointmentDay chancellorCutoff != .lt

/-- S.9, given a gift described by paragraph (a). Any express trusts and
conditions remain in place. -/
def giftConstruction (effective : PlainDate) (described noContraryIntention : Finding) : Finding :=
  if compare effective july == .lt then .ruledOut else described.and noContraryIntention

/-- Crown Benefices s.1(2). Input concerns the specified s.7(4) notice.
This tests that exclusion only. -/
def priorNoticeExcludes : Option PlainDate → Finding
  | none => .unverified
  | some day => if compare day january == .lt then .established else .ruledOut

theorem preservesPriorStart (d : PlainDate) :
    newlyAppointed (.remainingOnly d) .established = none := rfl

theorem missingPriorStatus (d : PlainDate) :
    newlyAppointed (.remainingOnly d) .unverified = none := rfl

theorem scheduleOneUniform (p : Nat) (h : 1 ≤ p ∧ p ≤ 10) :
    appointment (.firstSchedule p) = .named september := by simp [appointment, h]

theorem eightStillUnappointed (f : Finding) :
    newlyAppointed (appointment (.misc 8)) f = none := by rfl

theorem priorNoticeExactly (d : PlainDate) :
    priorNoticeExcludes (some d) = .established ↔ compare d january = .lt := by
  simp [priorNoticeExcludes]

theorem earlyGiftsExcluded (d : PlainDate) (early : compare d july = .lt) (a b : Finding) :
    giftConstruction d a b = .ruledOut := by simp [giftConstruction, early]

end UKLaw.Legislation.ChurchAppointments2010
