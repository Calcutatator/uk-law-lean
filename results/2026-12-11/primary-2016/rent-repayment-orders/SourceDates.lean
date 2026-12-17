import UKLaw.Legislation.RentRepaymentOrders

open UKLaw.Legislation.RentRepaymentOrders Std.Time

example : originalStart = ⟨2017, 4, 6, by decide +kernel⟩ ∧
    banningOrderStart = ⟨2018, 4, 6, by decide +kernel⟩ ∧
    reformStart = ⟨2026, 5, 1, by decide +kernel⟩ ∧
    snapshotDay = ⟨2026, 12, 11, by decide +kernel⟩ ∧
    databaseOffenceStart = ⟨2026, 12, 15, by decide +kernel⟩ := by decide +kernel
