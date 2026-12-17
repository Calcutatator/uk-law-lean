import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2021, 4, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2021, 4, 29, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2021, 6, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 4, 29, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2021, 4, 29, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2021, 4, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 4, 29, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2021, 4, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 4, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2021, 6, 10, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2020, 7, 21, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2020, 7, 21, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 6, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2021, 6, 10, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2022, 4, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2022, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 6, 10, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2021, 6, 10, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 6, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2021, 6, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2021, 7, 19, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2021, 7, 19, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 7, 19, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2021, 4, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2021, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 10, 20, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2021, 10, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 10, 20, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2021, 10, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 11, 9, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2021, 11, 9, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 11, 9, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2022, 1, 9, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 11, 9, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2021, 11, 9, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2021, 11, 9, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2021, 11, 9, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2021, 11, 17, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2021, 11, 17, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 11, 17, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2021, 11, 17, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2021, 11, 17, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 12, 15, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2021, 12, 15, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 12, 15, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2021, 12, 15, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 12, 15, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2021, 12, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2021, 12, 15, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2021, 12, 15, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 12, 15, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2022, 2, 15, by decide +kernel⟩ := by
  decide +kernel
