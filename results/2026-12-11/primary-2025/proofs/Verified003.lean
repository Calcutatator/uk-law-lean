import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2025, 4, 12, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 4, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 5, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2025, 5, 15, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 5, 15, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 5, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2025, 5, 15, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 5, 15, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 6, 19, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2025, 6, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 6, 19, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2024, 1, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2024, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 6, 19, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2025, 6, 19, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 6, 19, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 6, 19, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2025, 8, 19, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 6, 19, by decide +kernel⟩ .commencement (.statutoryEvent none) .unconditional = .eventUnobserved ∧
    readClause .parliamentAct ⟨2025, 7, 21, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2025, 7, 21, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 7, 21, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2025, 7, 21, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 7, 21, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 7, 21, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2025, 7, 21, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 7, 21, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 9, 3, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2025, 9, 3, by decide +kernel⟩ .commencement (.namedDay ⟨2026, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2026, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 9, 3, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 9, 3, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 9, 3, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2025, 10, 27, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 10, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 10, 27, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2025, 12, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 10, 27, by decide +kernel⟩ .commencement (.monthsFromAssent 6) .unconditional = .dated .commencement ⟨2026, 4, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 10, 27, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 10, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 10, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2025, 10, 27, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2025, 10, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2025, 10, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2025, 10, 27, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2025, 12, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 10, 27, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 10, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 10, 27, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 10, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 10, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by
  decide +kernel
