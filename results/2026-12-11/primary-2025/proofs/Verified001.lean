import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .scottishParliamentAct ⟨2025, 7, 22, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2025, 7, 31, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2025, 8, 1, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2025, 7, 31, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2025, 8, 6, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2025, 8, 7, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2025, 8, 6, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2025, 10, 30, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2025, 10, 31, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2025, 10, 30, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2025, 11, 6, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2025, 11, 7, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2025, 11, 6, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2025, 11, 6, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .scottishParliamentAct ⟨2025, 11, 19, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2025, 11, 20, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2025, 11, 19, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .scottishParliamentAct ⟨2025, 11, 19, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2025, 12, 16, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2025, 12, 17, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2025, 12, 16, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2025, 3, 6, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2025, 3, 6, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2025, 6, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2025, 6, 18, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2025, 6, 19, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2025, 6, 23, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2025, 6, 24, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2025, 6, 23, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .northernIrelandAct ⟨2025, 7, 28, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2025, 7, 28, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2025, 9, 16, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2025, 9, 17, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2025, 9, 16, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2025, 9, 17, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 4, 3, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 4, 3, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 4, 3, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2025, 4, 3, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 4, 3, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 12, 18, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 12, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 12, 18, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 12, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 12, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2025, 7, 21, by decide +kernel⟩ .commencement (.daysFromAssent 28) .unconditional = .dated .commencement ⟨2025, 8, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 10, 27, by decide +kernel⟩ .commencement (.daysFromAssent 28) .unconditional = .dated .commencement ⟨2025, 11, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 10, 27, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording := by
  decide +kernel
