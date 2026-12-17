import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2015, 3, 3, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2015, 3, 3, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement (.namedDay ⟨2015, 3, 18, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2015, 3, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2015, 3, 23, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2015, 3, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2015, 3, 18, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2015, 3, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement (.namedDay ⟨2015, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2015, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement (.namedDay ⟨2015, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2015, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2015, 4, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2015, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2015, 4, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2015, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .temporalApplication (.daysFromAssent 0) .unconditional = .dated .temporalApplication ⟨2015, 3, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 12, 3, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 12, 3, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement (.namedDay ⟨2015, 6, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2015, 6, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 3) .unconditional = .dated .commencement ⟨2015, 6, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2015, 3, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2015, 5, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2015, 5, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2015, 3, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2015, 3, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2015, 3, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2015, 5, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2015, 5, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2015, 5, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2015, 3, 26, by decide +kernel⟩ := by
  decide +kernel
