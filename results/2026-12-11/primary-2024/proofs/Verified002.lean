import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2024, 2, 22, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2024, 1, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2024, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2024, 2, 22, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2024, 3, 20, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2024, 3, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2024, 3, 20, by decide +kernel⟩ .commencement (.namedDay ⟨2024, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2024, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2024, 3, 20, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2024, 3, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2024, 3, 20, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2024, 3, 20, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2024, 4, 25, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2024, 6, 25, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2024, 4, 25, by decide +kernel⟩ .commencement (.statutoryEvent none) .unconditional = .eventUnobserved ∧
    readClause .parliamentAct ⟨2024, 4, 25, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2024, 4, 25, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2024, 4, 25, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2024, 5, 20, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2024, 5, 20, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2024, 5, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2024, 5, 20, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2024, 5, 20, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2024, 5, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2024, 5, 24, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2024, 4, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2024, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2024, 5, 24, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2024, 4, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2024, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2024, 5, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2024, 5, 24, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2024, 5, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2024, 5, 24, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2024, 7, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2024, 5, 24, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2024, 5, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2024, 5, 24, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2024, 5, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2024, 5, 24, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2024, 7, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2024, 5, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2024, 5, 24, by decide +kernel⟩ .commencement (.monthsFromAssent 3) .unconditional = .dated .commencement ⟨2024, 8, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2024, 5, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2024, 5, 24, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2024, 5, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2024, 5, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2024, 5, 24, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2024, 7, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2024, 5, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2024, 5, 24, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2024, 7, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2024, 5, 24, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2024, 5, 24, by decide +kernel⟩ := by
  decide +kernel
