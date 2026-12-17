import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2026, 1, 22, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2026, 1, 22, by decide +kernel⟩ .commencement (.namedDay ⟨2026, 3, 22, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2026, 3, 22, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2026, 3, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .commencement (.namedDay ⟨2026, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2026, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .commencement (.namedDay ⟨2026, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2026, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .commencement (.namedDay ⟨2026, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2026, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .commencement (.namedDay ⟨2031, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2031, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .commencement (.namedDay ⟨2026, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2026, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2025, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2025, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2025, 12, 2, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2025, 12, 2, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2025, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2025, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2025, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2025, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2027, 4, 6, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2027, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2025, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2025, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2025, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2025, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2025, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2025, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .commencement (.namedDay ⟨2026, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2026, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2026, 2, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2026, 2, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .commencement (.namedDay ⟨2026, 10, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2026, 10, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .commencement (.namedDay ⟨2026, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2026, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2026, 3, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .commencement (.namedDay ⟨2027, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2027, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2026, 3, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .commencement (.namedDay ⟨2026, 10, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2026, 10, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2026, 10, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2026, 10, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2026, 5, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .commencement (.namedDay ⟨2027, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2027, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2027, 1, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2027, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 18, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2026, 5, 18, by decide +kernel⟩ := by
  decide +kernel
