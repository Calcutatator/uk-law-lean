import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2020, 11, 11, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2021, 1, 11, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 11, 11, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2020, 11, 11, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2020, 11, 11, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 11, 11, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2020, 11, 11, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 11, 11, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2020, 11, 11, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2020, 11, 11, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2020, 11, 11, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2021, 1, 11, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 11, 23, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2020, 11, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 11, 23, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2021, 1, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 11, 23, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2020, 11, 23, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2020, 11, 23, by decide +kernel⟩ .commencement (.namedDay ⟨2021, 3, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2021, 3, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 11, 23, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2020, 11, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 12, 14, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2020, 12, 14, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2020, 12, 14, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 12, 14, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2020, 12, 14, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 12, 17, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2020, 12, 17, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 12, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2021, 1, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2021, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 12, 17, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2020, 12, 17, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2020, 12, 17, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 12, 17, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2020, 12, 17, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2020, 12, 17, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 12, 31, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2020, 12, 31, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 12, 31, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by
  decide +kernel
