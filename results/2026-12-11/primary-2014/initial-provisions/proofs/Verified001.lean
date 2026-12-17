import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .scottishParliamentAct ⟨2014, 4, 1, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2014, 4, 15, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2014, 4, 16, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2014, 4, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2014, 4, 29, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2014, 4, 30, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2014, 4, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2014, 6, 17, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2014, 6, 17, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2014, 6, 17, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2014, 7, 24, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2014, 7, 25, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2014, 7, 24, by decide +kernel⟩ .commencement (.monthsFromAssent 6) .unconditional = .dated .commencement ⟨2015, 1, 24, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2014, 8, 1, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2014, 8, 1, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2014, 8, 1, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2014, 10, 1, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2014, 8, 1, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2014, 8, 1, by decide +kernel⟩ .earliestAppointment (.statutoryEvent none) .unconditional = .eventUnobserved ∧
    readClause .scottishParliamentAct ⟨2014, 8, 1, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2014, 8, 2, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2014, 9, 24, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2014, 9, 25, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2014, 9, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2014, 9, 24, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2014, 9, 25, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2014, 9, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2014, 11, 10, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2014, 11, 11, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2014, 11, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2014, 12, 9, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2014, 12, 10, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2014, 12, 9, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2014, 3, 11, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2014, 3, 11, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2014, 3, 11, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2014, 3, 25, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2014, 3, 26, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2014, 3, 25, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2014, 4, 28, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2014, 4, 29, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2014, 4, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2014, 4, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2014, 4, 28, by decide +kernel⟩ .commencement (.namedDay ⟨2015, 1, 19, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2015, 1, 19, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2014, 5, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2014, 5, 12, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2014, 5, 13, by decide +kernel⟩ := by
  decide +kernel
