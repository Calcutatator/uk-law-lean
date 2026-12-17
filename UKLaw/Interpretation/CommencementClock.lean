import UKLaw.Core

namespace UKLaw.Interpretation.CommencementClock

inductive ClockFormat where
  | am
  | pm
  | hours24
deriving DecidableEq, Repr

/-- Convert a written clock time to seconds after the start of the civil day.
    The day and the territorial commencement rule are separate inputs. -/
def secondsAfterStartOfDay (format : ClockFormat) (hour minute : Nat) : Option Nat :=
  if minute >= 60 then none else
  match format with
  | .hours24 => if hour < 24 then some (hour * 3600 + minute * 60) else none
  | .am | .pm =>
    if 1 <= hour && hour <= 12 then
      some ((hour % 12 + if format == .pm then 12 else 0) * 3600 + minute * 60)
    else none

theorem oneMinuteAfterMidnightInBothFormats :
    secondsAfterStartOfDay .am 12 1 = some 60 ∧ secondsAfterStartOfDay .hours24 0 1 = some 60 := by
  decide +kernel

end UKLaw.Interpretation.CommencementClock
