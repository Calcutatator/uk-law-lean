import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .welshAct ⟨2022, 9, 8, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 9, 9, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2022, 9, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshAct ⟨2022, 9, 8, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 9, 9, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2022, 3, 3, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 3, 4, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2022, 3, 3, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2022, 5, 3, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2022, 3, 23, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 3, 24, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2022, 3, 23, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 3, 24, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2022, 7, 19, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 7, 20, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2022, 7, 26, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 7, 27, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2022, 7, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2022, 7, 26, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 7, 27, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2022, 7, 28, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 7, 29, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2022, 8, 10, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .scottishParliamentAct ⟨2022, 8, 10, by decide +kernel⟩ .commencement (.namedDay ⟨2022, 9, 24, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2022, 9, 24, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2022, 8, 10, by decide +kernel⟩ .commencement (.namedDay ⟨2022, 9, 24, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2022, 9, 24, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2022, 8, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2022, 8, 10, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 8, 11, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2022, 8, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2022, 10, 27, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 10, 28, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2022, 2, 2, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 2, 3, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2022, 2, 2, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2022, 2, 2, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 2, 3, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2022, 2, 2, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2022, 2, 2, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 2, 2, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2022, 2, 2, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .northernIrelandAct ⟨2022, 2, 2, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .northernIrelandAct ⟨2022, 2, 2, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .northernIrelandAct ⟨2022, 3, 7, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 3, 8, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2022, 3, 7, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2022, 3, 21, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 3, 22, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2022, 3, 21, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2022, 3, 21, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by
  decide +kernel
