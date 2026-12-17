import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2009, 4, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2009, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement (.namedDay ⟨2010, 9, 24, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2010, 9, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2010, 9, 24, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2010, 9, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2010, 4, 6, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2010, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .temporalApplication .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2010, 4, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2010, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2010, 4, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 4, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 4, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 4, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 2, 10, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 2, 10, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 12 0) .unconditional = .dated .commencement ⟨2011, 4, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 2 0) .unconditional = .dated .commencement ⟨2010, 6, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 2 0) .unconditional = .dated .commencement ⟨2010, 6, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 4, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 2 0) .unconditional = .dated .commencement ⟨2010, 6, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 4, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 4, 8, by decide +kernel⟩ := by
  decide +kernel
