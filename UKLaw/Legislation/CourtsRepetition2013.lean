import UKLaw.Core

/-! Initial appointments of Crime and Courts Act 2013 Schedule 8.
These are dates for the paragraphs themselves. The defined term
“changeover” in paragraph 13 is a separate question. -/
namespace UKLaw.Legislation.CourtsRepetition2013

open Std.Time

def may : PlainDate := ⟨2013, 5, 8, by decide⟩
def october : PlainDate := ⟨2013, 10, 7, by decide⟩

/-- SI 2013/1042, article 2(n). -/
def earlier (p : Nat) : Bool := decide ((1 ≤ p ∧ p ≤ 5) ∨ p = 13)

/-- SI 2013/1682, article 3(v), retaining the literal range. -/
def later (p : Nat) : Bool :=
  decide ((6 ≤ p ∧ p ≤ 10) ∨ (12 ≤ p ∧ p ≤ 100) ∨ (104 ≤ p ∧ p ≤ 190))

theorem onlyOverlap (p : Nat) :
    (earlier p = true ∧ later p = true) ↔ p = 13 := by
  simp [earlier, later]
  omega

theorem ordered : compare may october = .lt := by decide +kernel

/-- Initial date from these two limbs alone, assuming the earlier
unqualified appointment remained effective. -/
def initial (p : Nat) :=
  if earlier p then some may else if later p then some october else none

/-- The later list as recorded for first commencement. -/
def laterDistinct (p : Nat) : Bool :=
  decide ((6 ≤ p ∧ p ≤ 10) ∨ p = 12 ∨ (14 ≤ p ∧ p ≤ 100) ∨ (104 ≤ p ∧ p ≤ 190))

theorem laterOnly (p : Nat) :
    laterDistinct p = true ↔ later p = true ∧ earlier p = false := by
  simp [laterDistinct, later, earlier]
  omega

theorem noFirstDateLost (p : Nat) :
    initial p = (if earlier p then some may else if laterDistinct p then some october else none) := by
  unfold initial
  cases h : earlier p with
  | true => rfl
  | false => simp [laterOnly, h]

inductive Territory where
  | england | wales | scotland | northernIreland
deriving Repr, DecidableEq

/-- The Schedule 8 entry in Schedule 24 paragraph 9 as enacted. Only the
restriction tied to transferred matters is modelled here. -/
def reserved (territory : Territory) (part : Nat) (transferred : Bool) : Bool :=
  territory == .northernIreland && (part == 2 || part == 3) && transferred

def paragraph13 (territory : Territory) (transferred : Bool) :=
  if reserved territory 1 transferred then none else initial 13

theorem allFour (territory : Territory) (transferred : Bool) :
    paragraph13 territory transferred = some may := by
  cases territory <;> rfl

end UKLaw.Legislation.CourtsRepetition2013
