import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .scottishParliamentAct ⟨2010, 4, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2010, 5, 26, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 9 0) .unconditional = .dated .commencement ⟨2011, 2, 26, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2010, 5, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 5, 26, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2010, 2, 10, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 2 0) .unconditional = .dated .commencement ⟨2010, 4, 10, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2010, 2, 10, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 2, 10, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2010, 2, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2010, 3, 17, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 2 0) .unconditional = .dated .commencement ⟨2010, 5, 17, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2010, 3, 17, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2010, 5, 11, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 2 0) .unconditional = .dated .commencement ⟨2010, 7, 11, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2010, 5, 11, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2010, 7, 21, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2010, 7, 22, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2010, 7, 21, by decide +kernel⟩ .commencement (.statutoryEvent (some ⟨2010, 9, 24, by decide +kernel⟩)) .unconditional = .dated .commencement ⟨2010, 9, 24, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2010, 11, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2010, 12, 15, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 12, 15, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2010, 12, 15, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 2 0) .unconditional = .dated .commencement ⟨2011, 2, 15, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2010, 12, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2010, 12, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2010, 12, 15, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 2 0) .unconditional = .dated .commencement ⟨2011, 2, 15, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2010, 1, 22, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2010, 6, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2010, 6, 28, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2010, 6, 28, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2010, 8, 2, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2010, 8, 2, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2010, 8, 3, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2010, 8, 13, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 8, 13, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2010, 8, 13, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2010, 8, 13, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2010, 8, 14, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2010, 8, 13, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2010, 12, 15, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2011, 2, 15, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2010, 12, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2010, 1, 22, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 1, 22, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2010, 1, 22, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2010, 2, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by
  decide +kernel
