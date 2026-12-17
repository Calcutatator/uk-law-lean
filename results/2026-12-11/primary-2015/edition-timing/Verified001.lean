import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .scottishParliamentAct ⟨2015, 8, 4, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2015, 10, 22, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2015, 10, 23, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2015, 11, 4, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2015, 11, 5, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2015, 11, 4, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2015, 12, 2, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2015, 12, 3, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2015, 1, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2015, 1, 13, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2015, 1, 14, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2015, 1, 13, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2015, 1, 13, by decide +kernel⟩ .commencement (.monthsFromAssent 1) .unconditional = .dated .commencement ⟨2015, 2, 13, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2015, 1, 13, by decide +kernel⟩ .commencement (.namedDay ⟨2015, 6, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2015, 6, 1, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2015, 1, 13, by decide +kernel⟩ .commencement (.monthsFromAssent 10) .unconditional = .dated .commencement ⟨2015, 11, 13, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2015, 3, 12, by decide +kernel⟩ .commencement (.namedDay ⟨2015, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2015, 4, 1, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2015, 6, 23, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2015, 6, 23, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2015, 6, 24, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2015, 6, 23, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .northernIrelandAct ⟨2015, 7, 20, by decide +kernel⟩ .commencement (.namedDay ⟨2014, 8, 30, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2014, 8, 30, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2015, 7, 20, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2015, 7, 21, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2015, 7, 24, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2015, 7, 25, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2015, 7, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2015, 7, 24, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .northernIrelandAct ⟨2015, 7, 24, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2015, 7, 25, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2015, 7, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2015, 12, 9, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2015, 12, 10, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2015, 2, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2014, 12, 4, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2014, 12, 4, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2015, 4, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2015, 2, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2015, 2, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by
  decide +kernel
