import UKLaw.Legislation.TaxRewrite2010
import UKLaw.Interpretation.PrimaryCommencement
import Init.Data.Rat

/-! Finance (No. 2) Act 2017, Schedule 5 as enacted.
    A section number has a date-dependent referent. The period computation below
    uses the inserted text. It does not interpret the former section at that address. -/
namespace UKLaw.Legislation.CorporateInterest2017
open Std.Time

def assent : PlainDate := ⟨2017, 11, 16, by decide⟩
def firstPeriod : PlainDate := ⟨2017, 4, 1, by decide⟩

theorem general_start :
    Interpretation.PrimaryCommencement.readTiming .parliamentAct assent .commencement
      .statutoryDefault = .dated .commencement assent := by decide +kernel

/-- Paragraph 10. Only these nine sections survive as renumbered sections.
    Former s.381(2)(e),(f) and the saving for orders need separate treatment. -/
def movedTo : Nat → Option Nat
  | 372 => some 499 | 373 => some 500 | 374 => some 501
  | 377 => some 502 | 378 => some 503 | 379 => some 504
  | 380 => some 505 | 381 => some 506 | 382 => some 507
  | _ => none

inductive Referent
  | former (original : Nat)
  | inserted (number : Nat)
  | outsideStudy
deriving Repr, DecidableEq

/-- Edition lookup across the insertion boundary only. It gives no view on
    earlier changes or subsequent repeal, substitution or application. -/
def lookup (afterInsertion : Bool) (n : Nat) : Referent :=
  if afterInsertion then
    if 372 ≤ n ∧ n ≤ 498 then .inserted n
    else if 499 ≤ n ∧ n ≤ 501 then .former (n - 127)
    else if 502 ≤ n ∧ n ≤ 507 then .former (n - 125)
    else .outsideStudy
  else if 372 ≤ n ∧ n ≤ 382 then .former n else .outsideStudy

theorem distinct_reuse (n : Nat) (lo : 372 ≤ n) (hi : n ≤ 382) :
    lookup false n ≠ lookup true n := by
  simp [lookup, lo, hi, show n ≤ 498 by omega]

theorem move_preserves_referent (n m : Nat) (h : movedTo n = some m) :
    lookup false n = lookup true m := by
  unfold movedTo at h
  split at h <;> simp at h <;> subst m <;> decide

theorem old_powers_do_not_move : movedTo 375 = none ∧ movedTo 376 = none := by decide

/-- Paragraph 25(4)–(11). Inputs concern statements of the group drawn up
    by or on behalf of the ultimate parent. Month limits are separate findings. -/
inductive Period
  | before
  | beginsOnOrAfter
  | straddles (atMost18Months beforeEndOf30Months : Finding)
deriving DecidableEq, Repr

def classifyPeriod (first last : PlainDate) (short timely : Finding) : Option Period :=
  if compare first last == .gt then none
  else if compare last firstPeriod == .lt then some .before
  else if compare first firstPeriod == .lt then some (.straddles short timely)
  else some .beginsOnOrAfter

inductive Treatment | earlier | whole | split | needsReview
deriving DecidableEq, Repr

def treat : Period → Treatment
  | .before => .earlier
  | .beginsOnOrAfter => .whole
  | .straddles .established .established => .split
  | .straddles _ _ => .needsReview

theorem split_requires_both (a b : Finding) :
    treat (.straddles a b) = .split ↔ a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

/-- Exact pounds and exact fractions of a year. No rounding convention is assumed.
    The inputs are statutory amounts after adjustments and exclusions. In particular
    broughtForward includes only amounts actually available under s.393. -/
structure Figures where
  expenses : Rat
  income : Rat
  taxEBITDASum : Rat
  adjusted : Rat
  downward414 : Rat
  groupEBITDA : Rat
  previousExcess : Rat
  broughtForward : Rat
  groupElection : Bool
  memberCanReactivate : Bool
deriving Repr

def Figures.valid (f : Figures) : Bool :=
  decide (0 ≤ f.expenses ∧ 0 ≤ f.income ∧ 0 ≤ f.adjusted ∧ 0 ≤ f.downward414 ∧
    0 ≤ f.previousExcess ∧ 0 ≤ f.broughtForward)

/-- Section 399. Negative group EBITDA with zero numerator produces zero,
    whereas a zero denominator gives 100 percent even with zero numerator. -/
def groupRatio (qualifying groupEBITDA : Rat) : Rat :=
  if groupEBITDA = 0 then 1
  else
    let r := qualifying / groupEBITDA
    if r < 0 ∨ 1 < r then 1 else r

def positivePart (x : Rat) := if 0 < x then x else 0
def net (f : Figures) := positivePart (f.expenses - f.income)
def qualifying (f : Figures) := positivePart (f.adjusted - f.downward414)
def percentage (f : Figures) :=
  if f.groupElection then groupRatio (qualifying f) f.groupEBITDA else (3 / 10 : Rat)
def ratioAmount (f : Figures) := percentage f * positivePart f.taxEBITDASum
def debtCap (f : Figures) :=
  (if f.groupElection then qualifying f else f.adjusted) + f.previousExcess
def allowance (f : Figures) :=
  min (ratioAmount f) (debtCap f) + positivePart (f.income - f.expenses)
def rawCapacity (f : Figures) := allowance f + f.broughtForward
def minimumAmount (years : Rat) := 2000000 * years
def ordinaryCapacity (f : Figures) (years : Rat) :=
  max (rawCapacity f) (minimumAmount years)
def disallowed (f : Figures) (capacity : Rat) := positivePart (net f - capacity)
def reactivationCap (f : Figures) := positivePart (allowance f - net f)

/-- Section 394(2). The amount actually brought into account under s.379 is
    an independent input, bounded by the current cap. -/
def unusedAtOrigin (f : Figures) (reactivated : Rat) : Option Rat :=
  if f.valid && 0 ≤ reactivated && reactivated ≤ reactivationCap f &&
      (reactivated = 0 ∨ f.memberCanReactivate = true) then
    some (allowance f - min (allowance f) (net f + reactivated))
  else none

/-- Sections 373 and 400(3)–(7). The excess cap generated here is an input
    for the immediately following period. Reactivation uses current allowance. -/
structure Outcome where
  capacity : Rat
  restricted : Bool
  totalDisallowed : Rat
  reactivationLimit : Rat
  subjectToReactivation : Bool
  nextExcess : Rat
deriving Repr, DecidableEq

def assess (f : Figures) (capacity : Rat) : Outcome :=
  let excess := disallowed f capacity
  ⟨capacity, decide (capacity < net f), excess, reactivationCap f,
    decide (0 < reactivationCap f) && f.memberCanReactivate,
    min (positivePart (debtCap f - ratioAmount f)) (f.previousExcess + excess)⟩

/-- Section 443. For a qualifying infrastructure company the two sets of
    adjusted figures must have been worked out independently for the same
    period. The ordinary counterfactual uses only the de minimis amount. -/
inductive Regime
  | ordinary (figures : Figures)
  | infrastructure (withChapter8 withoutChapter8 : Figures)
  | unknown
deriving Repr

inductive Branch | ordinary | chapter8 | disapplyChapter8
deriving Repr, DecidableEq

def infrastructure (with8 without8 : Figures) (years : Rat) : Branch × Outcome :=
  let ch := assess with8 (rawCapacity with8)
  let other := assess without8 (minimumAmount years)
  if other.totalDisallowed < ch.totalDisallowed
  then (.disapplyChapter8, other) else (.chapter8, ch)

/-- Supply a separate post-split period when paragraph 25 divides statements. -/
def evaluate (period : Period) (years : Rat) (regime : Regime) : Option (Branch × Outcome) :=
  if treat period != .whole || years ≤ 0 then none
  else match regime with
    | .unknown => none
    | .ordinary f =>
      if f.valid then some (.ordinary, assess f (ordinaryCapacity f years)) else none
    | .infrastructure a b =>
      if a.valid && b.valid then some (infrastructure a b years) else none

theorem positive_disallowance_iff (f : Figures) (c : Rat) :
    0 < (assess f c).totalDisallowed ↔ (assess f c).restricted = true := by
  simp only [assess, disallowed, positivePart, decide_eq_true_eq]
  rw [Rat.lt_iff_sub_pos (a := c)]
  split <;> simp_all [Rat.lt_irrefl]

theorem ordinary_floor (f : Figures) (y : Rat) (h : net f ≤ minimumAmount y) :
    (assess f (ordinaryCapacity f y)).restricted = false := by
  have bound : minimumAmount y ≤ ordinaryCapacity f y := by
    rw [ordinaryCapacity, Rat.max_def]
    split
    · exact Rat.le_refl
    · exact Rat.le_total.resolve_left (by assumption)
  exact decide_eq_false (Rat.not_lt.mpr (Rat.le_trans h bound))

theorem infrastructure_lower_of_two (a b : Figures) (y : Rat) :
    (infrastructure a b y).2.totalDisallowed =
    min (disallowed a (rawCapacity a)) (disallowed b (minimumAmount y)) := by
  have choose (x y : Outcome) :
      (if y.totalDisallowed < x.totalDisallowed then (Branch.disapplyChapter8, y)
       else (.chapter8, x)).2.totalDisallowed = min x.totalDisallowed y.totalDisallowed := by
    rw [Rat.min_def]
    split
    · rename_i h
      rw [if_neg (Rat.lt_iff_le_and_not_ge.mp h).2]
    · rename_i h
      rw [if_pos (Rat.not_lt.mp h)]
  exact choose (assess a (rawCapacity a)) (assess b (minimumAmount y))

theorem tie_keeps_chapter8 (a b : Figures) (y : Rat)
    (h : disallowed a (rawCapacity a) = disallowed b (minimumAmount y)) :
    (infrastructure a b y).1 = .chapter8 := by
  simp only [infrastructure, assess, h, Rat.lt_irrefl, if_false]

theorem no_unsplit_straddler (a b : Finding) (y : Rat) (r : Regime) :
    evaluate (.straddles a b) y r = none := by
  cases a <;> cases b <;> simp [evaluate, treat]

theorem earlier_period_never_evaluated (y : Rat) (r : Regime) :
    evaluate .before y r = none := by simp [evaluate, treat]

theorem unknown_regime_unresolved (p : Period) (y : Rat) :
    evaluate p y .unknown = none := by simp [evaluate]

theorem unused_rejects_excess (f : Figures) (amount : Rat) (h : reactivationCap f < amount) :
    unusedAtOrigin f amount = none := by
  simp [unusedAtOrigin, (Rat.lt_iff_le_and_not_ge.mp h).2]

theorem nil_brought_forward_does_not_increase_allowance (f : Figures)
    (h : f.broughtForward = 0) : rawCapacity f = allowance f := by
  simp [rawCapacity, h, Rat.add_zero]

theorem old_372_has_distinct_start :
    TaxRewrite2010.day .international (.sectionNo 372) ≠ some assent := by decide +kernel

end UKLaw.Legislation.CorporateInterest2017
