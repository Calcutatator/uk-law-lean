import UKLaw.Interpretation.ProvisionLifecycle

namespace UKLaw.Interpretation.RemovalAuthority

open Std.Time ProvisionLifecycle

inductive DateAgreement where
  | sameNamedDay
  | recordIsFirstDayAfterExpiry
  | differentDay
  | evidenceNeeded
deriving DecidableEq, Repr

/-- Source dates stated without an hour are compared at calendar-day
    granularity. An end-of-day expiry is represented as inactive from the
    following day, which legislation feeds can use as their recorded date. -/
def compareEndingDate (original : Option DayBoundary) (reportedDay : Option PlainDate) : DateAgreement :=
  match original, reportedDay with
  | some (.endsDay source), some dated =>
    if source.addDays 1 == dated then .recordIsFirstDayAfterExpiry
    else if source == dated then .sameNamedDay
    else .differentDay
  | some (.onDay source), some dated | some (.beginsDay source), some dated =>
    if source == dated then .sameNamedDay else .differentDay
  | _, _ => .evidenceNeeded

theorem aMissingOriginalLeavesTheDateUnchecked (recorded : Option PlainDate) :
    compareEndingDate none recorded = .evidenceNeeded := rfl

theorem anExpiryDateAndItsFirstInactiveDayAgree (expiry : PlainDate) :
    compareEndingDate (some (.endsDay expiry)) (some (expiry.addDays 1)) = .recordIsFirstDayAfterExpiry := by
  simp [compareEndingDate]

end UKLaw.Interpretation.RemovalAuthority
