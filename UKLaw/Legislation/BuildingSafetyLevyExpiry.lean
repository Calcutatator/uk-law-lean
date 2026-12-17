import UKLaw.Interpretation.Scotland
import UKLaw.Legislation.ScottishExpirySources

namespace UKLaw.Legislation.BuildingSafetyLevyExpiry

open Std.Time ScottishExpirySources

def finalProvisionsStart : PlainDate := levyAssent.addDays 1

/-- The first appointment expressly starts section 9 and the two
    financial-year subsections in section 10. -/
def rateMakingPowerStart : PlainDate := levyFirstOrder
def financialYearRulesStart : PlainDate := levyFirstOrder

structure ChargingEvidence where
  chargingSectionStarted : Finding
  calculationRuleStarted : Finding
  applicableRateProvided : Finding

def chargingRuleReady (evidence : ChargingEvidence) : Finding :=
  (evidence.chargingSectionStarted.and evidence.calculationRuleStarted).and evidence.applicableRateProvided

/-- Section 53 counts from the legally applicable commencement of that
    section. The term ends at the start of the corresponding anniversary.
    A missing corresponding date needs a separate calendar interpretation. -/
def initialExpiry (section53Start : Option PlainDate) : Option PlainDate := do
  let start ← section53Start
  let anniversary := start.addYearsClip (Year.Offset.ofNat levyTermYears)
  if anniversary.day == start.day then some anniversary else none

structure Extension where
  inForceOn : PlainDate
  substitutedExpiryDay : PlainDate
  effectiveUnderSection53 : Finding
  affirmativeProcedureSatisfied : Finding
  reasonsLaidWithDraft : Finding

/-- An established continuous extension is in force before the prior term
    ends and gives a later ending. Different questions about the validity
    of the instrument remain evidence for the effective-extension input. -/
def Extension.extendsContinuously (extension : Extension) (oldExpiry : PlainDate) : Finding :=
  if compare extension.inForceOn oldExpiry != .lt || compare extension.substitutedExpiryDay oldExpiry != .gt then
    .ruledOut
  else (extension.effectiveUnderSection53.and extension.affirmativeProcedureSatisfied).and extension.reasonsLaidWithDraft

inductive ExpiryReading where
  | clockNeedsCommencement
  | calendarBoundaryNeedsReview
  | extensionNeedsReview
  | expiry (firstDayAfterTerm : PlainDate)
deriving DecidableEq, Repr

/-- Extensions are supplied in the order they came into force. This reads
    the reviewed chain of regulations and the original calendar rule. -/
def expiryUnderReviewedInstruments (section53Start : Option PlainDate) (extensions : List Extension) : ExpiryReading :=
  match section53Start, initialExpiry section53Start with
  | none, _ => .clockNeedsCommencement
  | some _, none => .calendarBoundaryNeedsReview
  | some start, some expires =>
    let result := extensions.foldl (fun state extension => do
      let (earliest, previousExpiry) ← state
      if compare extension.inForceOn earliest != .lt && extension.extendsContinuously previousExpiry == .established
      then some (extension.inForceOn, extension.substitutedExpiryDay)
      else none) (some (start, expires))
    match result with
    | none => .extensionNeedsReview
    | some (_, ending) => .expiry ending

/-- Interpretation and Legislative Reform (Scotland) Act 2010 section 18
    applies sections 15 to 17 at the established expiry of a temporary Act. -/
def savingAtExpiry (expiry : ExpiryReading) (asOf : CivilInstant)
    (expressContrary contextOtherwise : Finding) (matter : Interpretation.Scotland.SavingSubject) :
    Assessment Interpretation.Scotland.SavingEffect :=
  match expiry with
  | .expiry day => Interpretation.Scotland.savings .established expressContrary contextOtherwise
      .expiryOfTemporaryScottishAct (.beginningOfDay day) asOf matter
  | _ => .needsEvidence .endingDate

private def exampleTrigger : PlainDate := ⟨2029, 4, 1, by decide +kernel⟩
private def exampleOriginalExpiry : PlainDate := ⟨2044, 4, 1, by decide +kernel⟩
private def exampleExtendedExpiry : PlainDate := ⟨2047, 4, 1, by decide +kernel⟩
private def exampleExtension : Extension :=
  ⟨exampleOriginalExpiry.addDays (-1), exampleExtendedExpiry, .established, .established, .established⟩

theorem appointmentOfPowerDoesNotSupplyLevyOrExpiryDate :
    finalProvisionsStart = ⟨2026, 5, 14, by decide +kernel⟩ ∧
    rateMakingPowerStart = ⟨2026, 12, 1, by decide +kernel⟩ ∧
    expiryUnderReviewedInstruments none [] = .clockNeedsCommencement ∧
    chargingRuleReady ⟨.unverified, .unverified, .established⟩ = .unverified := by
  decide +kernel

theorem extensionNeedsApprovalAndAContinuousPeriod :
    expiryUnderReviewedInstruments (some exampleTrigger) [] = .expiry exampleOriginalExpiry ∧
    expiryUnderReviewedInstruments (some exampleTrigger) [exampleExtension] = .expiry exampleExtendedExpiry ∧
    expiryUnderReviewedInstruments (some exampleTrigger)
      [{ exampleExtension with reasonsLaidWithDraft := .unverified }] = .extensionNeedsReview ∧
    expiryUnderReviewedInstruments (some exampleTrigger)
      [{ exampleExtension with inForceOn := exampleOriginalExpiry }] = .extensionNeedsReview := by
  decide +kernel

theorem accrualBeforeExpiryCanBeSaved :
    savingAtExpiry (.expiry exampleOriginalExpiry) (.beginningOfDay exampleOriginalExpiry) .ruledOut .ruledOut
      (.existingRight .liability (some (.beginningOfDay (exampleOriginalExpiry.addDays (-1))))) =
        .established .existingRightStatusOrCapacityUnaffected ∧
    savingAtExpiry (.expiry exampleOriginalExpiry) (.beginningOfDay exampleOriginalExpiry) .ruledOut .ruledOut
      (.existingRight .liability (some (.beginningOfDay exampleOriginalExpiry))) = .outsideRule := by
  decide +kernel

end UKLaw.Legislation.BuildingSafetyLevyExpiry
