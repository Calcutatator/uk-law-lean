import UKLaw.Core

namespace UKLaw.Interpretation.Periods

open Std.Time

/-- Last included day of a positive period expressed in calendar months
    beginning with the given day. See *Pacitti Jones v O'Brien*, paras 13–16,
    on inclusive starting days and the Scottish drafting manual on a final
    month without a corresponding day. -/
def lastDayBeginningWith (day : PlainDate) (months : Nat) : PlainDate :=
  let corresponding := day.addMonthsClip (Month.Offset.ofNat months)
  if corresponding.day == day.day then corresponding.addDays (-1) else corresponding

end UKLaw.Interpretation.Periods
