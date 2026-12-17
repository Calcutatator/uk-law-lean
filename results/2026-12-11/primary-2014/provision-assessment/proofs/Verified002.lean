import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .northernIrelandAct ⟨2014, 5, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2014, 11, 17, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2014, 11, 17, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2014, 11, 18, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2014, 12, 11, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2014, 12, 11, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2014, 12, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 5, 14, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 10, 23, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2014, 1, 30, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2014, 1, 30, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 1, 30, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2014, 1, 30, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2014, 3, 30, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 1, 30, by decide +kernel⟩ .fallback .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2014, 1, 30, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2014, 1, 30, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 1, 30, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2014, 1, 30, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 1, 30, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2014, 1, 30, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 1, 30, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 3, 13, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2014, 3, 13, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 3, 13, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 3, 13, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2014, 3, 13, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 3, 13, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2014, 5, 13, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 3, 13, by decide +kernel⟩ .commencement (.namedDay ⟨2014, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2014, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 3, 13, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 3, 13, by decide +kernel⟩ .commencement (.namedDay ⟨2014, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2014, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 3, 13, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2014, 5, 13, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 3, 13, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2014, 5, 13, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 3, 13, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2014, 5, 13, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 3, 13, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2014, 5, 13, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 3, 13, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 3, 13, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2014, 5, 13, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 3, 13, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2014, 3, 13, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2014, 3, 13, by decide +kernel⟩ := by
  decide +kernel
