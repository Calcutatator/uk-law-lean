import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 12, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 10, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 12, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 10, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 12, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 12, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 10, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 10, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 12, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 12, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 12, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 12, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 10, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 12, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 10, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 10, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 12, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 12, 18, by decide +kernel⟩ .commencement (.namedDay ⟨2024, 1, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2024, 1, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 12, 18, by decide +kernel⟩ .commencement (.namedDay ⟨2024, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2024, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 12, 18, by decide +kernel⟩ .commencement (.namedDay ⟨2024, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2024, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 12, 18, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2023, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2023, 4, 6, by decide +kernel⟩ := by
  decide +kernel
