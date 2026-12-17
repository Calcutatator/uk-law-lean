import UKLaw.Interpretation.Periods

namespace UKLaw.Interpretation.NorthernIrelandPeriods

open Std.Time

/-- Interpretation Act (Northern Ireland) 1954 ss 1(a),(b), 2(1).
    An Act of the Assembly and a provision of such an Act are enactments.
    The input records that classification and any contrary intention. -/
def defaultsApply (enactment contraryIntention : Finding) : Finding :=
  match enactment, contraryIntention with
  | .ruledOut, _ | _, .established => .ruledOut
  | .established, .ruledOut => .established
  | _, _ => .unverified

/-- Section 39(2),(3),(5). Classification of different wording such as
    “after” or “beginning with” is a separate interpretive step. -/
inductive Endpoint where
  | beginsOn | reckonedFrom | endsOn | reckonedTo
deriving DecidableEq, Repr

def included (endpoint : Endpoint) (applicable : Finding) (_clearDays : Bool) : Finding :=
  if applicable != .established then .unverified else
  match endpoint with
  | .beginsOn | .reckonedFrom => .ruledOut
  | .endsOn | .reckonedTo => .established

theorem clearDaysDoNotChangeInclusion (e : Endpoint) (a : Finding) :
    included e a true = included e a false := by rfl

structure Period where
  first : PlainDate
  last : PlainDate
deriving DecidableEq, Repr

/-- Section 39(6)(a) treats midnight as the end of the stated day.
    If the event occurs on expiry, this is the next civil date. -/
def Period.following (period : Period) : PlainDate := period.last.addDays 1

/-- Calendar months under s 39(6)(c). For an excluded trigger day, use
    the corresponding date in the final month, falling back to its last day.
    For an included trigger use the eve of the corresponding date, subject
    to the distinct missing-day convention. These rules differ at month end. -/
def calendarMonths (trigger : PlainDate) (months : Nat) (includeTrigger : Finding) : Option Period :=
  if months == 0 then none else
  match includeTrigger with
  | .unverified => none
  | .ruledOut => some ⟨trigger.addDays 1, trigger.addMonthsClip (Month.Offset.ofNat months)⟩
  | .established => some ⟨trigger, Periods.lastDayBeginningWith trigger months⟩

def calendarDays (trigger : PlainDate) (days : Nat) (includeTrigger : Finding) : Option Period :=
  if days == 0 then none else
  match includeTrigger with
  | .unverified => none
  | .ruledOut => some ⟨trigger.addDays 1, trigger.addDays (Day.Offset.ofNat days)⟩
  | .established => some ⟨trigger, trigger.addDays (Day.Offset.ofNat (days - 1))⟩

/-- Section 39(4),(8). Saturday alone is not a reason to postpone.
    The caller supplies Good Friday, statutory bank holidays and other
    public holidays, including public thanksgiving or mourning days. -/
def excludedDeadlineDay (day : PlainDate) (holiday : PlainDate → Finding) : Finding :=
  if day.weekday.toOrdinal.val == 7 || (day.month.val == 12 && day.day.val == 25)
  then .established else holiday day

/-- The search bound limits computation only. An unknown calendar entry
    or exhausted bound leaves the legally permitted last day unresolved. -/
def firstPermitted (holiday : PlainDate → Finding) (day : PlainDate) : Nat → Option PlainDate
  | 0 => none
  | remaining + 1 =>
    match excludedDeadlineDay day holiday with
    | .established => firstPermitted holiday (day.addDays 1) remaining
    | .ruledOut => some day
    | .unverified => none

inductive EventKind where
  | automatic | deadlineForAct
deriving DecidableEq, Repr

/-- Only use the s 39(4) extension where the statute limits time for
    doing something. An automatic event has no act to postpone. -/
def applyExtension (kind : EventKind) (applicable : Finding) (date : PlainDate)
    (holiday : PlainDate → Finding) (searchDays : Nat) : Option PlainDate :=
  match kind, applicable with
  | .automatic, _ => some date
  | .deadlineForAct, .established => firstPermitted holiday date searchDays
  | _, _ => none

theorem automaticDateUnaffected (day : PlainDate) (holiday : PlainDate → Finding)
    (applies : Finding) (bound : Nat) : applyExtension .automatic applies day holiday bound = some day := by
  rfl

/-- Section 14(2) fixes operation at the start of a particular day once
    that day has been ascertained. It does not choose the day. -/
def onParticularDay (day : PlainDate) : CivilInstant := .beginningOfDay day

end UKLaw.Interpretation.NorthernIrelandPeriods
