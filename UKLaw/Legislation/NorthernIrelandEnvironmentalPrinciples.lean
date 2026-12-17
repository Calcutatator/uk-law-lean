import UKLaw.Evidence
import UKLaw.Legislation.EnvironmentActCommencement

namespace UKLaw.NorthernIrelandEnvironmentalPrinciples

open Std.Time
open UKLaw.Interpretation.Periods (lastDayBeginningWith)

def reportedDraftLaying : PlainDate := ⟨2025, 11, 20, by decide +kernel⟩
def finalStatementPrintedDay : PlainDate := ⟨2026, 3, 2, by decide +kernel⟩
def reportedDueRegardStart : PlainDate := ⟨2026, 9, 2, by decide +kernel⟩
def legislationFeedDay : PlainDate := EnvironmentActCommencement.northernIrelandPlansStart

/-- S.R. 2022/54 art. 2(3) uses laying of the final statement under
    Schedule 2 paragraph 7(5). Its printed date, a draft's laying and the
    end of scrutiny are separate events. -/
def startFromFinalLaying (day : PlainDate) : PlainDate := (lastDayBeginningWith day 6).addDays 1

inductive LayingEvidence where
  | finalLayingEstablished (day : PlainDate)
  | onlyDepartmentalImplementationDate
  | missing
deriving DecidableEq, Repr

inductive DutyStartEvidence where
  | fromStatutoryTrigger (day : PlainDate)
  | reportedByDepartments (day : PlainDate)
  | unresolved
deriving DecidableEq, Repr

def dutyStart : LayingEvidence → DutyStartEvidence
  | .finalLayingEstablished day => .fromStatutoryTrigger (startFromFinalLaying day)
  | .onlyDepartmentalImplementationDate => .reportedByDepartments reportedDueRegardStart
  | .missing => .unresolved

private def insertSittingDay (day : PlainDate) : List PlainDate → List PlainDate
  | [] => [day]
  | first :: rest => match compare day first with
    | .lt => day :: first :: rest
    | .eq => first :: rest
    | .gt => first :: insertSittingDay day rest

/-- Schedule 2 paragraph 7(8) counts Assembly sitting days strictly after
    the draft was laid. The caller supplies the observed Assembly calendar. -/
def lastScrutinyDay (draftLaying : PlainDate) (sittingDays : List PlainDate) : Option PlainDate :=
  let after := sittingDays.filter (fun day => (compare day draftLaying).isGT)
  let ordered := after.foldl (fun dates day => insertSittingDay day dates) []
  ordered[20]?

inductive Scrutiny where
  | noResolution (lastDay : PlainDate)
  | responseToResolutionLaid (day : PlainDate)
  | stillAwaitingResponseOrEvidence
deriving DecidableEq, Repr

/-- Paragraph 7(5) supplies two different constraints for the final laying.
    The no-resolution case uses the end of the last sitting day. -/
def earliestFinalLayingDay : Scrutiny → Option PlainDate
  | .noResolution lastDay => some (lastDay.addDays 1)
  | .responseToResolutionLaid day => some day
  | .stillAwaitingResponseOrEvidence => none

inductive PolicyMaker where
  | northernIrelandDepartment
  | ministerOfTheCrown
  | other
deriving DecidableEq, Repr

structure PolicyCase where
  maker : PolicyMaker
  makingPolicy : Finding
  relatesToNorthernIreland : Finding
  relatesToTaxationSpendingOrGovernmentResourceAllocation : Finding
  relatesToArmedForcesDefenceOrNationalSecurity : Finding
  applicableStatementInEffect : Finding
deriving DecidableEq, Repr

/-- Schedule 2 paragraph 8(1), (2), (4) and (5). The defence exclusion is
    specific to the Minister of the Crown branch. -/
def dueRegardRequired (day : PlainDate) (start : DutyStartEvidence) (policy : PolicyCase) : Finding :=
  let timing := match start with
    | .fromStatutoryTrigger d | .reportedByDepartments d =>
      if (compare day d).isGE then Finding.established else .ruledOut
    | .unresolved => .unverified
  let coveredMaker := match policy.maker with
    | .northernIrelandDepartment => Finding.established
    | .ministerOfTheCrown => policy.relatesToNorthernIreland.and
        policy.relatesToArmedForcesDefenceOrNationalSecurity.not
    | .other => .ruledOut
  timing.and (coveredMaker.and (policy.makingPolicy.and (policy.applicableStatementInEffect.and
    policy.relatesToTaxationSpendingOrGovernmentResourceAllocation.not)))

/-- Paragraph 8(3) limits the measures the paragraph requires. It does not
    determine whether a policy maker is within the due-regard duty. -/
def measureRequiredUnderDuty (requiredApartFromParagraph8_3 noSignificantEnvironmentalBenefit
    otherwiseDisproportionate : Finding) : Finding :=
  requiredApartFromParagraph8_3.and (noSignificantEnvironmentalBenefit.or otherwiseDisproportionate).not

end UKLaw.NorthernIrelandEnvironmentalPrinciples
