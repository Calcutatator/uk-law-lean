import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .welshPrimaryUnder1978 ⟨2012, 11, 12, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2012, 11, 13, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2012, 11, 29, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2012, 11, 30, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2012, 11, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2012, 1, 19, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2012, 1, 19, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2012, 1, 19, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2012, 3, 14, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2012, 3, 15, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2012, 6, 21, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2012, 6, 22, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2012, 6, 21, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2012, 8, 21, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2012, 6, 21, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2012, 6, 29, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2012, 6, 29, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2012, 6, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2012, 7, 10, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2012, 7, 11, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2012, 7, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2012, 7, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2012, 7, 12, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2012, 7, 13, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2012, 7, 12, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2012, 9, 12, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2012, 7, 26, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2012, 7, 27, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2012, 7, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2012, 8, 7, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2012, 8, 8, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2012, 8, 7, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2012, 8, 7, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2012, 8, 7, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2012, 8, 7, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2012, 8, 7, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2012, 8, 8, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2012, 12, 5, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2012, 12, 5, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2012, 12, 5, by decide +kernel⟩ .commencement (.namedDay ⟨2013, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2013, 4, 1, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2012, 2, 28, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2012, 2, 29, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2012, 2, 28, by decide +kernel⟩ .commencement (.namedDay ⟨2012, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2012, 4, 1, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2012, 3, 20, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2012, 3, 20, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2012, 6, 1, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨1997, 1, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨1997, 1, 1, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2012, 6, 1, by decide +kernel⟩ .deemedCommencement (.statutoryEvent none) .unconditional = .eventUnobserved ∧
    readClause .northernIrelandAct ⟨2012, 6, 1, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2012, 6, 2, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2012, 6, 1, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2012, 6, 2, by decide +kernel⟩ := by
  decide +kernel
