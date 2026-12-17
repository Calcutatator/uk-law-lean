import UKLaw.Legislation.TraffickingOffenceSchedule

open UKLaw.Legislation.TraffickingDefences Std.Time

example : englandWalesStart = ⟨2015, 7, 31, by decide +kernel⟩ ∧
    northernIrelandAssent = ⟨2015, 1, 13, by decide +kernel⟩ ∧
    scotlandInstructionsStart = ⟨2016, 5, 31, by decide +kernel⟩ ∧
    northernIrelandAmendmentAssent = ⟨2022, 4, 27, by decide +kernel⟩ ∧
    reviewedScottishInstructionsEdition = ⟨2024, 1, 15, by decide +kernel⟩ ∧
    northernIrelandStart ≠ ⟨2015, 1, 13, by decide +kernel⟩ ∧
    northernIrelandAmendmentStart ≠ ⟨2022, 4, 27, by decide +kernel⟩ ∧
    asEnacted.length = 132 ∧
    onAuditDay.length = 179 := by decide +kernel
