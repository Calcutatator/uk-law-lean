import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2019, 3, 15, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2019, 3, 15, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 3, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2019, 5, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 3, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2019, 3, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 3, 26, by decide +kernel⟩ .commencement (.namedDay ⟨2019, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2019, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 3, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2019, 5, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 3, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2019, 3, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 4, 8, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2019, 6, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 4, 8, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2019, 4, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 5, 16, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2019, 5, 16, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2019, 5, 16, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2019, 5, 16, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2019, 5, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 5, 16, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2019, 5, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 7, 4, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2019, 7, 4, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 7, 24, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2019, 7, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 7, 24, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2019, 7, 24, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2019, 7, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 7, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2019, 7, 24, by decide +kernel⟩ .commencement (.namedDay ⟨2020, 1, 20, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2020, 1, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 9, 9, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2019, 11, 9, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 9, 9, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2019, 9, 9, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 10, 8, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2019, 10, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 10, 8, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2019, 10, 8, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2019, 10, 8, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2019, 10, 8, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2019, 10, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 10, 31, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2019, 10, 31, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 11, 5, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2019, 11, 5, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 11, 5, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by
  decide +kernel
