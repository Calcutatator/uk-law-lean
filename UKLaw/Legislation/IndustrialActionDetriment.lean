import UKLaw.Legislation.HolidayPayClaims
import UKLaw.Interpretation.ConventionSources
import UKLaw.Evidence

namespace UKLaw.IndustrialActionDetriment

open Std.Time UKLaw.Interpretation.ConventionSources

inductive LegislativeStage where
  | beforeRegulationPower
  | regulationPowerAvailable
  | provisionCommencedAwaitingPrescription
  | statutoryProtectionAvailable
deriving DecidableEq, Repr

private def before (day cutoff : PlainDate) : Bool := (compare day cutoff).isLT

/-- Employment Rights Act 2025 s. 76 and the two appointments in S.I. 2026/3.
    The prescribed detriment protection operates from S.I. 2026/1099 reg. 1. -/
def stage (day : PlainDate) : LegislativeStage :=
  if before day industrialRegulationPowerFrom then .beforeRegulationPower
  else if before day industrialPrimaryRuleFrom then .regulationPowerAvailable
  else if before day industrialDetrimentPrescriptionFrom then .provisionCommencedAwaitingPrescription
  else .statutoryProtectionAvailable

/-- The next working day is established under section 236A(8) and the
    applicable bank holidays. The act of inducement still needs to qualify
    under section 219. -/
def disregardRepudiation (eventDay repudiationDay nextWorkingDay : PlainDate) : Finding :=
  if !before repudiationDay nextWorkingDay then .unverified
  else if before nextWorkingDay eventDay then .ruledOut else .established

structure DetrimentFacts where
  workerAndEmployerUnderSection236A : Finding
  individualDetrimentByActOrDeliberateFailure : Finding
  soleOrMainPurposeToPreventDeterOrPenaliseProtectedAction : Finding
  protectedInducementUnderSection219 : Finding
  employeeDismissal : Finding
  solelyLawfulCommonLawPayDeduction : Finding
deriving DecidableEq, Repr

/-- Section 236A(1)–(5) and S.I. 2026/1099 regs. 3–4. This tests a
    detriment occurring on a reviewed date. The lawful common-law deduction
    finding concerns a detriment consisting solely of the preserved deduction. -/
def protectedAgainstDetriment (day : PlainDate) (inGreatBritain : Bool) (facts : DetrimentFacts) : Finding :=
  if !inGreatBritain || stage day != .statutoryProtectionAvailable then .ruledOut else
  let withinRight :=
    (facts.workerAndEmployerUnderSection236A.and facts.individualDetrimentByActOrDeliberateFailure).and
      (facts.soleOrMainPurposeToPreventDeterOrPenaliseProtectedAction.and facts.protectedInducementUnderSection219)
  (withinRight.and facts.employeeDismissal.not).and facts.solelyLawfulCommonLawPayDeduction.not

inductive FilingEvent where
  | singleAct (day : PlainDate)
  | continuingAct (lastDay : PlainDate)
  | actualDecisionToFail (day : PlainDate)
  | deemedDecisionAtInconsistentAct (day : PlainDate)
  | deemedDecisionAtExpiry (day : PlainDate)
  | unverified
deriving DecidableEq, Repr

/-- Section 236B(2)–(3). Deemed dates require evidence of the statutory
    conditions, including any contrary evidence and the absence of an earlier
    inconsistent act for the expiry branch. -/
def relevantDay : FilingEvent → Assessment PlainDate
  | .singleAct day | .continuingAct day | .actualDecisionToFail day |
    .deemedDecisionAtInconsistentAct day | .deemedDecisionAtExpiry day => .established day
  | .unverified => .needsEvidence .proceedingsCommencement

/-- For a series under s. 236B(1), the supplied last act or failure must be
    supported as belonging to the series. Section 292A supplies conciliation.
    The separate availability of an underlying s. 236A claim is assessed above. -/
def ordinaryFilingDeadline (lastOrOnly : FilingEvent) (conciliation : HolidayPayClaims.Conciliation) :
    Assessment PlainDate :=
  (relevantDay lastOrOnly).andThen fun day =>
    HolidayPayClaims.adjustedLastDay day
      (HolidayPayClaims.lastDayBeginningWith day industrialDeadlineMonths) conciliation

private def qualifyingDetriment : DetrimentFacts :=
  ⟨.established, .established, .established, .established, .ruledOut, .ruledOut⟩

theorem prescriptionAndParliamentaryAppointmentAreSeparate :
    stage industrialRegulationPowerFrom = .regulationPowerAvailable ∧
    stage industrialPrimaryRuleFrom = .provisionCommencedAwaitingPrescription ∧
    protectedAgainstDetriment (industrialDetrimentPrescriptionFrom.addDays (-1)) true qualifyingDetriment = .ruledOut ∧
    protectedAgainstDetriment industrialDetrimentPrescriptionFrom true qualifyingDetriment = .established := by
  decide +kernel

theorem targetedWorkerDetrimentAndSeparateRoutes :
    protectedAgainstDetriment industrialDetrimentPrescriptionFrom false qualifyingDetriment = .ruledOut ∧
    protectedAgainstDetriment industrialDetrimentPrescriptionFrom true
      {qualifyingDetriment with employeeDismissal := .established} = .ruledOut ∧
    protectedAgainstDetriment industrialDetrimentPrescriptionFrom true
      {qualifyingDetriment with solelyLawfulCommonLawPayDeduction := .established} = .ruledOut ∧
    protectedAgainstDetriment industrialDetrimentPrescriptionFrom true
      {qualifyingDetriment with protectedInducementUnderSection219 := .unverified} = .unverified := by
  decide +kernel

theorem repudiationTakesEffectAfterTheNextWorkingDay :
    let friday : PlainDate := ⟨2026, 11, 6, by decide +kernel⟩
    let monday : PlainDate := ⟨2026, 11, 9, by decide +kernel⟩
    disregardRepudiation monday friday monday = .established ∧
    disregardRepudiation (monday.addDays 1) friday monday = .ruledOut := by
  decide +kernel

theorem sixMonthPeriodForAPrescribedDetriment :
    ordinaryFilingDeadline (.singleAct industrialDetrimentPrescriptionFrom) .noApplicableExtension =
      .established ⟨2027, 4, 29, by decide +kernel⟩ := by
  decide +kernel

end UKLaw.IndustrialActionDetriment
