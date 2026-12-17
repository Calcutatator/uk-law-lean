import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 4, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 2 0) .unconditional = .dated .commencement ⟨2010, 6, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 4, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 2 0) .unconditional = .dated .commencement ⟨2010, 6, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 4, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 2 0) .unconditional = .dated .commencement ⟨2010, 6, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 4, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 2, 10, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2010, 2, 10, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 7, 29, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2010, 7, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 7, 29, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2010, 6, 21, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2010, 6, 21, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 7, 27, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2010, 7, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 7, 27, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2011, 1, 4, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2011, 1, 4, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 7, 27, by decide +kernel⟩ .commencement (.statutoryEvent (some ⟨2010, 7, 27, by decide +kernel⟩)) .unconditional = .dated .commencement ⟨2010, 7, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 7, 27, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 7, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 7, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 12, 16, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2010, 12, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 12, 16, by decide +kernel⟩ .commencement (.namedDay ⟨2011, 1, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2011, 1, 1, by decide +kernel⟩ := by
  decide +kernel
