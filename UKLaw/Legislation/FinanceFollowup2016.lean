import UKLaw.Interpretation.ProvisionLifecycle

/-! Finance Act 2016, c.24. Historical commencement at the address of the
source provision. The transaction dates governed by its instructions can differ. -/
namespace UKLaw.Legislation.FinanceFollowup2016

open Std.Time UKLaw.Interpretation.ProvisionLifecycle

def assent : PlainDate := ⟨2016, 9, 15, by decide⟩

inductive Subject
  | sectionNo (sectionNumber subsection : Nat)
  | scheduleNo (scheduleNumber paragraph : Nat)
  | serialTax | offshore | pensionChanges | incompleteAppointment
deriving DecidableEq, Repr

inductive Rule
  | defaultDay | earlierAmendment | scottishRates | pensions | levyErrors | vehicle
  | nextDay | oil | facilitation | facilitationAll | amendments | assetPenalty | stagedPenalty
  | offences | gifts | tobacco | tobaccoMixed | simplification | serialChanges
  | offshoreChanges | pensionRegulations | hold
deriving DecidableEq, Repr

/-- Only use on the checked inventory. A zero subordinate number represents
a parent. Sections with unnumbered lettered limbs have no special timing.
A date for amendments alone is treated as an upper bound on the source. -/
def rule : Subject → Rule
  | .sectionNo n j =>
    if n = 0 ∨ n > 191 ∨ (n = 144 ∧ (j = 0 ∨ j = 2)) then .hold
    else if n = 6 ∧ j ≤ 23 then .scottishRates
    else if n = 20 ∧ (j = 0 ∨ (2 ≤ j ∧ j ≤ 5)) then .pensions
    else if (n = 17 ∧ j ≤ 3) ∨ (n = 19 ∧ (j = 0 ∨ j = 5)) ∨
            (n = 21 ∧ j ≤ 5) ∨ n = 56 ∨ (n = 94 ∧ (j = 0 ∨ j = 4)) ∨
            (n = 154 ∧ j ≤ 1) ∨ (n = 155 ∧ j ≤ 3) then .earlierAmendment
    else if n = 113 ∧ j ≤ 4 then .levyErrors
    else if n = 151 ∧ j ≤ 3 then .vehicle
    else if n = 162 ∧ j = 0 then .facilitation
    else if n = 162 ∧ j = 1 then .facilitationAll
    else if n = 164 ∧ j ≤ 6 then .amendments
    else if n = 166 ∧ j ≤ 1 then .offences
    else if n = 173 ∧ j ≤ 1 then .gifts
    else if n = 179 ∧ j ≤ 1 then .tobaccoMixed
    else if n = 179 ∧ j ≤ 4 then .tobacco
    else if 184 ≤ n ∧ n ≤ 188 then .simplification
    else .defaultDay
  | .scheduleNo n p =>
    if n = 0 ∨ n > 25 ∨ (n = 23 ∧ (p = 0 ∨ p = 9)) then .hold
    else if n = 5 ∧ (p = 0 ∨ p = 6) then .nextDay
    else if (n = 3 ∧ (p = 0 ∨ p = 1 ∨ p = 8)) ∨
            (n = 4 ∧ (p = 0 ∨ p = 28)) ∨ (n = 5 ∧ p = 11) then .earlierAmendment
    else if n = 17 ∧ p < 14 then .oil
    else if n = 20 then .facilitationAll
    else if n = 21 then .amendments
    else if n = 22 then if p = 0 ∨ p = 8 then .stagedPenalty else .assetPenalty
    else if n = 25 then .simplification
    else .defaultDay
  | .serialTax => .serialChanges
  | .offshore => .offshoreChanges
  | .pensionChanges => .pensionRegulations
  | .incompleteAppointment => .hold

def start : Rule → StartReading
  | .defaultDay => .wholeStarted assent
  | .earlierAmendment | .pensions => .fullyStartedBy assent
  | .scottishRates => .fullyStartedBy ⟨2016, 11, 30, by decide⟩
  | .nextDay => .fullyStartedBy ⟨2016, 9, 16, by decide⟩
  | .oil | .gifts => .fullyStartedBy ⟨2016, 11, 14, by decide⟩
  | .simplification => .wholeStarted ⟨2016, 11, 28, by decide⟩
  | .tobacco => .fullyStartedBy ⟨2016, 12, 6, by decide⟩
  | .facilitation => .fullyStartedBy ⟨2017, 1, 1, by decide⟩
  | .facilitationAll => .wholeStarted ⟨2017, 1, 1, by decide⟩
  | .vehicle | .amendments | .stagedPenalty | .tobaccoMixed =>
    .fullyStartedBy ⟨2017, 4, 1, by decide⟩
  | .assetPenalty => .wholeStarted ⟨2017, 4, 1, by decide⟩
  | .levyErrors => .fullyStartedBy ⟨2017, 4, 6, by decide⟩
  | .offences => .fullyStartedBy ⟨2017, 10, 7, by decide⟩
  | .serialChanges => .fullyStartedBy ⟨2018, 1, 1, by decide⟩
  | .offshoreChanges => .fullyStartedBy ⟨2017, 11, 16, by decide⟩
  | .pensionRegulations => .fullyStartedBy ⟨2024, 11, 18, by decide⟩
  | .hold => .noWholeAuthorityLocated

theorem historicalOnly (day : PlainDate) (r : Rule) (ok : r ≠ .hold) :
    readOrdinary day (start r) none true = .laterEffectNeedsReview := by
  cases r <;> first | rfl | contradiction

/-- Section 154(2) fixes an instant for the amendment. Day and minute are
already expressed in the applicable local clock. -/
def tobaccoDutyChange (day : PlainDate) (minute : Fin 1440) : Bool :=
  match compare day (⟨2016, 3, 16, by decide⟩ : PlainDate) with
  | .lt => false
  | .eq => decide (1080 ≤ minute.val)
  | .gt => true

namespace Levy

/-! Part 6 as enacted. Facts concern one person for one tax year, after any
section 103(3) timing correction. Inputs in pence, exact amounts in
two-hundredths of a penny. No return or instalment rounding is inferred. -/

def standardPence : Nat := 1500000

/-- A verified payment to or for an employed earner and the two alternative
bases for a secondary liability, including the deeming under s.100(3).
The secondary contributor status includes any applicable s.100(4) rule. -/
structure Payment where
  amountPence : Nat
  secondaryContributor : Bool
  actualLiability : Bool
  liabilityButForCondition : Bool

def counts (p : Payment) : Bool :=
  p.secondaryContributor && (p.actualLiability || p.liabilityButForCondition)

def bill (payments : List Payment) : Nat :=
  ((payments.filter counts).map Payment.amountPence).sum

theorem countOnce (p : Payment) (ps : List Payment) (h : counts p = true) :
    bill (p :: ps) = p.amountPence + bill ps := by simp [bill, h]

theorem excluded (p : Payment) (ps : List Payment) (h : counts p = false) :
    bill (p :: ps) = bill ps := by simp [bill, h]

/-- Initial member determination under ss.101(1)–(5) or 102(1)–(5).
The caller supplies the complete connected, eligible unit and validates
its classification. Override and exceptional cases require separate review. -/
inductive Allocation
  | single
  | unit (own : Nat) (others : List Nat)
  | unknown

def allowance : Allocation → Option Nat
  | .single => some standardPence
  | .unit own others =>
    if !others.isEmpty && own + others.sum == standardPence then some own else none
  | .unknown => none

theorem conserved (own : Nat) (others : List Nat) (n : Nat)
    (ok : allowance (.unit own others) = some n) :
    n = own ∧ n + others.sum = standardPence := by
  simp [allowance] at ok
  exact ⟨ok.2.symm, by rw [← ok.2]; exact ok.1.2⟩

/-- Section 99(1)–(6). At 0.5%, one penny of pay contributes one unit. -/
def charge (pay allowancePence : Nat) : Nat := pay - 200 * allowancePence

theorem chargedIff (pay a : Nat) : 0 < charge pay a ↔ 200 * a < pay := by
  unfold charge
  omega

theorem amount (pay a : Nat) (above : 200 * a < pay) :
    charge pay a + 200 * a = pay := by
  unfold charge
  omega

theorem standardThreshold (pay : Nat) :
    0 < charge pay standardPence ↔ 300000000 < pay := chargedIff pay standardPence

/-- A tax year starts on 6 April of the indicated year under s.120(2).
The separate 2016 extension in s.103(10) only concerns s.103(2).
The denial finding is the *net* conclusion under s.103(4)–(6),(9) after
considering what can be counteracted under s.103(3). -/
def assess (year : Nat) (complete : Finding) (payments : List Payment)
    (denied : Finding) (allocation : Allocation) : Option Nat :=
  if year < 2017 ∨ complete ≠ .established then none
  else if !payments.any counts then some 0
  else match denied with
    | .unverified => none
    | .established => some (charge (bill payments) 0)
    | .ruledOut => (allowance allocation).map (charge (bill payments))

theorem incomplete (year : Nat) (ps : List Payment) (denied : Finding) (a : Allocation) :
    assess year .unverified ps denied a = none := by simp [assess]

theorem unresolvedDenial (year : Nat) (ps : List Payment) (a : Allocation)
    (h : ps.any counts = true) : assess year .established ps .unverified a = none := by
  simp [assess, h]

end Levy
end UKLaw.Legislation.FinanceFollowup2016
