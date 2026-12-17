import UKLaw.Evidence
import Init.Data.Rat

/-! Finance Act 2016 Sch 10 and TIOPA 2010 Part 6A. The timing provisions
are modelled as enacted. Chapter 3 is read from the dated text for a period
where that version applies. -/
namespace UKLaw.Legislation.HybridMismatches
open Std.Time

def boundary : PlainDate := ⟨2017, 1, 1, by decide⟩

inductive Application
  | before
  | after
  | split (earlier later : Nat)
  | invalid
deriving Repr, DecidableEq

/-- Paragraphs 18 and 21 use the actual payment date for payments. -/
def payment (day : PlainDate) : Application :=
  if compare day boundary == .lt then .before else .after

/-- Paragraphs 23 and 24. Use the payment period for a quasi-payment and
the company accounting period for the paragraph 24 cases. Paragraph 22(a)
is outside the split rule. -/
def period (first last : PlainDate) : Application :=
  if compare first last == .gt then .invalid
  else if compare last boundary == .lt then .before
  else if compare first boundary != .lt then .after
  else .split (boundary.toEpochDay.val - first.toEpochDay.val).toNat
    (last.toEpochDay.val - boundary.toEpochDay.val + 1).toNat

/-- A just and reasonable allocation replaces the time basis if the latter
would be unjust or unreasonable. Supply an assessed post-boundary amount. -/
def laterShare (a b : Nat) (amount : Rat) (unjust : Finding) (assessed : Option Rat) : Option Rat :=
  if a = 0 ∨ b = 0 then none
  else match unjust with
    | .established => assessed
    | .ruledOut => some (amount * (b : Rat) / ((a + b : Nat) : Rat))
    | .unverified => none

theorem no_default_when_unjust (a b : Nat) (x : Rat) :
    laterShare a b x .established none = none := by unfold laterShare; split <;> rfl

/-- Section 259BB(2)–(4). The expectation uses all statutory assumptions
and disregards Part 6A and equivalent provisions. -/
def quasi (deductible expectedIncome deemed substantiveRights : Finding) : Finding :=
  (deductible.and expectedIncome).and (deemed.and substantiveRights.not).not

theorem deemed_without_rights (d e : Finding) :
    quasi d e .established .ruledOut = .ruledOut := by cases d <;> cases e <;> decide

/-- Section 259CA. The mismatch assessment already disregards the rules
in subsection (5). A commercial objective does not exclude design. The
quasi-payment input about the same payer and payee uses s.259BB(7). -/
structure Instrument where
  paymentOrQuasiUnderInstrument : Finding
  payerInCharge : Finding
  somePayeeInChargeDuringOverlap : Finding
  mismatchReasonablySupposed : Finding
  quasiWithSamePayerPayee : Finding
  relatedWithinWindow : Finding
  designedForMismatch : Finding
  benefitSharedOrReflected : Finding
deriving Repr

def conditions (i : Instrument) : Finding :=
  let b := i.payerInCharge.or i.somePayeeInChargeDuringOverlap
  let structured := i.designedForMismatch.or i.benefitSharedOrReflected
  let d := (i.quasiWithSamePayerPayee.or i.relatedWithinWindow).or structured
  ((i.paymentOrQuasiUnderInstrument.and b).and i.mismatchReasonablySupposed).and d

/-- Section 259CD. Apply only for the payer within the charge. The amount
of the mismatch is determined under ss.259CB–CC. -/
def remainingDeduction (i : Instrument) (deduction mismatch : Rat) : Option Rat := do
  guard (conditions i == .established && i.payerInCharge == .established)
  guard (decide (0 < mismatch ∧ mismatch ≤ deduction))
  return deduction - mismatch

inductive Counteraction
  | neither
  | domestic
  | foreign (reduced stillDeductible : Rat)
  | uncertain
deriving Repr, DecidableEq

/-- Section 259CE(1)–(5). The counteraction input is what is reasonable to
suppose. This computes the common pool before a just and reasonable split
between all payees, or the whole income for a sole payee within the charge.
The payee must be within the charge during the statutory overlap in (1)(a).
Zero means this particular counteraction adds nothing. -/
def payeePool (applicable payeeInCharge : Finding) (mismatch : Rat)
    (counter : Counteraction) : Option Rat := do
  guard (applicable == .established && payeeInCharge == .established && decide (0 < mismatch))
  match counter with
  | .uncertain => none
  | .domestic => some 0
  | .neither => some mismatch
  | .foreign reduced stillDeductible =>
    guard (decide (0 ≤ reduced ∧ 0 ≤ stillDeductible))
    if reduced < mismatch ∧ 0 < stillDeductible then
      some (min (mismatch - reduced) stillDeductible)
    else some 0

theorem no_double_recovery (m : Rat) (h : 0 < m) :
    payeePool .established .established m .domestic = some 0 := by
  simp [payeePool, h, guard]

end UKLaw.Legislation.HybridMismatches
