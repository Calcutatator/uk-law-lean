import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .welshPrimaryUnder1978 ⟨2011, 5, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2011, 5, 10, by decide +kernel⟩ .commencement (.namedDay ⟨2014, 10, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2014, 10, 1, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2011, 5, 10, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 2 0) .unconditional = .dated .commencement ⟨2011, 7, 10, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2011, 5, 10, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 2 0) .unconditional = .dated .commencement ⟨2011, 7, 10, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2011, 5, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2011, 1, 25, by decide +kernel⟩ .commencement (.daysFromAssent 14) .unconditional = .dated .commencement ⟨2011, 2, 8, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2011, 1, 25, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2011, 1, 25, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2011, 1, 25, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2011, 1, 25, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2011, 1, 26, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2011, 1, 25, by decide +kernel⟩ .commencement (.statutoryEvent (some ⟨2014, 4, 11, by decide +kernel⟩)) .unconditional = .dated .commencement ⟨2014, 4, 11, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2011, 1, 25, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2011, 2, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2011, 2, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2011, 2, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2011, 2, 10, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2011, 2, 11, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2011, 2, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2011, 2, 10, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2011, 2, 10, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2011, 3, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2011, 3, 16, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2011, 3, 16, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2011, 3, 16, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2011, 3, 16, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2011, 3, 16, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2011, 3, 16, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2011, 3, 16, by decide +kernel⟩ .commencement (.monthsFromAssent 6) .unconditional = .dated .commencement ⟨2011, 9, 16, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2011, 3, 22, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2011, 3, 22, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2011, 3, 22, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2011, 3, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2011, 3, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2011, 3, 29, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2011, 3, 29, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2011, 3, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2011, 3, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2011, 5, 3, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2011, 5, 4, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2011, 5, 3, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by
  decide +kernel
