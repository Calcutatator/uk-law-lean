import Init.Data.Rat
import UKLaw.Legislation.HolidayPaySources
import UKLaw.Core

namespace UKLaw.AnnualLeave

open Std.Time HolidayPaySources

inductive Scheme where
  | ordinaryGreatBritain
  | irregularOrPartYearGreatBritain
  | ordinaryNorthernIreland
deriving DecidableEq, Repr

structure WorkingPattern where
  paidHoursWhollyOrMostlyVariableUnderContract : Finding
  contractRequiresWorkForOnlyPartOfYear : Finding
  unpaidNonWorkingWeekWithinContractExcludingProtectedLeave : Finding
  scottishAgriculturalWagesRulesApply : Finding

/-- Regulation 15F looks at contracts with the same employer in the round.
    Sick or statutory leave is left out when testing the part-year condition. -/
def WorkingPattern.irregularOrPartYear (pattern : WorkingPattern) : Finding :=
  pattern.paidHoursWhollyOrMostlyVariableUnderContract.or
    (pattern.contractRequiresWorkForOnlyPartOfYear.and
     pattern.unpaidNonWorkingWeekWithinContractExcludingProtectedLeave)

/-- Regulation 15B turns on the start of the worker's leave year. The ordinary
    Northern Ireland regime comes from its own working-time regulations. -/
def scheme (inNorthernIreland : Bool) (leaveYearBegan : PlainDate) (coveredWorker : Finding)
    (pattern : WorkingPattern) : Assessment Scheme :=
  match coveredWorker with
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .subjectMatter
  | .established =>
    if inNorthernIreland then .established .ordinaryNorthernIreland
    else if (compare leaveYearBegan irregularLeaveYearsFrom).isLT then .established .ordinaryGreatBritain
    else match pattern.scottishAgriculturalWagesRulesApply, pattern.irregularOrPartYear with
      | .established, _ => .outsideRule
      | .ruledOut, .established => .established .irregularOrPartYearGreatBritain
      | .ruledOut, .ruledOut => .established .ordinaryGreatBritain
      | _, _ => .needsEvidence .applicableRegime

/-- Ordinary full-year minimum since April 2009, for the covered worker and
    working pattern. Any application of the 28-day cap uses days of that worker. -/
def ordinaryEntitlementWeeks : Rat := (baseLeaveWeeks : Rat) + (additionalLeaveTenths : Rat) / 10

private def accrualShare : Rat := (accrualBasisPoints : Rat) / 10000

/-- Regulation 15B(3)(b), assessed on the last day of the pay period. -/
def accruedHoursForWork (workedMinutes : Nat) : Rat :=
  (workedMinutes : Rat) / 60 * accrualShare

private def average (values : List Nat) : Option Rat :=
  if values.isEmpty then none else some ((values.sum : Rat) / (values.length : Rat))

/-- Regulation 15C. Supply reviewed recent weeks newest first, with `none`
    for any week of sick or statutory leave, and `some 0` for an included week
    without hours. The input must include a full allowable search window or
    enough eligible weeks to complete the reference period. -/
def accruedHoursOnProtectedLeave (completeWeeksEmployed : Nat) (recentMinutes : List (Option Nat))
    (protectedWeeksInPayPeriod : Rat) : Option Rat :=
  let required := min completeWeeksEmployed gbReferenceWeeks
  let horizon := if completeWeeksEmployed < gbReferenceWeeks then completeWeeksEmployed
    else min completeWeeksEmployed gbReferenceHorizon
  let included := ((recentMinutes.take horizon).filterMap id).take required
  if protectedWeeksInPayPeriod < 0 || (recentMinutes.length < horizon && included.length < required) then none
  else (average included).map (fun weeklyMinutes => weeklyMinutes / 60 * accrualShare * protectedWeeksInPayPeriod)

/-- Regulation 15B(4)–(5). The case-specific conversion of the 28-day
    ceiling to hours is evidence about the worker's pattern. The cap applies
    to accrual in the current leave year. Carried leave is accounted for below. -/
def cappedAccrual (rawHours : Rat) (alreadyAccrued : Nat) (capHours : Option Nat) : Option Nat :=
  if rawHours < 0 then none else
  capHours.map (fun cap => min ((rawHours + 1/2).floor.toNat) (cap - alreadyAccrued))

def leaveRemaining (accrued carriedForward taken : Nat) : Nat := accrued + carriedForward - taken

/-- Regulation 16A(2)–(3), (7) and (9). The uplift applies to eligible
    remuneration for work done, using exact pence. This optional method is
    assessed separately from whether the worker can take the accrued leave. -/
def rolledUpWorkPay (leaveScheme : Scheme) (remunerationPence : Nat)
    (paidAtSameTime separatelyIdentifiedInAnyItemisedStatement : Finding) : Assessment Rat :=
  if leaveScheme != .irregularOrPartYearGreatBritain then .outsideRule
  else match paidAtSameTime.and separatelyIdentifiedInAnyItemisedStatement with
    | .established => .established ((remunerationPence : Rat) * accrualShare)
    | .ruledOut => .outsideRule
    | .unverified => .needsEvidence .subjectMatter

/-- Regulation 16A(4)–(6). With the period and pre-leave method established,
    each pay period on protected leave uses the average of prior amounts
    of rolled-up holiday pay, not the hours calculation used for leave. -/
def rolledUpProtectedPay (usedRolledUpBeforeLeave : Finding)
    (reviewedPayPeriodsPence : List Nat) : Assessment Rat :=
  match usedRolledUpBeforeLeave with
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .applicableRegime
  | .established =>
    match average reviewedPayPeriodsPence with
    | none => .needsEvidence .subjectMatter
    | some pay => .established pay

/-- The first day of leave is the relevant calculation date. In the case in
    *Harpur Trust v Brazel* [2022] UKSC 21 [8], [32]–[34], [78], the old method
    takes the latest 12 remunerated weeks and leaves unpaid weeks out. The 2020
    change allows up to 52 paid weeks and a 104-week lookback in Great Britain.
    This function assumes the no-normal-working-hours branch and leaves the
    special fair-representation computation to separate evidence. -/
def gbWeekPay (calculationDay : PlainDate) (completeWeeksEmployed : Nat)
    (recentPayPence : List (Option Nat)) : Option Rat :=
  if (compare calculationDay gbReferenceChanged).isLT then
    let paid := (recentPayPence.filterMap id).take oldReferenceWeeks
    if paid.length == oldReferenceWeeks then average paid else none
  else
    let horizon := min completeWeeksEmployed gbReferenceHorizon
    let required := min completeWeeksEmployed gbReferenceWeeks
    let paid := ((recentPayPence.take horizon).filterMap id).take required
    if paid.length == required || recentPayPence.length ≥ horizon then average paid else none

inductive LeaveEntitlement where
  | greatBritainBasic
  | greatBritainAdditional
  | greatBritainAccrued
  | northernIrelandBasic
  | northernIrelandAdditional
deriving DecidableEq, Repr

structure PayComponent where
  linkedToRequiredContractualTasks : Finding
  professionalOrPersonalStatus : Finding
  regularlyPaidInRelevantPeriod : Finding

/-- Regulation 16(3ZA) in Great Britain and NI regulation 20(3A). The scope
    of the express supplement is tied to the source of the leave. Use 52 weeks
    for the GB regularity input and 12 weeks for its NI counterpart. -/
def normalSupplementApplies (day : PlainDate) (entitlement : LeaveEntitlement) (component : PayComponent) : Finding :=
  if (compare day normalPayAmendmentsFrom).isLT then .ruledOut
  else match entitlement with
    | .greatBritainAdditional | .northernIrelandAdditional => .ruledOut
    | _ => component.linkedToRequiredContractualTasks.or
      (component.professionalOrPersonalStatus.or component.regularlyPaidInRelevantPeriod)

/-- Northern Ireland's express supplement excludes weeks without payable
    remuneration and weeks with any protected leave. The older base-pay rule
    in Article 20 is a separate calculation. For Great Britain, use reg. 16(3ZC)–(3ZG). -/
def supplementWeeklyPence (inNorthernIreland : Bool) (completeWeeksEmployed : Nat)
    (recentEligibleUnaccountedPence : List (Option Nat)) : Option Rat :=
  let referenceWeeks := if inNorthernIreland then niSupplementWeeks else gbReferenceWeeks
  let searchWeeks := if inNorthernIreland then niSupplementHorizon else gbReferenceHorizon
  let required := min completeWeeksEmployed referenceWeeks
  let horizon := if completeWeeksEmployed < referenceWeeks then completeWeeksEmployed
    else min completeWeeksEmployed searchWeeks
  let paid := ((recentEligibleUnaccountedPence.take horizon).filterMap id).take required
  if paid.length == required || recentEligibleUnaccountedPence.length ≥ horizon then average paid else none

/-- The recorded text of NI reg. 20(1) determines which entitlement is paid.
    The receiving reg. 20(3)(e), in the wording inserted on 1 January 2024,
    points to the separate weekly rest entitlement. -/
def niRegulation20PayInScope (entitlingRegulation : Nat) : Bool :=
  entitlingRegulation == niBasicLeaveRegulation || entitlingRegulation == niAdditionalLeaveRegulation

def niPrintedDisapplication (day : PlainDate) (entitlingRegulation : Nat) : Bool :=
  !(compare day normalPayAmendmentsFrom).isLT && entitlingRegulation == niDisapplicationReference

theorem niHolidayPayDisapplicationReferenceFallsOutsideThePayRule (day : PlainDate) (ref : Nat) :
    niPrintedDisapplication day ref = true → niRegulation20PayInScope ref = false := by
  intro printed
  have referenceMatches : (ref == niDisapplicationReference) = true := (Bool.and_eq_true_iff.mp printed).2
  have eq : ref = niDisapplicationReference := beq_iff_eq.mp referenceMatches
  subst ref
  decide +kernel

inductive RecordSubject where
  | basicLeave | additionalLeave | accruedLeave | holidayPay
  | ordinaryTerminationPay | ordinaryOvertakenOnTermination | accruedTerminationPay
deriving DecidableEq, Repr

/-- Regulation 16B(1)–(2) takes effect on 6 April 2026. Assess a record
    made under the duty, using the provision concerned and evidence of adequacy.
    The format follows the employer's reasonable choice under paragraph (2). -/
def recordSubjects : List RecordSubject :=
  [.basicLeave, .additionalLeave, .accruedLeave, .holidayPay, .ordinaryTerminationPay,
   .ordinaryOvertakenOnTermination, .accruedTerminationPay]

def retentionAnniversary (madeOn : PlainDate) : Option PlainDate :=
  if (compare madeOn recordsDutyFrom).isLT then none
  else some (madeOn.addYearsClip (Year.Offset.ofInt (Int.ofNat retainYears)))

private def partYear : WorkingPattern := ⟨.ruledOut, .established, .established, .ruledOut⟩
private def march31 : PlainDate := ⟨2024, 3, 31, by decide +kernel⟩

theorem leaveYearSwitchAndTerritorialScope :
    scheme false march31 .established partYear = .established .ordinaryGreatBritain ∧
    scheme false (march31.addDays 1) .established partYear = .established .irregularOrPartYearGreatBritain ∧
    scheme true (march31.addDays 1) .established partYear = .established .ordinaryNorthernIreland ∧
    ordinaryEntitlementWeeks = 28/5 := by
  decide +kernel

theorem harpurCalendarWeekCalculation (recent : List (Option Nat))
    (paidWeeks : ((recent.filterMap id).take oldReferenceWeeks).length = 12)
    (reportedPay : ((recent.filterMap id).take oldReferenceWeeks).sum = 441025) :
    gbWeekPay ⟨2013, 4, 1, by decide +kernel⟩ 100 recent = some ((441025 : Rat) / 12) := by
  have dateBeforeChange : (compare (⟨2013, 4, 1, by decide +kernel⟩ : PlainDate) gbReferenceChanged).isLT = true := by
    decide +kernel
  have countMatches : (12 == oldReferenceWeeks) = true := by decide +kernel
  have hasPay : ((recent.filterMap id).take oldReferenceWeeks).isEmpty = false := by
    cases h : (recent.filterMap id).take oldReferenceWeeks with
    | nil => simp [h] at paidWeeks
    | cons _ _ => rfl
  simp only [gbWeekPay, dateBeforeChange, if_true, paidWeeks, countMatches, average, hasPay,
    Bool.false_eq_true, if_false, reportedPay]
  decide +kernel

theorem exactAccrualRoundingAndCap :
    cappedAccrual (accruedHoursForWork 248) 0 (some 200) = some 0 ∧
    cappedAccrual (accruedHoursForWork 249) 0 (some 200) = some 1 ∧
    cappedAccrual (1/2) 199 (some 200) = some 1 ∧
    cappedAccrual (accruedHoursForWork 6000) 199 (some 200) = some 1 ∧
    leaveRemaining 200 12 140 = 72 := by
  decide +kernel

theorem zeroHoursWeekDiffersFromProtectedLeave :
    accruedHoursOnProtectedLeave 3 [some 2400, none, some 0] 2 = some (1207/250) ∧
    accruedHoursOnProtectedLeave 3 [some 2400, none] 2 = none := by
  decide +kernel

theorem holidayPayMethodsAndRecordDate :
    rolledUpWorkPay .irregularOrPartYearGreatBritain 10000 .established .established = .established 1207 ∧
    rolledUpWorkPay .ordinaryGreatBritain 10000 .established .established = .outsideRule ∧
    rolledUpProtectedPay .established [1000, 1200, 0] = .established (2200/3) ∧
    retentionAnniversary (recordsDutyFrom.addDays (-1)) = none ∧
    retentionAnniversary recordsDutyFrom = some ⟨2032, 4, 6, by decide +kernel⟩ := by
  decide +kernel

end UKLaw.AnnualLeave
