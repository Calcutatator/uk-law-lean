import UKLaw.Interpretation.EventCommencement

open UKLaw.Interpretation.EventCommencement

-- uksi/2024/1108/regulation/3
example : activation ⟨2025, 9, 1, by decide +kernel⟩ (some ⟨2025, 3, 13, by decide +kernel⟩) ⟨2026, 12, 11, by decide +kernel⟩ =
    .revokedBeforeStart := by decide +kernel

-- uksi/2024/32/regulation/3
example : activation ⟨2024, 1, 31, by decide +kernel⟩ (some ⟨2024, 1, 30, by decide +kernel⟩) ⟨2026, 12, 11, by decide +kernel⟩ =
    .revokedBeforeStart := by decide +kernel

-- uksi/2024/566/regulation/2
example : activation ⟨2024, 8, 1, by decide +kernel⟩ (some ⟨2024, 7, 25, by decide +kernel⟩) ⟨2026, 12, 11, by decide +kernel⟩ =
    .revokedBeforeStart := by decide +kernel

-- uksi/2024/566/regulation/3
example : activation ⟨2025, 9, 1, by decide +kernel⟩ (some ⟨2024, 7, 25, by decide +kernel⟩) ⟨2026, 12, 11, by decide +kernel⟩ =
    .revokedBeforeStart := by decide +kernel

-- uksi/2024/714/regulation/2
example : activation ⟨2024, 10, 1, by decide +kernel⟩ (some ⟨2024, 9, 18, by decide +kernel⟩) ⟨2026, 12, 11, by decide +kernel⟩ =
    .revokedBeforeStart := by decide +kernel
