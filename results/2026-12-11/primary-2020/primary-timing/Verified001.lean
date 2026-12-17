import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .scottishParliamentAct ⟨2020, 7, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2020, 7, 14, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2020, 7, 15, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2020, 7, 14, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2020, 7, 21, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2020, 7, 22, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2020, 7, 21, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2020, 7, 28, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2020, 7, 29, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2020, 7, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2020, 10, 1, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2020, 10, 2, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2020, 10, 1, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2020, 10, 1, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2020, 10, 2, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2020, 10, 1, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2020, 11, 10, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2020, 11, 11, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2020, 11, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2020, 5, 4, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .northernIrelandAct ⟨2020, 8, 25, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2020, 8, 26, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2020, 8, 28, by decide +kernel⟩ .commencement (.monthsFromAssent 24) .unconditional = .dated .commencement ⟨2022, 8, 28, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2020, 8, 28, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2020, 8, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 3, 16, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2020, 3, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 3, 16, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2020, 7, 22, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2020, 7, 22, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 7, 22, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2020, 7, 22, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2020, 7, 22, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2020, 11, 4, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2020, 11, 4, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 1, 23, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2020, 1, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 1, 23, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2020, 1, 30, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2020, 1, 30, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2020, 1, 30, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 2, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2020, 2, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 2, 26, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2020, 3, 16, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2020, 3, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 3, 25, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2020, 3, 25, by decide +kernel⟩ := by
  decide +kernel
