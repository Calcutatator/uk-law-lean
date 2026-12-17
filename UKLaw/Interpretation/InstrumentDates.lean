import UKLaw.Core

namespace UKLaw.Interpretation.InstrumentDates

open Std.Time

/-- A calendar-day expression in an instrument's own commencement wording.
    This records the named or derived day. The text may also name a clock time.
    Validity, continuing force and the legally governing time remain separate. -/
inductive Expression where
  | namedDay (day : PlainDate)
  | makingDay
  | daysAfterMaking (days : Nat)
  | endOfDaysBeginningWithMaking (days : Nat)
  | laterOf (stated : PlainDate) (daysAfterMaking : Nat)
  | invalidDay
  | unresolved
deriving DecidableEq, Repr

inductive DayResult where
  | calendarDay (day : PlainDate)
  | requiresMakingDay
  | invalidCalendarDay
  | unresolvedWording
deriving DecidableEq, Repr

def determineDay (expression : Expression) (made : Option PlainDate) : DayResult :=
  match expression with
  | .namedDay day => .calendarDay day
  | .invalidDay => .invalidCalendarDay
  | .unresolved => .unresolvedWording
  | .makingDay => match made with
    | none => .requiresMakingDay
    | some day => .calendarDay day
  | .daysAfterMaking days | .endOfDaysBeginningWithMaking days => match made with
    | none => .requiresMakingDay
    | some day => .calendarDay (day.addDays (Day.Offset.ofNat days))
  | .laterOf stated days => match made with
    | none => .requiresMakingDay
    | some day =>
      let candidate := day.addDays (Day.Offset.ofNat days)
      .calendarDay (if compare candidate stated == .gt then candidate else stated)

inductive DatePosition where
  | beforeAuditDay
  | onAuditDay
  | afterAuditDay
deriving DecidableEq, Repr

def positionOf (day auditDay : PlainDate) : DatePosition :=
  match compare day auditDay with
  | .lt => .beforeAuditDay
  | .eq => .onAuditDay
  | .gt => .afterAuditDay

structure Reading where
  result : DayResult
  position : Option DatePosition
  precedesMakingDay : Bool
  cessationDayOnOrBeforeAuditDay : Bool
  cessationPrecedesCommencementDay : Bool
deriving DecidableEq, Repr

private def datedBefore (first second : Option PlainDate) : Bool :=
  match first, second with
  | some day₁, some day₂ => compare day₁ day₂ == .lt
  | _, _ => false

/-- Records chronological comparisons for a clause. A cessation date is used
    only when the text expressly states it. The comparison with the date of
    making is a review flag, since the clause alone does not establish whether
    the instrument can take effect in respect of earlier matters. -/
def readDates (expression : Expression) (made cessation : Option PlainDate) (auditDay : PlainDate) : Reading :=
  let result := determineDay expression made
  let start := match result with
    | .calendarDay day => some day
    | _ => none
  ⟨result, start.map (positionOf · auditDay),
   datedBefore start made,
   cessation.any (fun day => compare day auditDay != .gt),
   datedBefore cessation start⟩

theorem relativeDaysNeedTheMakingDay (days : Nat) :
    determineDay (.daysAfterMaking days) none = .requiresMakingDay := rfl

theorem unresolvedWordingHasNoStartDay (made endDay : Option PlainDate) (auditDay : PlainDate) :
    (readDates .unresolved made endDay auditDay).position = none := rfl

/-- Even including both endpoints, a day must occur no earlier than the
    written start day and no later than the written end day. -/
def betweenWrittenDays (startDay endDay candidate : PlainDate) : Prop :=
  (compare startDay candidate).isLE ∧ (compare candidate endDay).isLE

theorem reversedWrittenDaysAdmitNoCandidate (startDay endDay candidate : PlainDate)
    (reversed : compare endDay startDay = .lt) :
    ¬ betweenWrittenDays startDay endDay candidate := by
  intro within
  exact Std.OrientedCmp.not_isLE_of_lt (cmp := compare) reversed (Std.TransOrd.isLE_trans within.1 within.2)

end UKLaw.Interpretation.InstrumentDates
