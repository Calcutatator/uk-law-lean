import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2022, 3, 10, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2022, 3, 10, by decide +kernel⟩ .commencement (.namedDay ⟨2022, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2022, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 3, 10, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2022, 5, 10, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 3, 10, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 3, 10, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 3, 10, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2022, 5, 10, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 3, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 3, 10, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 3, 10, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 3, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 3, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 3, 15, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 3, 15, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 3, 24, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 3, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 3, 24, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2022, 3, 24, by decide +kernel⟩ .commencement (.namedDay ⟨2022, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2022, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 3, 24, by decide +kernel⟩ .commencement (.namedDay ⟨2021, 11, 10, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2021, 11, 10, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 3, 31, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 3, 31, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 3, 31, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 3, 31, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 3, 31, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 3, 31, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2022, 5, 31, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 3, 31, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 3, 31, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 3, 31, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 3, 31, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2022, 5, 31, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 3, 31, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2022, 3, 31, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2022, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2022, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 3, 31, by decide +kernel⟩ .commencement (.namedDay ⟨2023, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2023, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2022, 6, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2022, 6, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 4, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement (.monthsFromAssent 3) .unconditional = .dated .commencement ⟨2022, 7, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement (.monthsFromAssent 6) .unconditional = .dated .commencement ⟨2022, 10, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by
  decide +kernel
