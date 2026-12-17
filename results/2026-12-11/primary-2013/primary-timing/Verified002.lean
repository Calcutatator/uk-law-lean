import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2013, 2, 28, by decide +kernel⟩ .temporalApplication (.statutoryEvent none) .unconditional = .eventUnobserved ∧
    readClause .parliamentAct ⟨2013, 2, 28, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2013, 2, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 2, 28, by decide +kernel⟩ .temporalApplication (.statutoryEvent none) .unconditional = .eventUnobserved ∧
    readClause .parliamentAct ⟨2013, 2, 28, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2013, 2, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 2, 28, by decide +kernel⟩ .temporalApplication (.statutoryEvent none) .unconditional = .eventUnobserved ∧
    readClause .parliamentAct ⟨2013, 2, 28, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2013, 2, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 2, 28, by decide +kernel⟩ .temporalApplication (.statutoryEvent none) .unconditional = .eventUnobserved ∧
    readClause .parliamentAct ⟨2013, 12, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2013, 12, 18, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 2 0) .unconditional = .dated .commencement ⟨2014, 2, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 12, 18, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 2 0) .unconditional = .dated .commencement ⟨2014, 2, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 12, 18, by decide +kernel⟩ .commencement (.daysFromAssent 28) .unconditional = .dated .commencement ⟨2014, 1, 15, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 12, 18, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2013, 12, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 1, 31, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2013, 1, 31, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 1, 31, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2013, 1, 31, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2013, 1, 31, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 1, 31, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2013, 1, 31, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 1, 31, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2013, 1, 31, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2013, 1, 31, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2013, 1, 31, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2013, 1, 31, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 1, 31, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2013, 1, 31, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2013, 3, 31, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 1, 31, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2013, 1, 31, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 2, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2013, 2, 28, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2013, 2, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 2, 28, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2013, 4, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 2, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2013, 2, 28, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2013, 2, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 2, 28, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2013, 2, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 2, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2013, 2, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2013, 2, 28, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2013, 2, 28, by decide +kernel⟩ := by
  decide +kernel
