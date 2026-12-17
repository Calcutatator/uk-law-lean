import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .scottishParliamentAct ⟨2013, 6, 28, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2013, 6, 29, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2013, 6, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2013, 6, 28, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2013, 6, 29, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2013, 7, 31, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2013, 7, 31, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2013, 7, 31, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2013, 7, 31, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2013, 7, 31, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2013, 8, 7, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2013, 8, 8, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2013, 8, 7, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2013, 8, 7, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2013, 8, 8, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2013, 8, 7, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2013, 10, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2013, 10, 1, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2013, 12, 17, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2013, 12, 18, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2013, 1, 9, by decide +kernel⟩ .commencement (.monthsFromAssent 1) .unconditional = .dated .commencement ⟨2013, 2, 9, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2013, 1, 9, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2013, 1, 9, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2013, 1, 18, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2013, 1, 19, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2013, 1, 18, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2013, 1, 19, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2013, 1, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2013, 3, 14, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2013, 3, 14, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2013, 3, 21, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2013, 3, 21, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2013, 3, 21, by decide +kernel⟩ .temporalApplication (.statutoryEvent none) .unconditional = .eventUnobserved ∧
    readClause .northernIrelandAct ⟨2013, 4, 25, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2013, 4, 25, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2013, 4, 25, by decide +kernel⟩ .temporalApplication (.daysFromAssent 1) .unconditional = .dated .temporalApplication ⟨2013, 4, 26, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2013, 4, 25, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2013, 4, 26, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2013, 4, 25, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2013, 7, 8, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2013, 7, 8, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2013, 7, 8, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .northernIrelandAct ⟨2013, 7, 8, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .northernIrelandAct ⟨2013, 7, 18, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2013, 7, 18, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2013, 9, 17, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2013, 9, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 3, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2013, 3, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2013, 3, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 3, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2013, 2, 28, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2013, 2, 28, by decide +kernel⟩ := by
  decide +kernel
