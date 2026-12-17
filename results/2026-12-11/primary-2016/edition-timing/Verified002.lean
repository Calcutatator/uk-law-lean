import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .northernIrelandAct ⟨2016, 1, 29, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2016, 1, 30, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2016, 1, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2016, 2, 19, by decide +kernel⟩ .commencement (.namedDay ⟨2016, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2016, 4, 1, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2016, 2, 19, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2016, 2, 20, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2016, 2, 19, by decide +kernel⟩ .commencement (.namedDay ⟨2016, 10, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2016, 10, 1, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2016, 2, 19, by decide +kernel⟩ .commencement (.namedDay ⟨2017, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2017, 4, 1, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2016, 2, 19, by decide +kernel⟩ .commencement (.namedDay ⟨2018, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2018, 4, 1, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2016, 2, 19, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2016, 2, 29, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2016, 2, 29, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2016, 2, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2016, 3, 11, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2016, 3, 11, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2016, 3, 12, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2016, 3, 23, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .northernIrelandAct ⟨2016, 3, 23, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2016, 3, 23, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2016, 3, 23, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .northernIrelandAct ⟨2016, 3, 23, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2016, 3, 23, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2016, 4, 11, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2016, 4, 12, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2016, 4, 11, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2016, 4, 12, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2016, 4, 11, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2016, 4, 11, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2016, 4, 22, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2016, 4, 23, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2016, 4, 22, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2016, 4, 22, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2016, 4, 23, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2016, 4, 22, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2016, 4, 22, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2016, 6, 22, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2016, 5, 9, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .northernIrelandAct ⟨2016, 5, 9, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2016, 5, 10, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2016, 5, 9, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2016, 5, 9, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .northernIrelandAct ⟨2016, 5, 9, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2016, 5, 10, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2016, 5, 12, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2016, 5, 13, by decide +kernel⟩ := by
  decide +kernel
