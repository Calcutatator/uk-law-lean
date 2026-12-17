import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 4, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2022, 6, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 4, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 4, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2022, 6, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2022, 6, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2022, 6, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 4, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2022, 6, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 4, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement (.namedDay ⟨2022, 7, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2022, 7, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2022, 6, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement (.monthsFromAssent 3) .unconditional = .dated .commencement ⟨2022, 7, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 4, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2022, 6, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 4, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 4, 28, by decide +kernel⟩ := by
  decide +kernel
