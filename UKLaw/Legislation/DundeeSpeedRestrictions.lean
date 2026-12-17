import UKLaw.Interpretation.ProvisionLifecycle

namespace UKLaw.Legislation.DundeeSpeedRestrictions

open Std.Time Interpretation.ProvisionLifecycle

inductive ScheduledLength where
  | greendykesAndKingsway
  | southMarketgait
  | eastDockStreetToGreendykes
  | kingswayEastToPitkerro
deriving DecidableEq, Repr

def ScheduledLength.limit (length : ScheduledLength) : Nat :=
  match length with
  | .greendykesAndKingsway | .southMarketgait => 30
  | .eastDockStreetToGreendykes | .kingswayEastToPitkerro => 40

structure WrittenPeriod where
  starts : PlainDate
  ends : PlainDate
deriving DecidableEq, Repr

/-- S.S.I. 2026/339 arts. 1–4. A verified length identifies the part of
    the schedule. The specified sign must identify the restriction on the
    particular stretch, and the vehicle's exemption status is a fact. -/
def limitUnderOrder (period : WrittenPeriod) (day : PlainDate) (length : Option ScheduledLength)
    (identifiedBySpecifiedSign vehicleExempt : Finding) : Assessment Nat :=
  if compare day period.starts == .lt then .outsideRule else
  match (DayBoundary.onDay period.ends).hasEndedBy day with
  | .established => .outsideRule
  | .unverified => .needsEvidence .endingDate
  | .ruledOut =>
    match length, identifiedBySpecifiedSign, vehicleExempt with
    | _, .ruledOut, _ | _, _, .established => .outsideRule
    | some length, .established, .ruledOut => .established length.limit
    | _, _, _ => .needsEvidence .subjectMatter

end UKLaw.Legislation.DundeeSpeedRestrictions
