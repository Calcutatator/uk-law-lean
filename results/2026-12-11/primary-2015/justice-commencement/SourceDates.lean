import UKLaw.Legislation.NorthernIrelandJusticeCommencement

open UKLaw.Legislation.NorthernIrelandJusticeCommencement Std.Time

example : assentDay = ⟨2015, 7, 24, by decide +kernel⟩ ∧
    courtReorganisationDay = ⟨2016, 10, 31, by decide +kernel⟩ := by decide +kernel
