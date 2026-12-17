import UKLaw.Core

/-! Finance Act 2011 s.84 and Finance Act 1986 s.99(5B)(b), (5C), (5D).
The question is whether an interest under a collective investment scheme
is an exempt investment for s.99(5A)(b). Classification of the interest
under Part 17 FSMA 2000 and valuation of the underlying property are inputs. -/
namespace UKLaw.Legislation.CollectiveInvestments2011
open Std.Time

def firstSundayAfter (passing : PlainDate) : Option PlainDate :=
  ((List.range 7).map fun i => passing.addDays (Day.Offset.ofNat (i + 1))).find?
    fun day => day.weekday.toOrdinal.val == 7

def passed : PlainDate := ⟨2011, 7, 19, by decide⟩
def commencementDay : PlainDate := ⟨2011, 7, 24, by decide⟩

theorem section84Commencement :
    firstSundayAfter passed = some commencementDay ∧
    firstSundayAfter commencementDay = some ⟨2011, 7, 31, by decide⟩ := by decide +kernel

/-- All market values use the same exact unit. Every investment is represented
once. A value with unresolved exempt status is included in the total. -/
structure Portfolio where
  exempt : Nat
  nonExempt : Nat
  unresolved : Nat
deriving Repr, DecidableEq

def Portfolio.total (p : Portfolio) := p.exempt + p.nonExempt + p.unresolved

/-- The statutory exception is strictly more than one fifth. A missing
denominator or a classification that can change the answer leaves it open. -/
def interestExempt (p : Portfolio) : Finding :=
  if p.total = 0 then .unverified
  else if 5 * p.nonExempt > p.total then .ruledOut
  else if 5 * (p.nonExempt + p.unresolved) ≤ p.total then .established
  else .unverified

/-- For every possible resolution of the unclassified value the same answer
holds if and only if the corresponding definite finding is returned. -/
theorem exemption_iff (p : Portfolio) (pos : 0 < p.total) :
    interestExempt p = .established ↔
      ∀ n : Nat, n ≤ p.unresolved → 100 * (p.nonExempt + n) ≤ 20 * p.total := by
  constructor
  · intro h n hn
    unfold interestExempt at h
    repeat' split at h
    all_goals first | contradiction | omega
  · intro h
    specialize h p.unresolved (Nat.le_refl _)
    unfold interestExempt
    repeat' split
    all_goals first | rfl | omega

theorem exception_iff (p : Portfolio) (pos : 0 < p.total) :
    interestExempt p = .ruledOut ↔
      ∀ n : Nat, n ≤ p.unresolved → 100 * (p.nonExempt + n) > 20 * p.total := by
  constructor
  · intro h n hn
    unfold interestExempt at h
    repeat' split at h
    all_goals first | contradiction | omega
  · intro h
    specialize h 0 (Nat.zero_le _)
    unfold interestExempt
    repeat' split
    all_goals first | rfl | omega

theorem boundaries :
    interestExempt ⟨80, 20, 0⟩ = .established ∧
    interestExempt ⟨7999, 2001, 0⟩ = .ruledOut ∧
    interestExempt ⟨79, 20, 1⟩ = .unverified ∧
    interestExempt ⟨80, 0, 20⟩ = .established ∧
    interestExempt ⟨0, 21, 79⟩ = .ruledOut ∧
    interestExempt ⟨0, 0, 0⟩ = .unverified := by decide +kernel

end UKLaw.Legislation.CollectiveInvestments2011
