import UKLaw.Evidence

/-! Annual rates and a restricted Step 4 computation. A year is the starting
year of the UK tax year. The dates and numbers below are checked against
the source texts in the accompanying reader. -/
namespace UKLaw.Legislation.IncomeTaxRates
open Std.Time

structure Rates where
  basic : Nat
  higher : Nat
  additional : Nat
deriving Repr, DecidableEq

inductive Series | main | defaultRates | savings | property
deriving Repr, DecidableEq

/-- The table covers only the rates in the selected charging Acts.
A missing row is not a prediction about future legislation. -/
def rates (year : Nat) (kind : Series) : Option Rates :=
  match kind with
  | .main => if 2015 ≤ year ∧ year ≤ 2026 then some ⟨20, 40, 45⟩ else none
  | .defaultRates => if 2017 ≤ year ∧ year ≤ 2026 then some ⟨20, 40, 45⟩ else none
  | .savings =>
    if year = 2027 then some ⟨22, 42, 47⟩
    else if 2017 ≤ year ∧ year ≤ 2026 then some ⟨20, 40, 45⟩ else none
  | .property => if year = 2027 then some ⟨22, 42, 47⟩ else none

/-- The annual rate declaration and the decision that a particular
component is taxable at that rate are separate. -/
theorem no_extrapolation (y : Nat) (h : 2027 < y) (k : Series) : rates y k = none := by
  cases k <;> simp [rates, show y ≠ 2027 by omega, show ¬ y ≤ 2026 by omega]

/-- Income Tax Act 2007 s.35, for 2026–27. The input is adjusted net
income in pence, after the statutory adjustments. The result is in pounds.
Rounding the remainder up is equivalent to taking whole pounds of the reduction. -/
def personal (adjustedPence : Nat) : Nat :=
  12570 - (adjustedPence - 10000000) / 200

def allowance (claim eligible : Finding) (adjustedPence : Nat) : Option Nat :=
  match claim.and eligible with
  | .ruledOut => some 0
  | .established => some (personal adjustedPence)
  | .unverified => none

theorem allowance_exhausted (a : Nat) : personal a = 0 ↔ 12514000 ≤ a := by
  unfold personal
  omega

theorem maximum_allowance (a : Nat) : personal a = 12570 ↔ a < 10000200 := by
  unfold personal
  omega

theorem taper_monotone (a b : Nat) (h : a ≤ b) : personal b ≤ personal a := by
  unfold personal
  omega

/-- Step 3 inputs in pence, after allocation of allowances and reliefs.
Ordinary UK main-rate individual, no dividends, special rates, band
extensions or other components. For the 2026–27 tax year only. -/
structure Components where
  other : Nat
  savings : Nat
deriving Repr, DecidableEq

def basicLimit : Nat := 37700 * 100
def higherLimit : Nat := (2 * 12570 + 100000) * 100
def startingLimit : Nat := 5000 * 100

/-- Section 12B considers income which would have been higher- or
additional-rate income but for the nil rates. -/
def savingsAllowance (total : Nat) : Nat :=
  if higherLimit < total then 0
  else if basicLimit < total then 50000 else 100000

structure SavingsSplit where
  starting : Nat
  nilBand : Nat
  basic : Nat
  higher : Nat
  additional : Nat
deriving Repr, DecidableEq

/-- Sections 7, 10, 11D, 12, 12A, 12B and 16. The two zero-rate
slices occupy their own places in the bands. They are not deductions. -/
def split (c : Components) : SavingsSplit :=
  let total := c.other + c.savings
  let starting := min c.savings (startingLimit - c.other)
  let nilBand := min (c.savings - starting) (savingsAllowance total)
  let base := c.other + starting + nilBand
  ⟨starting, nilBand, min total basicLimit - base,
   min total higherLimit - max basicLimit base, total - max higherLimit base⟩

theorem savings_partition (c : Components) :
    (split c).starting + (split c).nilBand + (split c).basic +
      (split c).higher + (split c).additional = c.savings := by
  simp only [split, basicLimit, higherLimit]
  omega

theorem nil_bounded (c : Components) :
    (split c).nilBand ≤ savingsAllowance (c.other + c.savings) := by
  exact Nat.min_le_right _ _

theorem no_starting_above_limit (c : Components) (h : startingLimit ≤ c.other) :
    (split c).starting = 0 := by
  simp [split, Nat.sub_eq_zero_of_le h]

theorem nil_is_not_a_deduction (c : Components)
    (h : c.other + c.savings > higherLimit) : (split c).nilBand = 0 := by
  simp [split, savingsAllowance, h]

/-- Exact hundredths of a penny, before further liability steps or rounding.
Eligibility includes the factual and interpretive scope described above. -/
def stepFour (year : Nat) (eligible : Finding) (c : Components) : Option Nat := do
  guard (year == 2026 && eligible == .established)
  let ordinary ← rates year .main
  let bank ← rates year .savings
  let s := split c
  let ordinaryTax := min c.other basicLimit * ordinary.basic +
    (min c.other higherLimit - basicLimit) * ordinary.higher +
    (c.other - higherLimit) * ordinary.additional
  return ordinaryTax + s.basic * bank.basic + s.higher * bank.higher + s.additional * bank.additional

theorem unresolved_scope (c : Components) : stepFour 2026 .unverified c = none := by rfl

theorem later_rate_not_brought_forward :
    rates 2027 .savings ≠ rates 2026 .savings ∧
    rates 2027 .main = none ∧ rates 2026 .property = none := by decide

end UKLaw.Legislation.IncomeTaxRates
