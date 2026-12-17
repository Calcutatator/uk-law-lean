import UKLaw.Legislation.BuildingDefects

open UKLaw.BuildingDefects Std.Time

example : buildingSafetyAssent = ⟨2022, 4, 28, by decide +kernel⟩ ∧ reformDay = ⟨2022, 6, 28, by decide +kernel⟩ := by decide +kernel
