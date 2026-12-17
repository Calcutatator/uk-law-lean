import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .northernIrelandAct ⟨2012, 6, 1, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2012, 7, 20, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2012, 7, 20, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2012, 12, 11, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2012, 12, 19, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2012, 12, 19, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 12, 19, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2012, 3, 8, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2012, 3, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 3, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2012, 3, 27, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 2 0) .unconditional = .dated .commencement ⟨2012, 5, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 3, 27, by decide +kernel⟩ .deemedCommencement (.monthsAndDaysBeginningFromAssent 0 2 0) .unconditional = .dated .deemedCommencement ⟨2012, 5, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 3, 8, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2012, 3, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 3, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2012, 3, 8, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2012, 3, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 3, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2012, 3, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2012, 3, 8, by decide +kernel⟩ .deemedCommencement (.statutoryEvent (some ⟨1981, 5, 1, by decide +kernel⟩)) .unconditional = .dated .deemedCommencement ⟨1981, 5, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 3, 8, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2012, 3, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 3, 8, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2012, 5, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 3, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2012, 3, 8, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2012, 3, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 3, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2012, 3, 27, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2012, 3, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 3, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2012, 3, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2012, 5, 1, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 2 0) .unconditional = .dated .commencement ⟨2012, 7, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 5, 1, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2012, 5, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 5, 1, by decide +kernel⟩ .temporalApplication (.statutoryEvent (some ⟨2013, 10, 31, by decide +kernel⟩)) .unconditional = .dated .temporalApplication ⟨2013, 10, 31, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 5, 1, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2012, 5, 1, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2012, 5, 1, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2012, 7, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 5, 1, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2012, 5, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 5, 1, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2012, 5, 1, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2012, 5, 1, by decide +kernel⟩ := by
  decide +kernel
