import UKLaw.Interpretation.Commencement
import UKLaw.SourceDates

namespace UKLaw.Leasehold

open Std.Time

inductive Territory where
  | england
  | wales
  | scotland
  | northernIreland
deriving DecidableEq, Repr

inductive Section54Purpose where
  | makingSection20BRegulations
  | otherPurposes
deriving DecidableEq, Repr

/-- Appointment of Leasehold and Freehold Reform Act 2024 s. 54 by S.I. 2026/1128
    regs. 2(a) and 3(b), under the power in s. 124. The latter appointment takes effect
    only insofar as the section is still to commence. Both refer to application in
    relation to England. This function assesses this instrument's appointment only. -/
def section54Appointment (territory : Territory) (purpose : Section54Purpose)
    (alreadyInForceAtRemainderDate : Finding) : Assessment CivilInstant :=
  match territory, purpose with
  | .england, .makingSection20BRegulations =>
      appoint SourceDates.leaseholdEnglishRegulationMaking
  | .england, .otherPurposes =>
    match alreadyInForceAtRemainderDate with
    | .established => .outsideRule
    | .unverified => .needsEvidence .earlierCommencement
    | .ruledOut => appoint SourceDates.leaseholdEnglishRemainder
  | _, _ => .outsideRule
where
  appoint (day : PlainDate) :=
    Interpretation.commencement1978 .parliamentAct (some SourceDates.leaseholdActAssent) (.specifiedDay day)

end UKLaw.Leasehold
