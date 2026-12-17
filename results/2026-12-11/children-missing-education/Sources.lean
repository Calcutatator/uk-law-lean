import UKLaw.Legislation.ChildrenMissingEducation

open Std.Time UKLaw.Legislation.ChildrenMissingEducation

def publishedNumbers : List Nat := [1, 1, 2]

example : publishedNumbers.count 1 = 2 ∧ publishedNumbers.count 2 = 1 ∧
    publishedNumbers.contains 3 = false ∧ publishedNumbers[2]? = some 2 := by decide +kernel

example : (⟨2010, 3, 31, by decide +kernel⟩ : PlainDate).addDays 35 =
    ⟨2010, 5, 5, by decide +kernel⟩ := by decide +kernel

example : schoolsCessation = ⟨2025, 5, 20, by decide +kernel⟩ ∧
    databaseCessation = ⟨2026, 4, 8, by decide +kernel⟩ ∧
    attendanceFormChange = ⟨2026, 12, 14, by decide +kernel⟩ := by decide +kernel
