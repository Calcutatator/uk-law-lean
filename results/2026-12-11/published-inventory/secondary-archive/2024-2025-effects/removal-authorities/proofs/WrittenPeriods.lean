import UKLaw.Interpretation.Periods

open Std.Time UKLaw.Interpretation.Periods

example : (⟨2025, 6, 18, by decide +kernel⟩ : PlainDate).addDays 1 = ⟨2025, 6, 19, by decide +kernel⟩ ∧
    lastDayBeginningWith ⟨2025, 6, 19, by decide +kernel⟩ (10 * 12) = ⟨2035, 6, 18, by decide +kernel⟩ := by decide +kernel
example : (⟨2025, 4, 24, by decide +kernel⟩ : PlainDate).addDays 1 = ⟨2025, 4, 25, by decide +kernel⟩ ∧
    lastDayBeginningWith ⟨2025, 4, 25, by decide +kernel⟩ (10 * 12) = ⟨2035, 4, 24, by decide +kernel⟩ := by decide +kernel
example : (⟨2025, 1, 13, by decide +kernel⟩ : PlainDate).addDays 1 = ⟨2025, 1, 14, by decide +kernel⟩ ∧
    lastDayBeginningWith ⟨2025, 1, 14, by decide +kernel⟩ (10 * 12) = ⟨2035, 1, 13, by decide +kernel⟩ := by decide +kernel
example : (⟨2025, 1, 13, by decide +kernel⟩ : PlainDate).addDays 1 = ⟨2025, 1, 14, by decide +kernel⟩ ∧
    lastDayBeginningWith ⟨2025, 1, 14, by decide +kernel⟩ (10 * 12) = ⟨2035, 1, 13, by decide +kernel⟩ := by decide +kernel
example : (⟨2024, 11, 5, by decide +kernel⟩ : PlainDate).addDays 1 = ⟨2024, 11, 6, by decide +kernel⟩ ∧
    lastDayBeginningWith ⟨2024, 11, 6, by decide +kernel⟩ (10 * 12) = ⟨2034, 11, 5, by decide +kernel⟩ := by decide +kernel
example : (⟨2024, 11, 5, by decide +kernel⟩ : PlainDate).addDays 1 = ⟨2024, 11, 6, by decide +kernel⟩ ∧
    lastDayBeginningWith ⟨2024, 11, 6, by decide +kernel⟩ (10 * 12) = ⟨2034, 11, 5, by decide +kernel⟩ := by decide +kernel
example : (⟨2024, 11, 5, by decide +kernel⟩ : PlainDate).addDays 1 = ⟨2024, 11, 6, by decide +kernel⟩ ∧
    lastDayBeginningWith ⟨2024, 11, 6, by decide +kernel⟩ (10 * 12) = ⟨2034, 11, 5, by decide +kernel⟩ := by decide +kernel
example : (⟨2024, 11, 5, by decide +kernel⟩ : PlainDate).addDays 1 = ⟨2024, 11, 6, by decide +kernel⟩ ∧
    lastDayBeginningWith ⟨2024, 11, 6, by decide +kernel⟩ (10 * 12) = ⟨2034, 11, 5, by decide +kernel⟩ := by decide +kernel
example : (⟨2024, 11, 5, by decide +kernel⟩ : PlainDate).addDays 1 = ⟨2024, 11, 6, by decide +kernel⟩ ∧
    lastDayBeginningWith ⟨2024, 11, 6, by decide +kernel⟩ (10 * 12) = ⟨2034, 11, 5, by decide +kernel⟩ := by decide +kernel
