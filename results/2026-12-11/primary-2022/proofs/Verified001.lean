import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .northernIrelandAct ⟨2022, 3, 30, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 3, 31, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2022, 3, 30, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2022, 3, 30, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 3, 31, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2022, 3, 30, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 3, 31, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2022, 3, 30, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 3, 31, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2022, 3, 30, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2022, 3, 30, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2009, 3, 27, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2009, 3, 27, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2022, 3, 30, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .northernIrelandAct ⟨2022, 3, 30, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 3, 31, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2022, 4, 26, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .northernIrelandAct ⟨2022, 4, 26, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 4, 27, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2022, 4, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2022, 4, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 6) .unconditional = .dated .commencement ⟨2022, 10, 26, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2022, 4, 26, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 4, 27, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2022, 4, 26, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 4, 27, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2022, 4, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2022, 4, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2022, 4, 27, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 4, 28, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2022, 4, 27, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 4, 28, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2022, 4, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2022, 4, 27, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 4, 28, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2022, 4, 27, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .northernIrelandAct ⟨2022, 4, 27, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 4, 28, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2022, 4, 27, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .northernIrelandAct ⟨2022, 4, 27, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .northernIrelandAct ⟨2022, 4, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2022, 4, 27, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 4, 28, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2022, 4, 27, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 4, 28, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2022, 5, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2022, 5, 12, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .northernIrelandAct ⟨2022, 5, 12, by decide +kernel⟩ .commencement (.monthsFromAssent 24) .unconditional = .dated .commencement ⟨2024, 5, 12, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2022, 5, 12, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 5, 13, by decide +kernel⟩ := by
  decide +kernel
