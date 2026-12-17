import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2010, 12, 16, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 12, 16, by decide +kernel⟩ .commencement (.namedDay ⟨2011, 1, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2011, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 12, 16, by decide +kernel⟩ .commencement (.namedDay ⟨2011, 1, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2011, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 12, 16, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2006, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2006, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 12, 16, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2006, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2006, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 12, 16, by decide +kernel⟩ .temporalApplication .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 12, 16, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 12, 16, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 12, 16, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 12, 16, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2010, 12, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 12, 16, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 12, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 12, 16, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 2 0) .unconditional = .dated .commencement ⟨2011, 2, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 12, 16, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 12, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 12, 16, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 2 0) .unconditional = .dated .commencement ⟨2011, 2, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 12, 16, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 12, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 12, 16, by decide +kernel⟩ .conditionalExpiry (.monthsAndDaysBeginningFromAssent 0 12 0) .unconditional = .dated .conditionalExpiry ⟨2011, 12, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 12, 16, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2010, 12, 17, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 12, 16, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 12, 16, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 12, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 12, 21, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2010, 12, 21, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 3, 3, by decide +kernel⟩ .commencement (.namedDay ⟨2010, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2010, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 3, 3, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 3, 3, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 3, 3, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2010, 4, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2010, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 12, 21, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 12, 21, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 12, 21, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 1 0) .unconditional = .dated .commencement ⟨2011, 1, 21, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 12, 21, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 12, 21, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 3, 18, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2010, 3, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 3, 18, by decide +kernel⟩ .temporalApplication (.statutoryEvent (some ⟨2009, 12, 16, by decide +kernel⟩)) .unconditional = .dated .temporalApplication ⟨2009, 12, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 3, 18, by decide +kernel⟩ .temporalApplication (.daysFromAssent 0) .unconditional = .dated .temporalApplication ⟨2010, 3, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 3, 18, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2010, 2, 25, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2010, 2, 25, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 3, 18, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2009, 11, 24, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2009, 11, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 3, 18, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 3, 18, by decide +kernel⟩ := by
  decide +kernel
