import UKLaw.Evidence
import UKLaw.Interpretation.Periods

namespace UKLaw.ScottishEqualProtection

open Std.Time
open UKLaw.Interpretation.Periods (lastDayBeginningWith)

def assentDay : PlainDate := ⟨2019, 11, 7, by decide +kernel⟩
def preparatoryStart : PlainDate := assentDay.addDays 1
def remainingStart : PlainDate := (lastDayBeginningWith assentDay 12).addDays 1

/-- Section 3(1) ties the abolition and repeal to the date of the act
    alleged in the proceedings. -/
def abolitionApplies (conduct : PlainDate) : Bool := compare conduct remainingStart != .lt

/-- Section 3(2) saves the previous regime in qualifying proceedings
    brought on or after the cutover or still ongoing on that day. -/
def priorLawSaved (conduct : PlainDate) (qualifyingProceedings : Finding) : Finding :=
  if abolitionApplies conduct then .ruledOut else qualifyingProceedings

end UKLaw.ScottishEqualProtection
