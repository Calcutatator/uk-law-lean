import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2025, 10, 27, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2025, 1, 16, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 1, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 1, 16, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 1, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 1, 16, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2025, 1, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 2, 24, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 2, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 2, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2025, 2, 24, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 2, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 2, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2025, 2, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2025, 2, 24, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2025, 4, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 3, 11, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2025, 3, 11, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 3, 11, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2025, 5, 11, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 3, 20, by decide +kernel⟩ .commencement (.namedDay ⟨2025, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2025, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 3, 20, by decide +kernel⟩ .commencement (.namedDay ⟨2025, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2025, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 3, 20, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2024, 10, 30, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2024, 10, 30, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 3, 20, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2024, 10, 30, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2024, 10, 30, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 3, 20, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2024, 10, 30, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2024, 10, 30, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 3, 20, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2024, 10, 30, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2024, 10, 30, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 3, 20, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2024, 10, 30, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2024, 10, 30, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 3, 20, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2025, 2, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2025, 2, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 3, 20, by decide +kernel⟩ .commencement (.namedDay ⟨2025, 5, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2025, 5, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 3, 20, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2024, 10, 30, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2024, 10, 30, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 3, 20, by decide +kernel⟩ .commencement (.namedDay ⟨2025, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2025, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 3, 20, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2024, 10, 30, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2024, 10, 30, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 3, 20, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2024, 11, 7, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2024, 11, 7, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 3, 20, by decide +kernel⟩ .commencement (.namedDay ⟨2025, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2025, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 4, 3, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 4, 3, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 4, 3, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 4, 3, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 4, 3, by decide +kernel⟩ .commencement (.namedDay ⟨2025, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2025, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 4, 3, by decide +kernel⟩ .commencement (.namedDay ⟨2025, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2025, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 4, 3, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2026, 4, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2026, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 4, 3, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2025, 4, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2025, 4, 1, by decide +kernel⟩ := by
  decide +kernel
