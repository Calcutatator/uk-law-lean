import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .northernIrelandAct ⟨2022, 5, 12, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .northernIrelandAct ⟨2022, 5, 12, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 5, 13, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2022, 5, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2022, 5, 12, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 5, 13, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2022, 6, 6, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 6, 7, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2022, 6, 6, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 6, 7, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2022, 6, 6, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 6, 7, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2022, 6, 6, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 6, 7, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 3, 24, by decide +kernel⟩ .commencement (.daysFromAssent 28) .unconditional = .dated .commencement ⟨2022, 4, 21, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 2, 8, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 2, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 2, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 2, 8, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 2, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 2, 24, by decide +kernel⟩ .commencement (.namedDay ⟨2022, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2022, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 2, 24, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2021, 10, 27, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2021, 10, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 2, 24, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2022, 4, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2022, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 2, 24, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2021, 11, 3, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2021, 11, 3, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 2, 24, by decide +kernel⟩ .commencement (.namedDay ⟨2022, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2022, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 2, 24, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2021, 10, 27, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2021, 10, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 2, 24, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2021, 11, 3, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2021, 11, 3, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 2, 24, by decide +kernel⟩ .commencement (.namedDay ⟨2022, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2022, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 2, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 2, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 2, 24, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 2, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 2, 24, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 2, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 2, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 2, 24, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 2, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 2, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 3, 10, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 3, 10, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 3, 10, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2022, 3, 10, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2022, 3, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 3, 10, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording := by
  decide +kernel
