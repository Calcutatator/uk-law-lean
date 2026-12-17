import UKLaw.Interpretation.ProvisionLifecycle
import UKLaw.Interpretation.Periods

/-! Finance (No. 2) Act 2023. Historical commencement at an address, distinct
    from the tax treatment of a transaction or accounting period. -/
namespace UKLaw.Legislation.FinanceFollowup2023

open Std.Time UKLaw.Interpretation.Periods UKLaw.Interpretation.ProvisionLifecycle

def assent : PlainDate := ⟨2023, 7, 11, by decide⟩
def alcohol : PlainDate := ⟨2023, 8, 1, by decide⟩
def approvals : PlainDate := ⟨2025, 2, 1, by decide⟩
def march : PlainDate := ⟨2023, 3, 15, by decide⟩
def periodBoundary : PlainDate := ⟨2023, 12, 31, by decide⟩

inductive Subject
  | sectionNo (sectionNumber subsection : Nat)
  | scheduleNo (scheduleNumber paragraph : Nat)
  | added2024 | added2025 | added2026
deriving DecidableEq, Repr

inductive Rule
  | defaultDay | earlierInstruction | vatInterest | alcoholChapter
  | firstRemainder | secondRemainder | trade | safeguards | hgv
  | later2024 | later2025 | later2026 | hold
deriving DecidableEq, Repr

/-- Domain restricted to enacted labels. 0 denotes the parent when grouping.
  Apply the Part 2 powers exception conservatively. Section 89 is mixed.
  The clock for a named amendment cannot backdate the entire source section. -/
def rule : Subject → Rule
  | .sectionNo n j =>
    if n = 0 ∨ n > 354 then .hold
    else if n = 334 then .vatInterest
    else if 117 ≤ n ∧ n ≤ 120 then .alcoholChapter
    else if n = 74 ∨ (82 ≤ n ∧ n ≤ 85) ∨ n = 89 ∨ n = 110 ∨ n = 111 then .secondRemainder
    else if 44 ≤ n ∧ n ≤ 116 then .firstRemainder
    else if (n = 30 ∧ j ≤ 1) ∨ (n = 36 ∧ (j = 0 ∨ j = 5)) ∨
            (n = 319 ∧ j ≤ 4) ∨ (n = 320 ∧ j ≤ 2) ∨ n = 335 ∨ n = 336 ∨
            (n = 348 ∧ j ≤ 2) ∨ n = 352 then .earlierInstruction
    else .defaultDay
  | .scheduleNo n p =>
    if n = 0 ∨ n > 24 ∨ (n = 13 ∧ p > 33) then .hold
    else if 6 ≤ n ∧ n ≤ 12 then .firstRemainder
    else if n = 13 then if p = 0 ∨ p ≥ 21 then .secondRemainder else .firstRemainder
    else if n = 19 then .trade
    else if n = 20 then .safeguards
    else if n = 22 then .hgv
    else if n = 21 ∨ (n = 4 ∧ (p = 0 ∨ p = 8 ∨ p = 9 ∨ p = 11 ∨ p = 14)) then .earlierInstruction
    else .defaultDay
  | .added2024 => .later2024
  | .added2025 => .later2025
  | .added2026 => .later2026

def start : Rule → StartReading
  | .defaultDay | .alcoholChapter => .wholeStarted assent
  | .vatInterest => .wholeStarted march
  | .earlierInstruction => .fullyStartedBy assent
  | .firstRemainder | .hgv => .fullyStartedBy alcohol
  | .secondRemainder => .fullyStartedBy approvals
  | .trade => .fullyStartedBy ⟨2023, 8, 25, by decide⟩
  | .safeguards => .fullyStartedBy ⟨2024, 5, 13, by decide⟩
  | .later2024 => .fullyStartedBy ⟨2024, 2, 22, by decide⟩
  | .later2025 => .fullyStartedBy ⟨2025, 3, 20, by decide⟩
  | .later2026 => .fullyStartedBy ⟨2026, 3, 18, by decide⟩
  | .hold => .noWholeAuthorityLocated

theorem historicalOnly (day : PlainDate) (r : Rule) (ok : r ≠ .hold) :
    readOrdinary day (start r) none true = .laterEffectNeedsReview := by
  cases r <;> first | rfl | contradiction

/-- Sections 264 and 278 as enacted, before changes or elections. -/
def accountingPeriodCovered (begins : PlainDate) : Bool := compare begins periodBoundary != .lt

namespace Filing

/- Schedule 14 para.13(8)–(11), as amended by FA 2025 Sch.4 para.52(3),
   applying to accounting periods under para.72(1)(e). The kind of return,
   registered group, obligation and accounting period must first be established. -/
inductive Document
  | selfAssessment (firstRegisteredPeriod : Finding)
  | belowThresholdNotification

def earliest : PlainDate := ⟨2026, 6, 30, by decide⟩

def applyMinimum (ordinary : PlainDate) : PlainDate :=
  if compare ordinary earliest == .lt then earliest else ordinary

theorem strictlyEarlierAdjusted (ordinary : PlainDate) (h : compare ordinary earliest = .lt) :
    applyMinimum ordinary = earliest := by simp [applyMinimum, h]

theorem otherwiseUnchanged (ordinary : PlainDate) (h : compare ordinary earliest ≠ .lt) :
    applyMinimum ordinary = ordinary := by simp [applyMinimum, h]

def deadline (begins ends : PlainDate) (covered : Finding) (kind : Document) : Option PlainDate :=
  if covered != .established || !accountingPeriodCovered begins || compare ends begins == .lt then none
  else
    let months := match kind with
      | .selfAssessment .established => some 18
      | .selfAssessment .unverified => none
      | .selfAssessment .ruledOut | .belowThresholdNotification => some 15
    months.map fun n => applyMinimum (lastDayBeginningWith (ends.addDays 1) n)

end Filing

/-- SI 2023/918 reg. 3 only. The caller establishes whether the investigation
    is one of the two kinds initiated by the Trade Remedies Authority. -/
def savedInvestigation (listed : Finding) (initiated : PlainDate) : Finding :=
  if compare initiated (⟨2023, 8, 25, by decide⟩ : PlainDate) == .lt then listed else .ruledOut

/-- SI 2025/96 reg. 3. A deemed approval remains subject to applicable old terms. -/
def deemedApproval (listedStatusImmediatelyBefore needsApprovalAtChange : Finding) : Finding :=
  listedStatusImmediatelyBefore.and needsApprovalAtChange

/-- SI 2023/884 reg.10. Only the transitional rule, subject to prior
    chargeability for a listed relevant duty. -/
inductive Transition
  | outside | unverified | chargedAt (day : PlainDate) | producedAndChargedOnAugustFirst
deriving DecidableEq, Repr

def transition (oldCharge discount : Finding) (point : PlainDate) : Transition :=
  if compare point alcohol == .lt || oldCharge == .ruledOut then .outside
  else if oldCharge == .unverified then .unverified
  else match discount with
    | .unverified => .unverified
    | .established => .producedAndChargedOnAugustFirst
    | .ruledOut => .chargedAt point

/-- Section 48 charges duty, without itself granting a regulation power.
    SI 2023/884 reg. 2(1)(a),(k) starts the rate and wine provisions together. -/
def lastWineDay : PlainDate := lastDayBeginningWith alcohol 18

/-- s.115 only. Input in hundredths of one percentage point. An answer of
    ruledOut does not determine the ordinary strength or rate. -/
def wineDeeming (day : PlainDate) (wine : Finding) (strength : Nat) : Finding :=
  if compare day alcohol == .lt || compare day lastWineDay == .gt ||
     strength < 1150 || strength > 1450 then .ruledOut else wine

def deemedStrength (day : PlainDate) (wine : Finding) (strength : Nat) : Option Nat :=
  if wineDeeming day wine strength == .established then some 1250 else none

theorem noDeemingAfterExpiry (d : PlainDate) (w : Finding) (v : Nat)
    (late : compare d lastWineDay = .gt) : deemedStrength d w v = none := by
  simp [deemedStrength, wineDeeming, late]

namespace Levy

/-! Section 279, with section 1 of the Taxation (Energy and Vehicles) Act
    2026. A restricted arithmetic model in whole MWh and pence. The particular
    undertaking, qualifying period, generation, costs, attributed receipts,
    benchmark allocations and any other adjustments must be settled first. -/

def change : PlainDate := ⟨2026, 7, 1, by decide⟩
def passed2026 : PlainDate := ⟨2026, 7, 15, by decide⟩

structure Period where
  first : PlainDate
  last : PlainDate
  fullYear : Bool
deriving DecidableEq, Repr

def Period.days (p : Period) : Nat := (p.last.toEpochDay.val - p.first.toEpochDay.val + 1).toNat

def Period.before (p : Period) : Nat :=
  min p.days (change.toEpochDay.val - p.first.toEpochDay.val).toNat

def Period.after (p : Period) : Nat := p.days - p.before

theorem dayPartition (p : Period) : p.before + p.after = p.days := by
  unfold Period.after Period.before
  omega

/-- The factor 365 is fixed by s.279(4),(6). A full leap year uses the full
    yearly amounts. Its rate split still uses the actual number of days. -/
def Period.factor (p : Period) : Nat := if p.fullYear then 365 else p.days

def Period.admissible (p : Period) : Bool :=
  decide (0 < p.days ∧ p.days ≤ 366) &&
  (if p.fullYear then decide (365 ≤ p.days) else decide (p.days ≤ 365)) &&
  compare p.first (⟨2023,1,1,by decide⟩ : PlainDate) != .lt &&
  compare p.last (⟨2028,3,31,by decide⟩ : PlainDate) != .gt

/-- s.281(4)–(7) takes each financial year's assigned generation separately.
    The benchmark for financial years ending 2023 and 2024 is 7,500 pence.
    Later, the applicable indexed and rounded amounts are external inputs. -/
structure Allocation where
  mwh : Nat
  benchmarkPence : Nat
deriving DecidableEq, Repr

structure Inputs where
  period : Period
  allocated : List Allocation
  receiptsPence : Nat
  costsPence : Nat
  scopeAndAttribution : Finding
deriving DecidableEq, Repr

def generation (x : Inputs) : Nat := (x.allocated.map (·.mwh)).sum

def benchmarkTotal (x : Inputs) : Nat := (x.allocated.map (fun a => a.mwh * a.benchmarkPence)).sum

def qualifies (x : Inputs) : Bool := decide (50000 * x.period.factor < generation x * 365)

/-- 365 times the exceptional amount. Natural subtraction implements each
    zero floor in steps 3–6. £10 million is one billion pence. -/
def scaledExcess (x : Inputs) : Nat :=
  (x.receiptsPence - benchmarkTotal x - x.costsPence) * 365 - 1000000000 * x.period.factor

theorem costsExhaustReceipts (x : Inputs) (h : x.receiptsPence ≤ benchmarkTotal x + x.costsPence) :
    scaledExcess x = 0 := by
  have z : x.receiptsPence - benchmarkTotal x - x.costsPence = 0 := by omega
  simp [scaledExcess, z]

/-- Exact, unreduced fraction of a penny. No payment rounding convention. -/
structure Charge where
  numerator : Nat
  denominator : Nat
deriving DecidableEq, Repr

def rateWeight (p : Period) := 45 * p.before + 55 * p.after

theorem rateBounds (p : Period) :
    45 * p.days ≤ rateWeight p ∧ rateWeight p ≤ 55 * p.days := by
  have := dayPartition p
  unfold rateWeight
  omega

def assess (x : Inputs) : Option Charge :=
  if x.scopeAndAttribution != .established || !x.period.admissible ||
     x.allocated.isEmpty || x.allocated.length > 2 then none
  else some ⟨if qualifies x then scaledExcess x * rateWeight x.period else 0,
    365 * 100 * x.period.days⟩

theorem unknownReserved (x : Inputs) (h : x.scopeAndAttribution = .unverified) :
    assess x = none := by simp [assess, h]

theorem thresholdIsStrict (x : Inputs) (h : generation x * 365 = 50000 * x.period.factor) :
    qualifies x = false := by simp [qualifies, h]

theorem denominatorPositive (x : Inputs) (c : Charge) (h : assess x = some c) :
    0 < c.denominator := by
  unfold assess at h
  split at h
  · contradiction
  · rename_i ok
    simp only [Option.some.injEq] at h
    subst c
    have d : 0 < x.period.days := by
      by_cases eq : x.period.days = 0
      · simp [Period.admissible, eq] at ok
      · omega
    change 0 < 365 * 100 * x.period.days
    omega

/-- 2026 s.1(5)–(6). For a straddling company with the specified instalments,
    the adjustment to the first later instalment is the aggregate difference.
    The figures with and without the restriction are independent inputs. -/
def adjustment (conditions : Finding) (restricted unrestricted : Nat) : Option Nat :=
  if conditions == .established && restricted ≤ unrestricted then some (unrestricted - restricted)
  else none

end Levy
end UKLaw.Legislation.FinanceFollowup2023
