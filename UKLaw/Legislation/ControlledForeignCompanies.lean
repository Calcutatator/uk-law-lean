import UKLaw.Evidence
import Init.Data.Rat

/-! Taxation (International and Other Provisions) Act 2010, Part 9A.
All tests concern a single established CFC and accounting period.
The four monetary tests use statutory amounts after the relevant adjustments.
No assumption is made that accounting and taxable profits coincide. -/
namespace UKLaw.Legislation.ControlledForeignCompanies
open Std.Time

def firstDay : PlainDate := ⟨2013, 1, 1, by decide⟩

inductive FirstPeriod
  | boundary
  | afterOldPeriod
  | noStartUnderTheseParagraphs
  | review
deriving Repr, DecidableEq

private def whenCFC (status : Finding) (day : FirstPeriod) : FirstPeriod :=
  match status with
  | .established => day
  | .ruledOut => .noStartUnderTheseParagraphs
  | .unverified => .review

/-- Finance Act 2012 Sch 20 paras 49–50. The straddle test is under ICTA
before para 50(6). Life subsidiary status is at the end of 31 December 2012. -/
def firstPeriod (oldStraddles life atStart afterOld : Finding) : FirstPeriod :=
  match oldStraddles, life with
  | .ruledOut, _ | _, .established => whenCFC atStart .boundary
  | .established, .ruledOut => whenCFC afterOld .afterOldPeriod
  | _, _ => .review

theorem no_overlap (a b : Finding) :
    firstPeriod .established .ruledOut a b ≠ .boundary := by cases a <;> cases b <;> decide

def test (p : Bool) : Finding := if p then .established else .ruledOut

/-- Exact, externally established fraction for the short-period reduction.
An ordinary period takes 1. Reject impossible input instead of rounding. -/
structure Scale where
  value : Rat
  positive : 0 < value
  atMostOne : value ≤ 1

structure Profits where
  amount : Rat
  nonTrading : Option Rat
deriving Repr

/-- Section 371LB. The first limb can succeed without a non-trading breakdown. -/
def low (scale : Scale) (p : Profits) : Finding :=
  if p.amount ≤ 50000 * scale.value then .established
  else if 500000 * scale.value < p.amount then .ruledOut
  else match p.nonTrading with
    | none => .unverified
    | some n => test (decide (n ≤ 50000 * scale.value))

/-- Sections 371LC(2) and 371MC. Evaluate the three findings for a single
arrangement and the exemption in issue, then take the disjunction over all
arrangements. A main purpose may concern this period and others. -/
def avoidance (arrangement consequence mainPurpose : Finding) : Finding :=
  (arrangement.and consequence).and mainPurpose

def intermediary (ukResident personallyPerformsOrBoundInUK directContract
    involvesCFC : Finding) : Finding :=
  ((ukResident.and personallyPerformsOrBoundInUK).and directContract.not).and involvesCFC

/-- Section 371LC. B means wholly or mainly such services at some point in
the period. C is the specified Part 21B debit or credit exclusion. -/
def lowProfits (accounting taxable a b c : Finding) : Finding :=
  (a.or b).not.and ((accounting.and c.not).or taxable)

theorem conditionC_preserves_taxable (accounting taxable : Finding) :
    lowProfits accounting taxable .ruledOut .ruledOut .established = taxable := by
  cases accounting <;> cases taxable <;> decide

theorem intermediary_blocks (x y a c : Finding) :
    lowProfits x y a .established c = .ruledOut := by
  cases a <;> rfl

theorem purpose_blocks (x y b c : Finding) :
    lowProfits x y .established b c = .ruledOut := by rfl

/-- Section 371MB(3). A line is a non-negative, already recognised
operating cost with a uniform treatment. Split mixed lines upstream. -/
structure Cost where
  amount : Rat
  nonnegative : 0 ≤ amount
  purchasedGoods : Bool
  usedInResidenceTerritory : Bool
  givesRelatedIncome : Bool

def allowed (e : Cost) : Rat :=
  if e.givesRelatedIncome || (e.purchasedGoods && !e.usedInResidenceTerritory)
  then 0 else e.amount

theorem related_always_excluded (e : Cost) (h : e.givesRelatedIncome = true) :
    allowed e = 0 := by simp [allowed, h]

def lowMargin (beforeInterest : Rat) (expenses : List Cost) (antiAvoidance : Finding) : Finding :=
  (test (decide (beforeInterest ≤ (expenses.map allowed).sum / 10))).and antiAvoidance.not

/-- Section 371NB. Step 2 uses the local tax after any just and reasonable
apportionment. Step 3 uses corresponding UK tax computed under s.371NE.
A negative territory finding means no residence could be determined under
s.371TB, which differs from unresolved evidence about that determination. -/
def taxExemption (residence designer : Finding) (localTax ukTax : Option Rat) : Finding :=
  match residence, designer with
  | .ruledOut, _ | .established, .established => .ruledOut
  | .established, .ruledOut =>
    match localTax, ukTax with
    | some lt, some uk => test (decide (lt ≥ 3 * uk / 4))
    | _, _ => .unverified
  | _, _ => .unverified

theorem no_territory_stops (d : Finding) (x y : Option Rat) :
    taxExemption .ruledOut d x y = .ruledOut := by rfl

theorem designer_stops (x y : Option Rat) :
    taxExemption .established .established x y = .ruledOut := by rfl

/-- Section 371BA(2). Chapters 10 and 11 and the determination of chargeable
profits after the gateway and reliefs are separate findings. -/
def proceed (profits ch10 ch11 ch12 ch13 ch14 : Finding) : Finding :=
  profits.and ((((ch10.or ch11).or ch12).or ch13).or ch14).not

theorem one_exemption_suffices (p a b c d : Finding) :
    proceed p a b .established c d = .ruledOut := by
  unfold proceed
  generalize a.or b = z
  cases p <;> cases z <;> rfl

/-- Sections 371BE and BF. Use the genuine diversity test with the modified
period. Management, receipt of fees and participant purpose must coincide
throughout the relevant interests. The expectation and causation findings
include BF's temporal and connected-person tests. -/
def offshoreException (fund diversity management reasonableBelief noAttributableStep : Finding)
    (wouldCharge : Rat) (scale : Scale) : Finding :=
  let managed := (diversity.and management).and (test (decide (wouldCharge ≤ 500000 * scale.value)))
  fund.and (managed.or (reasonableBelief.and noAttributableStep))

/-- Section 371BD. Connected or associated persons' shares count once each
at step 4, never as the company's own apportionment at step 5. -/
def chargeable (ukResidentWhileInterested exceptionApplies : Finding)
    (own connected : Rat) : Finding :=
  if own < 0 ∨ connected < 0 ∨ 1 < own + connected then .unverified
  else (ukResidentWhileInterested.and (test (decide (1/4 ≤ own + connected)))).and exceptionApplies.not

/-- Ordinary step 5, before any subsequent relief. The caller must rule out
the special bases in ss.371BG–BI and determine the appropriate rate in BC.
The result is the signed statutory difference, not a payment or refund. -/
def stepFive (applies company special : Finding) (profits tax rate p q : Rat) : Option Rat := do
  guard (applies == .established && company == .established && special == .ruledOut)
  guard (decide (0 ≤ p ∧ p ≤ 1 ∧ 0 ≤ q ∧ q ≤ 1 ∧ 0 ≤ rate ∧ 0 < profits ∧ 0 ≤ tax))
  return rate * p * profits - q * tax

theorem special_withheld (a b : Finding) (x y r p q : Rat) :
    stepFive a b .established x y r p q = none := by cases a <;> cases b <;> rfl

end UKLaw.Legislation.ControlledForeignCompanies
