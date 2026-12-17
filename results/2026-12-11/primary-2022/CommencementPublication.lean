import UKLaw.Interpretation.PrimaryCommencement

open UKLaw.Interpretation.PrimaryCommencement Std.Time

example : readTiming .parliamentAct ⟨2022, 3, 31, by decide +kernel⟩ .commencement (.monthsFromAssent 2) = .dated .commencement ⟨2022, 5, 31, by decide +kernel⟩ ∧ (⟨2022, 5, 31, by decide +kernel⟩ : PlainDate) ≠ ⟨2022, 6, 1, by decide +kernel⟩ := by decide +kernel

example : readTiming .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement (.monthsFromAssent 2) = .dated .commencement ⟨2022, 6, 28, by decide +kernel⟩ ∧ (⟨2022, 6, 28, by decide +kernel⟩ : PlainDate) ≠ ⟨2022, 4, 28, by decide +kernel⟩ := by decide +kernel
