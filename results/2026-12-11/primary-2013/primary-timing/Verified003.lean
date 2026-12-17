import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2013, 3, 26, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2013, 3, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 3, 26, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2012, 4, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2012, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 3, 26, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2012, 4, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2012, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 3, 26, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2011, 4, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2011, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 3, 26, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2011, 4, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2011, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 3, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2013, 3, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 3, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2013, 3, 26, by decide +kernel⟩ .commencement (.namedDay ⟨2014, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2014, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 3, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2013, 3, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2013, 5, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 3, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2013, 3, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2013, 5, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 3, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2013, 3, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 3, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2013, 3, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 3, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2013, 3, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2013, 3, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 4, 25, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2013, 4, 25, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2013, 4, 25, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 4, 25, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2013, 4, 25, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2013, 4, 25, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 4, 25, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2013, 4, 25, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 4, 25, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2013, 4, 25, by decide +kernel⟩ .temporalApplication (.daysFromAssent 1) .unconditional = .dated .temporalApplication ⟨2013, 4, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 4, 25, by decide +kernel⟩ .temporalApplication (.daysFromAssent 1) .unconditional = .dated .temporalApplication ⟨2013, 4, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 4, 25, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2013, 4, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 4, 25, by decide +kernel⟩ .temporalApplication (.statutoryEvent none) .unconditional = .eventUnobserved ∧
    readClause .parliamentAct ⟨2013, 4, 25, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2013, 4, 25, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2013, 4, 25, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2013, 4, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 4, 25, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2013, 6, 25, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 4, 25, by decide +kernel⟩ .commencement (.statutoryEvent none) .unconditional = .eventUnobserved ∧
    readClause .parliamentAct ⟨2013, 4, 25, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2013, 4, 25, by decide +kernel⟩ := by
  decide +kernel
