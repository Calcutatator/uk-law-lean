import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2010, 3, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 3, 18, by decide +kernel⟩ .commencement (.namedDay ⟨2010, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2010, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 3, 18, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 3, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 3, 18, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2010, 4, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2010, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 3, 18, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2010, 7, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2010, 7, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 3, 25, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 3, 25, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 3, 25, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 2 0) .unconditional = .dated .commencement ⟨2010, 5, 25, by decide +kernel⟩ := by
  decide +kernel
