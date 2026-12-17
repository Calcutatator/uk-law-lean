import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2011, 7, 12, by decide +kernel⟩ .earliestAppointment (.monthsAndDaysBeginningFromAssent 0 3 0) .unconditional = .dated .earliestAppointment ⟨2011, 10, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 7, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2011, 7, 12, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2011, 7, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 7, 12, by decide +kernel⟩ .deemedCommencement (.statutoryEvent none) .unconditional = .eventUnobserved ∧
    readClause .parliamentAct ⟨2011, 7, 19, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2011, 7, 19, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 7, 19, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2011, 4, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2011, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 7, 19, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2011, 4, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2011, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 7, 19, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2011, 3, 28, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2011, 3, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 7, 19, by decide +kernel⟩ .commencement (.namedDay ⟨2011, 10, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2011, 10, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 7, 19, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2011, 3, 23, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2011, 3, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 7, 19, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2011, 3, 23, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2011, 3, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 7, 19, by decide +kernel⟩ .commencement (.namedDay ⟨2012, 1, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2012, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 7, 19, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2011, 3, 31, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2011, 3, 31, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 7, 19, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2011, 7, 19, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2011, 7, 19, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2011, 3, 23, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2011, 3, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 7, 19, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2011, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2011, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 7, 19, by decide +kernel⟩ .commencement (.statutoryEvent (some ⟨2011, 7, 24, by decide +kernel⟩)) .unconditional = .dated .commencement ⟨2011, 7, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 7, 19, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2011, 7, 19, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2010, 2, 24, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2010, 2, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 7, 19, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2011, 7, 19, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 7, 19, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2011, 3, 24, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2011, 3, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 7, 19, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2011, 7, 19, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 7, 19, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2011, 9, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2011, 9, 15, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2011, 9, 15, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 9, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2011, 9, 15, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2011, 9, 15, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 10, 18, by decide +kernel⟩ .commencement (.namedDay ⟨2012, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2012, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 10, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2011, 10, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2011, 10, 18, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2011, 12, 18, by decide +kernel⟩ := by
  decide +kernel
