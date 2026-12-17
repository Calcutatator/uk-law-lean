import UKLaw.Interpretation.Periods

open Std.Time UKLaw.Interpretation.Periods

example : (⟨2026, 9, 9, by decide +kernel⟩ : PlainDate).addDays 1 = ⟨2026, 9, 10, by decide +kernel⟩ ∧
    lastDayBeginningWith ⟨2026, 9, 10, by decide +kernel⟩ (10 * 12) = ⟨2036, 9, 9, by decide +kernel⟩ := by decide +kernel
example : (⟨2026, 3, 18, by decide +kernel⟩ : PlainDate).addDays 1 = ⟨2026, 3, 19, by decide +kernel⟩ ∧
    lastDayBeginningWith ⟨2026, 3, 19, by decide +kernel⟩ (10 * 12) = ⟨2036, 3, 18, by decide +kernel⟩ := by decide +kernel
example : (⟨2026, 1, 29, by decide +kernel⟩ : PlainDate).addDays 1 = ⟨2026, 1, 30, by decide +kernel⟩ ∧
    lastDayBeginningWith ⟨2026, 1, 30, by decide +kernel⟩ (10 * 12) = ⟨2036, 1, 29, by decide +kernel⟩ := by decide +kernel
