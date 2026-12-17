import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .northernIrelandAct ⟨2016, 5, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2016, 5, 12, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2016, 5, 12, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2016, 5, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2016, 5, 12, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2016, 5, 13, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2016, 5, 12, by decide +kernel⟩ .commencement (.namedDay ⟨2016, 9, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2016, 9, 1, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2016, 5, 12, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2016, 5, 13, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2016, 5, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2016, 5, 12, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2016, 5, 13, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2016, 5, 12, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .northernIrelandAct ⟨2016, 5, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2016, 5, 12, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2016, 5, 13, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2016, 7, 29, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2016, 7, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 3, 16, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2016, 3, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 3, 16, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2016, 3, 16, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2016, 5, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 5, 4, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2016, 5, 4, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2016, 1, 28, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2016, 1, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 1, 28, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2016, 1, 28, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2016, 1, 28, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2016, 1, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 1, 28, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2016, 3, 16, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2016, 3, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 3, 16, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2016, 3, 16, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2016, 3, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 3, 16, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2016, 3, 16, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2016, 3, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 3, 16, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2016, 3, 16, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2016, 3, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 3, 16, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2016, 3, 16, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2016, 3, 23, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording := by
  decide +kernel
