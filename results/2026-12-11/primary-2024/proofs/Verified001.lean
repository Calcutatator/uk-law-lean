import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .scottishParliamentAct ⟨2024, 6, 13, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2024, 6, 14, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2024, 6, 21, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2024, 6, 22, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2024, 6, 21, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2024, 6, 21, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .scottishParliamentAct ⟨2024, 7, 5, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2024, 7, 6, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2024, 7, 5, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2024, 7, 15, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2024, 7, 16, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2024, 7, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2024, 7, 22, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2024, 7, 23, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2024, 7, 22, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2024, 7, 30, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .scottishParliamentAct ⟨2024, 7, 30, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2024, 8, 1, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2024, 8, 2, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2024, 8, 8, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2024, 8, 9, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2024, 8, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2024, 11, 12, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2024, 11, 13, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2024, 11, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2024, 11, 22, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2024, 11, 23, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2024, 3, 14, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2024, 3, 14, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2024, 5, 16, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2024, 5, 17, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2024, 9, 20, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2024, 9, 21, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2024, 10, 18, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2024, 10, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2024, 1, 25, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2024, 1, 25, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2024, 1, 25, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2024, 1, 25, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2024, 1, 25, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2024, 1, 25, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2024, 3, 20, by decide +kernel⟩ .commencement (.daysFromAssent 28) .unconditional = .dated .commencement ⟨2024, 4, 17, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2024, 1, 25, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2024, 1, 25, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2024, 1, 25, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2024, 1, 25, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2024, 2, 22, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2024, 2, 22, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2024, 1, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2024, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2024, 2, 22, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2023, 11, 22, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2023, 11, 22, by decide +kernel⟩ := by
  decide +kernel
