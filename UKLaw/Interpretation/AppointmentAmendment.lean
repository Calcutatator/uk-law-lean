import UKLaw.Interpretation.AppointedCommencement

namespace UKLaw.Interpretation.AppointmentAmendment

open Std.Time AppointedCommencement

structure Address where
  instrument : String
  clause : String
deriving DecidableEq, Repr

structure Rule where
  address : Address
  appointment : Appointment
  day : PlainDate
deriving DecidableEq, Repr

inductive Edit where
  | omit
  | replaceConditions (expected replacement : List Condition)
  | replaceTiming (expected replacement : InstrumentDates.Expression)
deriving DecidableEq, Repr

structure Amendment where
  address : Address
  operativeDay : PlainDate
  edit : Edit
deriving DecidableEq, Repr

inductive Revision where
  | uses (appointment : Appointment)
  | omittedBeforeStart
  | requiresSameDaySequence
  | requiresEffectOnEarlierCommencement
  | originalConditionsDiffer
  | originalTimingDiffers
deriving DecidableEq, Repr

/-- Apply a reviewed change to the named appointment where it took effect
    strictly before the date fixed by the appointment. The change's own
    operative day and its coverage come from separate source evidence. -/
def atDay (rule : Rule) (amendment : Amendment) (asOf : PlainDate) : Revision :=
  if amendment.address != rule.address || compare amendment.operativeDay asOf == .gt then
    .uses rule.appointment
  else match compare amendment.operativeDay rule.day with
  | .eq => .requiresSameDaySequence
  | .gt => .requiresEffectOnEarlierCommencement
  | .lt => match amendment.edit with
    | .omit => .omittedBeforeStart
    | .replaceConditions old new =>
      if rule.appointment.conditions == old then .uses { rule.appointment with conditions := new }
      else .originalConditionsDiffer
    | .replaceTiming old new =>
      if rule.appointment.when == old then .uses { rule.appointment with when := new }
      else .originalTimingDiffers

theorem aDifferentAddressKeepsTheOriginalAppointment (rule : Rule) (amendment : Amendment) (day : PlainDate)
    (different : amendment.address ≠ rule.address) : atDay rule amendment day = .uses rule.appointment := by
  simp [atDay, different]

end UKLaw.Interpretation.AppointmentAmendment
