import UKLaw.Interpretation.EventCommencement

open Std.Time UKLaw.Interpretation

theorem firstRevokingRuleEndedBeforeItsScheduledRevocation :
    EventCommencement.activation ⟨2014, 1, 7, by decide +kernel⟩ (some ⟨2013, 6, 20, by decide +kernel⟩) ⟨2026, 12, 11, by decide +kernel⟩ = .revokedBeforeStart ∧
    (⟨2014, 1, 7, by decide +kernel⟩ : PlainDate) = ⟨2014, 1, 7, by decide +kernel⟩ ∧
    (compare (⟨2007, 5, 20, by decide +kernel⟩ : PlainDate) ⟨2013, 6, 20, by decide +kernel⟩).isLE = true ∧
    (compare (⟨2013, 6, 20, by decide +kernel⟩ : PlainDate) ⟨2014, 1, 7, by decide +kernel⟩).isLE = true := by decide +kernel
