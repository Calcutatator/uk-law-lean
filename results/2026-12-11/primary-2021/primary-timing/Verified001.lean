import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .scottishParliamentAct ⟨2021, 4, 23, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2021, 4, 24, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2021, 4, 23, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2021, 4, 24, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2021, 4, 23, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2021, 4, 23, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2021, 4, 24, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2021, 4, 23, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2021, 4, 23, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .scottishParliamentAct ⟨2021, 5, 5, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2021, 5, 6, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2021, 5, 5, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2021, 5, 5, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2021, 5, 6, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2021, 5, 5, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2021, 5, 5, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2021, 5, 6, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2021, 5, 5, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .scottishParliamentAct ⟨2021, 8, 4, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .scottishParliamentAct ⟨2021, 8, 4, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2021, 8, 5, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2021, 11, 15, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2021, 11, 16, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2021, 11, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2021, 3, 1, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2021, 3, 2, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2021, 3, 1, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2021, 3, 2, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2021, 3, 1, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2021, 3, 2, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2021, 3, 1, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2021, 3, 2, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2021, 3, 1, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2021, 3, 22, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .northernIrelandAct ⟨2021, 3, 22, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .northernIrelandAct ⟨2021, 3, 23, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2021, 3, 23, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2021, 8, 4, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2021, 8, 4, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2021, 8, 9, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2021, 8, 10, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2021, 8, 9, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2021, 8, 26, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2021, 8, 27, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2021, 8, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2021, 8, 26, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2021, 8, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 4, 29, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2021, 4, 29, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2021, 4, 29, by decide +kernel⟩ := by
  decide +kernel
