import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .northernIrelandAct ⟨2011, 5, 3, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2011, 5, 3, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2011, 5, 3, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2011, 5, 3, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2011, 5, 3, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2011, 5, 4, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2011, 5, 4, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2011, 5, 5, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2011, 5, 4, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2011, 7, 4, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2011, 5, 4, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2011, 5, 4, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2011, 5, 4, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2011, 5, 4, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2011, 5, 4, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2011, 5, 4, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2011, 5, 9, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 3 0) .unconditional = .dated .commencement ⟨2011, 8, 9, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2011, 7, 25, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2011, 7, 25, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2011, 7, 25, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 5, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2011, 5, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2011, 5, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2011, 2, 16, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2011, 2, 16, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2011, 2, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 3, 16, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2011, 3, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 3, 16, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2010, 11, 23, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2010, 11, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 3, 22, by decide +kernel⟩ .commencement (.namedDay ⟨2011, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2011, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 3, 22, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2011, 3, 22, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 3, 22, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2011, 3, 22, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 3, 22, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2011, 5, 22, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 3, 22, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2011, 3, 22, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2011, 6, 13, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2011, 6, 13, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 6, 13, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2011, 7, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2011, 7, 12, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2011, 7, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 7, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by
  decide +kernel
