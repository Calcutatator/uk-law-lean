import UKLaw.Interpretation.ProvisionLifecycle

namespace UKLaw.Legislation.RenewableHeatClosure

open Std.Time Interpretation.ProvisionLifecycle

structure Dates where
  approval : PlainDate
  firstQuarterEnd : PlainDate
  lastQuarterEnd : PlainDate
  savedRulesCease : PlainDate
  expiry : PlainDate
deriving DecidableEq, Repr

/-- S.R. 2026/155 reg. 1(2) fixes the day on which the instrument starts. -/
def Dates.commences (dates : Dates) : PlainDate := dates.approval.addDays 1

inductive QuarterFinding where
  | payableQuarterEnded (day : PlainDate)
  | noPayableQuarter (dayChosenByDepartment : Option PlainDate)
  | unverified
deriving DecidableEq, Repr

/-- Reg. 9 uses the last day of a qualifying payable quarter. The
    Department's choice is available only if there is no final quarter day. -/
def conversionDay (dates : Dates) (quarter : QuarterFinding) : Assessment PlainDate :=
  let withinWindow := fun day => compare dates.firstQuarterEnd day != .gt && compare day dates.lastQuarterEnd != .gt
  match quarter with
  | .payableQuarterEnded day =>
    if withinWindow day then .established (day.addDays 1) else .needsEvidence .documentDate
  | .noPayableQuarter (some day) =>
    if withinWindow day then .established day else .needsEvidence .documentDate
  | .noPayableQuarter none | .unverified => .needsEvidence .documentDate

/-- Regs. 7–8. The Department must be satisfied that reg. 6 was complied
    with and the plant is eligible. A confirmed non-conversion takes effect
    on commencement. An undecided case needs its own determination. -/
inductive AccreditationOutcome where
  | convertEffective (day : PlainDate)
  | revokeEffective (day : PlainDate)
deriving DecidableEq, Repr

def accreditation (dates : Dates) (existing complied eligible finallyNotConverted : Finding)
    (quarter : QuarterFinding) : Assessment AccreditationOutcome :=
  let conversionRequired := complied.and eligible
  match existing, conversionRequired, finallyNotConverted with
  | .ruledOut, _, _ => .outsideRule
  | .unverified, _, _ => .needsEvidence .subjectMatter
  | .established, .established, .established => .needsEvidence .conflictingRules
  | .established, .established, _ => (conversionDay dates quarter).map .convertEffective
  | .established, _, .established => .established (.revokeEffective dates.commences)
  | .established, _, _ => .needsEvidence .subjectMatter

inductive FormerUse where
  | periodicPayment (entitlementArose : PlainDate) (closureEntitlementForPeriod : Finding)
  | processOwnership (compliantNoticeReceived : PlainDate)
  | processRelocation (compliantNoticeReceived : PlainDate)
  | review (compliantApplicationMade : PlainDate)
  | recoverOverpaymentAsDebt (accreditationRevokedUnderClosureRules : Finding)
deriving DecidableEq, Repr

inductive FormerAuthority where
  | part5
  | regulation24
  | regulation24A
  | regulation50
  | regulation47
deriving DecidableEq, Repr

private def beforeCommencement (dates : Dates) (day : PlainDate) (authority : FormerAuthority) :
    Assessment FormerAuthority :=
  if compare day dates.commences == .lt then .established authority else .outsideRule

/-- Reg. 44 saves particular uses of the 2012 rules. For a payment this
    applies to the period being assessed, with closure entitlement for that
    same period established separately. The boundary records a stated day. -/
def savedFormerUse (dates : Dates) (decisionDay : PlainDate) (use : FormerUse) : Assessment FormerAuthority :=
  if compare decisionDay dates.commences == .lt then .outsideRule else
  match (DayBoundary.onDay dates.savedRulesCease).hasEndedBy decisionDay with
  | .established => .outsideRule
  | .unverified => .needsEvidence .endingDate
  | .ruledOut =>
    match use with
    | .periodicPayment arose overlap =>
      (beforeCommencement dates arose .part5).andThen fun authority =>
        match overlap with
        | .established => .outsideRule
        | .ruledOut => .established authority
        | .unverified => .needsEvidence .accruedMatter
    | .processOwnership notice => beforeCommencement dates notice .regulation24
    | .processRelocation notice => beforeCommencement dates notice .regulation24A
    | .review application => beforeCommencement dates application .regulation50
    | .recoverOverpaymentAsDebt revoked =>
      match revoked with
      | .established => .established .regulation47
      | .ruledOut => .outsideRule
      | .unverified => .needsEvidence .repeal

/-- Reg. 45 saves the new review and further-review rules for a review
    application made before expiry. Days at the stated boundary need a
    more precise expiry and application instant. -/
def savesClosureReview (dates : Dates) (compliantApplication decision : PlainDate) : Assessment (List Nat) :=
  let expiry := DayBoundary.onDay dates.expiry
  if compare compliantApplication dates.commences == .lt then .outsideRule else
  match expiry.hasEndedBy decision, expiry.hasEndedBy compliantApplication with
  | _, .established | .ruledOut, _ => .outsideRule
  | .established, .ruledOut => .established [38, 39]
  | _, _ => .needsEvidence .endingDate

end UKLaw.Legislation.RenewableHeatClosure
