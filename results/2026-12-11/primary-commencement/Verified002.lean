import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .scottishParliamentAct ⟨2026, 2, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2026, 3, 11, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 3, 12, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2026, 3, 11, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2026, 3, 12, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 3, 13, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2026, 3, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2026, 3, 25, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 3, 26, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2026, 3, 25, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2026, 3, 25, by decide +kernel⟩ .commencement (.namedDay ⟨2026, 10, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2026, 10, 1, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2026, 3, 31, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 4, 1, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2026, 4, 2, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 4, 3, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2026, 4, 2, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2026, 2, 19, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2026, 2, 19, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 2, 20, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2026, 10, 26, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 10, 27, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2026, 10, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2026, 11, 30, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 12, 1, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2026, 11, 30, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2026, 2, 25, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2026, 2, 25, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 2, 26, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2026, 3, 20, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2026, 3, 20, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2026, 5, 6, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 5, 7, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2026, 6, 17, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 6, 18, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2026, 6, 24, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 6, 25, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2026, 6, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2026, 7, 9, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 7, 10, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2026, 7, 9, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2026, 10, 7, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 10, 8, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2026, 10, 7, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 10, 8, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2026, 10, 7, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2026, 7, 8, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2026, 7, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 7, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2026, 7, 15, by decide +kernel⟩ .commencement (.daysFromAssent 28) .unconditional = .dated .commencement ⟨2026, 8, 12, by decide +kernel⟩ := by
  decide +kernel
