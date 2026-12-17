import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2023, 12, 18, by decide +kernel⟩ .commencement (.namedDay ⟨2024, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2024, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 12, 18, by decide +kernel⟩ .commencement (.namedDay ⟨2024, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2024, 4, 6, by decide +kernel⟩ := by
  decide +kernel
