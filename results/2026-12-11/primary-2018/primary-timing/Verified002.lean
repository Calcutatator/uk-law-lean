import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2018, 3, 15, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2018, 3, 15, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2015, 4, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2015, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2018, 3, 15, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2017, 11, 22, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2017, 11, 22, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2018, 3, 15, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2018, 3, 15, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2018, 3, 28, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2018, 3, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2018, 3, 28, by decide +kernel⟩ .commencement (.namedDay ⟨2018, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2018, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2018, 3, 28, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2018, 3, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2018, 5, 10, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2018, 5, 10, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2018, 5, 10, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2018, 5, 10, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2018, 5, 10, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2018, 7, 10, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2018, 5, 10, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2018, 5, 10, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2018, 5, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2018, 5, 10, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2018, 7, 10, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2018, 5, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2018, 5, 10, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2018, 5, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2018, 5, 10, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2018, 5, 10, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2018, 5, 23, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2018, 5, 23, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2018, 5, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2018, 5, 23, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2018, 5, 23, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2018, 5, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2018, 5, 23, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2018, 5, 23, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2018, 5, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2018, 5, 23, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2018, 5, 23, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2018, 7, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2018, 6, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2018, 6, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2018, 6, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2018, 6, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2018, 6, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2018, 6, 26, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2018, 6, 26, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording := by
  decide +kernel
