import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .northernIrelandAct ⟨2010, 2, 12, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2010, 2, 13, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2010, 2, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2010, 3, 12, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2010, 3, 12, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2010, 3, 12, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2010, 3, 12, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2010, 3, 26, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2010, 3, 27, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2010, 3, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .northernIrelandAct ⟨2010, 3, 26, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2010, 3, 26, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2010, 3, 26, by decide +kernel⟩ .temporalApplication (.statutoryEvent (some ⟨2010, 4, 12, by decide +kernel⟩)) .unconditional = .dated .temporalApplication ⟨2010, 4, 12, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2010, 4, 13, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 3, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 3, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 3, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 1, 21, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2010, 1, 21, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2010, 4, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .temporalApplication (.statutoryEvent none) .unconditional = .eventUnobserved ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2010, 4, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .temporalApplication (.statutoryEvent none) .unconditional = .eventUnobserved ∧
    readClause .parliamentAct ⟨2010, 7, 27, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2010, 7, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 7, 27, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2010, 7, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 1, 21, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 1, 21, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 3, 25, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2010, 3, 25, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 3, 25, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2010, 4, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .temporalApplication (.statutoryEvent (some ⟨2009, 12, 16, by decide +kernel⟩)) .unconditional = .dated .temporalApplication ⟨2009, 12, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2010, 4, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2010, 3, 29, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2010, 3, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .commencement (.namedDay ⟨2010, 6, 30, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2010, 6, 30, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2010, 3, 24, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2010, 3, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2010, 4, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2010, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2010, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2010, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2010, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2010, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2010, 4, 8, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2010, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2010, 4, 6, by decide +kernel⟩ := by
  decide +kernel
