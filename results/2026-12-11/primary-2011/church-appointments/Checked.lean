import UKLaw.Core
open Std.Time

-- Original appointments only. A list introduced but absent cannot assign
-- an individual provision without taking a further interpretative position.
private inductive Scope where
  | named | remainder | whole | missingList
private def appointed (s : Scope) (day : PlainDate) (previous : Option PlainDate) : Option PlainDate :=
  match s with
  | .missingList => none
  | .named | .whole => some day
  | .remainder => previous.orElse fun _ => some day

-- Only targets in the fee Measure's verified roster enter this function.
private inductive FeeTarget where
  | section (n : Nat)
  | subsection5 (n : Nat)
  | schedule (n : Nat)

private def inJuly : FeeTarget → Bool
  | .section n => [1, 2, 4, 6].contains n
  | .subsection5 n => n == 2 || n == 3
  | .schedule n => n == 1 || n == 2

private def feeDate (target : FeeTarget) : Option PlainDate :=
  let first := if inJuly target then appointed .named ⟨2011, 7, 1, by decide +kernel⟩ none else none
  appointed .remainder ⟨2011, 10, 1, by decide +kernel⟩ first

example : feeDate (.subsection5 1) ≠ feeDate (.subsection5 2) ∧
    feeDate (.subsection5 2) = feeDate (.subsection5 3) := by decide +kernel
-- s. 1 · key-f078f99ddabbdc6d20761585b50048a0
example : feeDate (.section 1) = some ⟨2011, 7, 1, by decide +kernel⟩ := by decide +kernel
-- s. 2 · key-89105236a4a56d3e2476c6e9edc94c4c
example : feeDate (.section 2) = some ⟨2011, 7, 1, by decide +kernel⟩ := by decide +kernel
-- s. 4 · key-d4f1c614269ddd5485155743aff7509b
example : feeDate (.section 4) = some ⟨2011, 7, 1, by decide +kernel⟩ := by decide +kernel
-- s. 5(2)(3) · key-28df57161d485c3077b4983ec7e2c90c
example : feeDate (.subsection5 2) = some ⟨2011, 7, 1, by decide +kernel⟩ := by decide +kernel
example : feeDate (.subsection5 3) = some ⟨2011, 7, 1, by decide +kernel⟩ := by decide +kernel
-- s. 6 · key-41c282cd4fa9fdb39b1205436589f8e8
example : feeDate (.section 6) = some ⟨2011, 7, 1, by decide +kernel⟩ := by decide +kernel
-- Sch. 1 · key-e3a309ef9b80dcf0965e84f2984a4e47
example : feeDate (.schedule 1) = some ⟨2011, 7, 1, by decide +kernel⟩ := by decide +kernel
-- Sch. 2 para. 1 · key-8a75f0eb35ae41c9916d0b52f9b5ad8e
example : feeDate (.schedule 2) = some ⟨2011, 7, 1, by decide +kernel⟩ := by decide +kernel
-- Sch. 2 para. 2 · key-a60686d2cd8fe0e75040643888c513b4
example : feeDate (.schedule 2) = some ⟨2011, 7, 1, by decide +kernel⟩ := by decide +kernel
-- Sch. 2 para. 3 · key-96f05f2248b1453ad1ba9d12c2ca5844
example : feeDate (.schedule 2) = some ⟨2011, 7, 1, by decide +kernel⟩ := by decide +kernel
-- Sch. 2 para. 4 · key-ae1967a5886bf89890e42a37902de2f5
example : feeDate (.schedule 2) = some ⟨2011, 7, 1, by decide +kernel⟩ := by decide +kernel
-- s. 3 · key-6189972b9f10973a52909190b86662c2
example : feeDate (.section 3) = some ⟨2011, 10, 1, by decide +kernel⟩ := by decide +kernel
-- s. 5(1) · key-44cc8e02a42f167095122292d532b1ff
example : feeDate (.subsection5 1) = some ⟨2011, 10, 1, by decide +kernel⟩ := by decide +kernel

-- Each of these rules applies uniformly to its reported group.
theorem noIdentifiableList (day : PlainDate) :
    appointed .missingList day none = none := rfl
theorem wholeMeasure (day : PlainDate) :
    appointed .whole day none = some day := rfl

example : appointed .missingList ⟨2011, 9, 1, by decide +kernel⟩ none = none ∧
    appointed .whole ⟨2012, 7, 1, by decide +kernel⟩ none = some ⟨2012, 7, 1, by decide +kernel⟩ := by decide +kernel
example : 10 + 2 + 189 + 73
    = 274 := by decide +kernel
