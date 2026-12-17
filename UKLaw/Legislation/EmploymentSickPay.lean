import Init.Data.Rat
import UKLaw.Interpretation.CommencementClock
import UKLaw.Legislation.EmploymentSickPaySources

namespace UKLaw.EmploymentSickPay

open Std.Time EmploymentSickPaySources

private def before (day cutoff : PlainDate) : Bool := (compare day cutoff).isLT

private def observed (condition : Bool) : Finding :=
  if condition then .established else .ruledOut

private def absent : Finding → Finding
  | .established => .ruledOut
  | .ruledOut => .established
  | .unverified => .unverified

/-- Sections 10 to 13 of the Employment Rights Act 2025, appointed by S.I. 2026/373 reg. 2.
    The rules below concern a statutory employee and the employment in question in Great
    Britain or Northern Ireland. The 1992 Acts supply the remaining conditions for payment. -/
def usesNewEligibility (day : PlainDate) : Bool := !before day sickPayChangeDay

def minimumConsecutiveIncapacityDays (day : PlainDate) : Nat :=
  if usesNewEligibility day then 1 else 4

/-- The gap consists of days strictly between established periods of incapacity. Any
    regulations displacing the statutory interval need separate evidence. -/
def statutoryLink (earlierEnd laterStart : PlainDate) : Bool :=
  before earlierEnd laterStart &&
    !before (earlierEnd.addDays (Day.Offset.ofNat (7 * statutoryLinkWeeks + 1))) laterStart

def upratingInstant : CivilInstant :=
  ⟨sickPayChangeDay, ⟨upratingHour * 3600 + upratingMinute * 60, by decide +kernel⟩⟩

/-- The ordinary weekly formula in the checked editions, in exact pence. This describes
    the rate provision at an instant. Entitlement and payroll rounding require other rules. -/
def ordinaryWeeklyRate (atTime : CivilInstant) (earningsPence : Rat) : Rat :=
  if before atTime.day sickPayChangeDay then priorWeeklyRatePence
  else
    let cap := if (compare atTime upratingInstant).isLT then priorWeeklyRatePence else upratedWeeklyCapPence
    min (cap : Rat) (earningsPence * (earningsPercentage : Rat) / 100)

/-- Section 157(3) (GB) and section 153(3) (NI). The divisor is the number of qualifying
    days for this employment in the week beginning on Sunday. -/
def dailyRate (weeklyPence : Rat) (qualifyingDaysInWeek : Nat) : Option Rat :=
  if 0 < qualifyingDaysInWeek && qualifyingDaysInWeek ≤ 7
  then some (weeklyPence / (qualifyingDaysInWeek : Rat))
  else none

/-- Facts for applying the former section 155(1) (GB) or section 151(1) (NI). For a
    hypothetical post-change day, reconstruct these facts with section 10 or 12 withheld.
    The counterfactual preserves the separate changes made by sections 11 and 13. -/
structure WaitingDayFacts where
  withinPeriodOfEntitlement : Finding
  qualifyingDay : Finding
  earlierQualifyingDaysInThatEntitlement : Option Nat

def wasWaitingDay (facts : WaitingDayFacts) : Finding :=
  let firstThree := match facts.earlierQualifyingDaysInThatEntitlement with
    | none => .unverified
    | some count => observed (count < 3)
  (facts.withinPeriodOfEntitlement.and facts.qualifyingDay).and firstThree

structure WaitingTransitionDay where
  day : PlainDate
  incapacityUnderContract : Finding
  qualifyingUnderNewLaw : Finding
  waitingUnderRetainedLaw : WaitingDayFacts

private def consecutiveFrom (previous : PlainDate) : List WaitingTransitionDay → Bool
  | [] => true
  | next :: rest => (previous.addDays 1 == next.day) && consecutiveFrom next.day rest

private def actualWaitingBeforeChange (record : WaitingTransitionDay) : Finding :=
  if before record.day sickPayChangeDay then
    record.incapacityUnderContract.and (wasWaitingDay record.waitingUnderRetainedLaw)
  else .ruledOut

private def hypotheticalWaitingAfterChange (record : WaitingTransitionDay) : Finding :=
  if usesNewEligibility record.day then
    (record.incapacityUnderContract.and record.qualifyingUnderNewLaw).and (wasWaitingDay record.waitingUnderRetainedLaw)
  else .ruledOut

private def includesOneOrTwoWaitingDays (period : List WaitingTransitionDay) : Finding :=
  let evidence := period.map actualWaitingBeforeChange
  let confirmed := (evidence.filter (· == .established)).length
  let possible := (evidence.filter (· != .ruledOut)).length
  if possible == 0 || 2 < confirmed then .ruledOut
  else if confirmed > 0 && possible ≤ 2 then .established
  else .unverified

/-- S.I. 2026/373 regulation 3. The period is the supplied consecutive interval for an
    employee serving waiting days before the change. The after-change limb tests the
    hypothetical waiting day separately from the actual new-law qualifying day. -/
def waitingTransitionApplies : List WaitingTransitionDay → Finding
  | first :: second :: rest =>
    if consecutiveFrom first.day (second :: rest) then
      let period := first :: second :: rest
      let includesNewDay := (period.map hypotheticalWaitingAfterChange).foldl Finding.or .ruledOut
      (includesOneOrTwoWaitingDays period).and includesNewDay
    else .ruledOut
  | _ => .ruledOut

def waitingTransitionEligibility (period : List WaitingTransitionDay) (day : PlainDate)
    (otherPaymentConditions : Finding) : Finding :=
  if before day sickPayChangeDay then .ruledOut
  else match period.find? (·.day == day) with
    | none => .ruledOut
    | some record => ((waitingTransitionApplies period).and record.qualifyingUnderNewLaw).and otherPaymentConditions

/-- Regulation 3(4) changes the critical date used by regulation 19 of the 1982
    Regulations for the qualifying period. -/
def waitingTransitionCriticalDate (period : List WaitingTransitionDay) : Assessment PlainDate :=
  match waitingTransitionApplies period, period.head? with
  | .established, some first => .established first.day
  | .unverified, _ => .needsEvidence .transitionalRegulations
  | _, _ => .outsideRule

structure ProtectionFacts where
  entitlementBegan : PlainDate
  entitlementContinuedToChange : Finding
  qualifyingDayPayableBeforeChange : Finding
  normalWeeklyPenceUnderOldRules : Rat
  inSubsequentLinkedIncapacityAfterOriginalSpellEnded : Finding

/-- Regulation 4. A linked later period is excluded when the original spell ends on or
    after the change and the statutory linking rule applies. A qualifying earlier payment
    is evidence of payability in the entitlement period, which need not have been paid yet. -/
def protectionApplies (facts : ProtectionFacts) (day : PlainDate) (payableUnderPart11 : Finding) : Finding :=
  let inBand := (priorLowerEarningsLimitPence : Rat) ≤ facts.normalWeeklyPenceUnderOldRules &&
    facts.normalWeeklyPenceUnderOldRules ≤ (protectedMaximumEarningsPence : Rat)
  let onRelevantDays := before facts.entitlementBegan sickPayChangeDay && usesNewEligibility day
  let continuation := facts.entitlementContinuedToChange.and facts.qualifyingDayPayableBeforeChange
  let withinProtection := (observed (inBand && onRelevantDays)).and (absent facts.inSubsequentLinkedIncapacityAfterOriginalSpellEnded)
  (withinProtection.and continuation).and payableUnderPart11

def weeklyRateWithProtection (atTime : CivilInstant) (earningsPence : Rat) (facts : ProtectionFacts)
    (payableUnderPart11 : Finding) : Assessment Rat :=
  match protectionApplies facts atTime.day payableUnderPart11 with
  | .established => .established protectedWeeklyRatePence
  | .ruledOut => .established (ordinaryWeeklyRate atTime earningsPence)
  | .unverified => .needsEvidence .transitionalRegulations

structure BelowLimitFacts where
  incapacityBegan : PlainDate
  firstIncapacityOnOrAfterChange : PlainDate
  sameOrStatutorilyLinkedPeriodContinues : Finding
  normalWeeklyPenceUnderOldRules : Rat
  anotherPriorSchedule11Bar : Finding
  incapacitatedInSamePeriod : PlainDate → Finding
  schedule11BarOnFirstNewDay : Finding

structure DeemedEntitlement where
  starts : PlainDate
  criticalDate : PlainDate
deriving DecidableEq, Repr

/-- Regulations 5(5) and 6(5). Every calendar day through the last old-law day has
    to be an incapacity day in the same period for the exclusion to operate. -/
def continuousAbsenceExclusion (facts : BelowLimitFacts) : Finding :=
  if before continuousAbsenceCutoff facts.incapacityBegan then .ruledOut
  else
    let numberOfDays := (lastOldSickPayDay.toEpochDay.val - continuousAbsenceCutoff.toEpochDay.val).toNat + 1
    (List.range numberOfDays).foldl (fun status offset =>
      status.and (facts.incapacitatedInSamePeriod (continuousAbsenceCutoff.addDays (Day.Offset.ofNat offset)))) .established

/-- Regulations 5 and 6 give the same rule for their respective 1992 Acts. The transition
    creates a period of entitlement and leaves payment to the remaining Part 11 conditions. -/
def deemedEntitlement (facts : BelowLimitFacts) : Assessment DeemedEntitlement :=
  let earningsOnly := (observed (facts.normalWeeklyPenceUnderOldRules < (priorLowerEarningsLimitPence : Rat))).and
    (absent facts.anotherPriorSchedule11Bar)
  let straddles := (observed (before facts.incapacityBegan sickPayChangeDay &&
    usesNewEligibility facts.firstIncapacityOnOrAfterChange)).and facts.sameOrStatutorilyLinkedPeriodContinues
  let excluded := (continuousAbsenceExclusion facts).or facts.schedule11BarOnFirstNewDay
  match (earningsOnly.and straddles).and (absent excluded) with
  | .established => .established ⟨facts.firstIncapacityOnOrAfterChange, facts.incapacityBegan⟩
  | .ruledOut => .outsideRule
  | .unverified => .needsEvidence .transitionalRegulations

theorem ordinaryRateAndUpratingHaveDifferentStarts :
    minimumConsecutiveIncapacityDays lastOldSickPayDay = 4 ∧
    minimumConsecutiveIncapacityDays sickPayChangeDay = 1 ∧
    Interpretation.CommencementClock.secondsAfterStartOfDay .hours24 upratingHour upratingMinute = some 60 ∧
    ordinaryWeeklyRate ⟨sickPayChangeDay, 59⟩ 20000 = 11875 ∧
    ordinaryWeeklyRate upratingInstant 20000 = 12325 ∧ ordinaryWeeklyRate upratingInstant 15000 = 12000 := by
  decide +kernel

theorem linkingCountsOnlyTheInterveningDays :
    statutoryLink lastOldSickPayDay (lastOldSickPayDay.addDays 57) = true ∧
    statutoryLink lastOldSickPayDay (lastOldSickPayDay.addDays 58) = false := by
  decide +kernel

private def exampleTransition : List WaitingTransitionDay :=
  [⟨lastOldSickPayDay, .established, .established, ⟨.established, .established, some 0⟩⟩,
   ⟨sickPayChangeDay, .established, .established, ⟨.established, .established, some 1⟩⟩]

theorem waitingOverrideDependsOnTheRetainedLaw :
    waitingTransitionCriticalDate exampleTransition = .established lastOldSickPayDay ∧
    waitingTransitionEligibility exampleTransition lastOldSickPayDay .established = .ruledOut ∧
    waitingTransitionEligibility exampleTransition sickPayChangeDay .established = .established ∧
    waitingTransitionApplies (exampleTransition.map fun row =>
      if row.day == sickPayChangeDay then
        let basis := { row.waitingUnderRetainedLaw with earlierQualifyingDaysInThatEntitlement := some 3 }
        { row with waitingUnderRetainedLaw := basis }
      else row) = .ruledOut ∧
    wasWaitingDay ⟨.established, .established, some 3⟩ = .ruledOut ∧
    wasWaitingDay ⟨.established, .established, none⟩ = .unverified := by
  decide +kernel

private def exampleProtection : ProtectionFacts :=
  ⟨lastOldSickPayDay, .established, .established, 15405, .ruledOut⟩

theorem protectionIncludesTheUpperPennyAndExcludesTheLaterSpell :
    protectionApplies exampleProtection sickPayChangeDay .established = .established ∧
    protectionApplies { exampleProtection with normalWeeklyPenceUnderOldRules := 15406 } sickPayChangeDay .established = .ruledOut ∧
    protectionApplies { exampleProtection with inSubsequentLinkedIncapacityAfterOriginalSpellEnded := .established }
      (sickPayChangeDay.addDays 10) .established = .ruledOut ∧
    weeklyRateWithProtection upratingInstant 15405 exampleProtection .established = .established 12325 ∧
    ordinaryWeeklyRate upratingInstant 15405 = 12324 := by
  decide +kernel

private def continuousCase : BelowLimitFacts :=
  ⟨continuousAbsenceCutoff, sickPayChangeDay, .established, 12499, .ruledOut, fun _ => .established, .ruledOut⟩

theorem continuousIncapacityAndTheNewDisqualificationAreIndependent :
    deemedEntitlement continuousCase = .outsideRule ∧
    deemedEntitlement { continuousCase with incapacityBegan := continuousAbsenceCutoff.addDays 1 } =
      .established ⟨sickPayChangeDay, continuousAbsenceCutoff.addDays 1⟩ ∧
    deemedEntitlement { continuousCase with
        incapacitatedInSamePeriod := fun day => if day == lastOldSickPayDay then .ruledOut else .established } =
      .established ⟨sickPayChangeDay, continuousAbsenceCutoff⟩ ∧
    deemedEntitlement { continuousCase with
        incapacityBegan := continuousAbsenceCutoff.addDays 1, schedule11BarOnFirstNewDay := .established } = .outsideRule := by
  decide +kernel

end UKLaw.EmploymentSickPay
