import UKLaw.Evidence

namespace UKLaw.Legislation.BakingWages1963

open Std.Time

/-- The two orders use the ordinary specified day unless the worker's pay
    interval is at most seven days and that day falls within a pay period.
    In that case the next pay-period start determines the changeover. -/
def specifiedDay (ordinary : PlainDate) (paidAtMostSevenDaysApart ordinaryBeginsPayPeriod : Finding)
    (nextPayPeriod : Option PlainDate) : Assessment PlainDate :=
  match paidAtMostSevenDaysApart.and ordinaryBeginsPayPeriod.not with
  | .ruledOut => .established ordinary
  | .unverified => .needsEvidence .subjectMatter
  | .established =>
    match nextPayPeriod with
    | some next =>
      if compare ordinary next == .lt then .established next else .needsEvidence .conflictingRules
    | none => .needsEvidence .appointment

/-- Article 2 places the previous orders' cessation on the previous
    calendar day. The words supply a day-level boundary. -/
def precedingCessationDay (specified : Assessment PlainDate) : Assessment PlainDate :=
  specified.map (·.addDays (-1))

end UKLaw.Legislation.BakingWages1963
