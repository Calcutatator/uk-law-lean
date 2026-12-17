import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2023, 7, 20, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 7, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 7, 20, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 9, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 7, 20, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2023, 7, 20, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2023, 7, 20, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 7, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 7, 20, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 9, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 7, 20, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 7, 20, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 7, 20, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 7, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 7, 20, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2023, 7, 20, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 9, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 7, 20, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 7, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 9, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 9, 18, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 9, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 9, 18, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 9, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 9, 18, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 11, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 9, 18, by decide +kernel⟩ .commencement (.namedDay ⟨2024, 5, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2024, 5, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 9, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 9, 18, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 9, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 9, 18, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 11, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 9, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 9, 18, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2023, 9, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 9, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 9, 18, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 9, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 9, 18, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 11, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 9, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 9, 18, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 9, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 9, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 9, 18, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 9, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 9, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 9, 18, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 9, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 9, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by
  decide +kernel
