import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2013, 1, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2013, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2013, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2013, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2013, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2013, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2013, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2013, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2013, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2013, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 10, 31, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2012, 10, 31, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 10, 31, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2012, 10, 31, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 10, 31, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2012, 10, 31, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2012, 10, 31, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 12, 19, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2012, 12, 19, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2012, 12, 19, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 12, 19, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2013, 2, 19, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 12, 19, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2012, 12, 19, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2012, 12, 19, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2012, 12, 19, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 12, 19, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 2 0) .unconditional = .dated .commencement ⟨2013, 2, 19, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 12, 19, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2012, 12, 19, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2012, 12, 19, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 12, 19, by decide +kernel⟩ .commencement (.namedDay ⟨2013, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2013, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 12, 19, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2012, 12, 19, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 12, 19, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2012, 12, 19, by decide +kernel⟩ := by
  decide +kernel
