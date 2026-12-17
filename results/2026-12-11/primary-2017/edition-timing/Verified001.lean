import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2017, 1, 31, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2017, 1, 31, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2017, 1, 31, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2017, 1, 31, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2017, 1, 31, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2017, 3, 31, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2017, 1, 31, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2017, 1, 31, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2017, 1, 31, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2017, 1, 31, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2017, 3, 31, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2017, 1, 31, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2017, 1, 31, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2017, 2, 23, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2017, 2, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2017, 2, 23, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2017, 2, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2017, 2, 23, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2017, 2, 23, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2017, 2, 23, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2017, 4, 27, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2017, 3, 13, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2017, 3, 13, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2017, 4, 27, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2017, 3, 8, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2017, 3, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2017, 4, 27, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2017, 5, 20, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2017, 5, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2017, 4, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2017, 4, 27, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2017, 4, 27, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2017, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2017, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2017, 4, 27, by decide +kernel⟩ .commencement (.namedDay ⟨2017, 3, 9, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2017, 3, 9, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2017, 4, 27, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2017, 6, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2017, 4, 27, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2017, 6, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2017, 4, 27, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2017, 4, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2017, 4, 27, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2017, 4, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2017, 4, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2017, 4, 27, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2017, 4, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2017, 4, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2017, 4, 27, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2017, 4, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2017, 4, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2017, 4, 27, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2017, 4, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2017, 4, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by
  decide +kernel
