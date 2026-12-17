import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .welshAct ⟨2023, 5, 24, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .welshAct ⟨2023, 6, 6, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2023, 6, 7, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2023, 6, 6, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshAct ⟨2023, 6, 14, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2023, 6, 15, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2023, 6, 14, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshAct ⟨2023, 8, 17, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2023, 8, 18, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2023, 8, 17, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 10, 17, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2023, 8, 17, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 10, 17, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2023, 8, 17, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2023, 3, 7, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2023, 3, 8, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2023, 3, 7, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2023, 3, 27, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2023, 3, 28, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2023, 6, 13, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2023, 6, 14, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2023, 6, 13, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2023, 8, 1, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2023, 8, 2, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2023, 8, 1, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2023, 8, 9, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2023, 8, 10, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2023, 8, 9, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2023, 11, 7, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .scottishParliamentAct ⟨2023, 11, 7, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2023, 2, 6, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .northernIrelandAct ⟨2023, 2, 6, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2023, 2, 7, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 6, 29, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 6, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 1, 10, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2023, 1, 10, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 2, 8, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2023, 2, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 2, 8, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2023, 2, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 2, 28, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 2, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 3, 23, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2023, 3, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 3, 23, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 3, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 3, 23, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 3, 23, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 3, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 3, 23, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2022, 6, 28, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2022, 6, 28, by decide +kernel⟩ := by
  decide +kernel
