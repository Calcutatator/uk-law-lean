import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2023, 3, 23, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 3, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 3, 23, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 3, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 3, 23, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 3, 23, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 3, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 3, 23, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 5, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 5, 2, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 7, 2, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 5, 2, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 5, 2, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 5, 2, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 5, 2, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 5, 2, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 5, 2, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 5, 2, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 5, 2, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 5, 2, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 5, 2, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 5, 2, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 5, 2, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 5, 2, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 7, 2, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 5, 2, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 5, 11, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 5, 11, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 5, 11, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 7, 11, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 5, 11, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 5, 24, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 7, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 5, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 5, 24, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 5, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 5, 24, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 7, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 5, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 5, 24, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 5, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 5, 24, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 5, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 6, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 6, 29, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 8, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 6, 29, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 6, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 6, 29, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2023, 6, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 6, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 6, 29, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording := by
  decide +kernel
