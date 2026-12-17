import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2013, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2002, 10, 16, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2002, 10, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2013, 3, 25, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2013, 3, 25, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2013, 3, 20, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2013, 3, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 7, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2014, 1, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2014, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2013, 4, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2013, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2013, 4, 8, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2013, 4, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2013, 1, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2013, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 7, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2014, 1, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2014, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 7, 17, by decide +kernel⟩ .temporalApplication (.daysFromAssent 0) .unconditional = .dated .temporalApplication ⟨2013, 7, 17, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2013, 1, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2013, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 7, 17, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2013, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2013, 3, 20, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2013, 3, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2013, 3, 20, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2013, 3, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2013, 3, 20, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2013, 3, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2013, 3, 20, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2013, 3, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2013, 4, 8, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2013, 4, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2013, 3, 26, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2013, 3, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2013, 3, 26, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2013, 3, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2013, 1, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2013, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2012, 12, 11, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2012, 12, 11, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 7, 17, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2013, 7, 17, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 7, 17, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2013, 7, 17, by decide +kernel⟩ .commencement (.statutoryEvent none) .unconditional = .eventUnobserved ∧
    readClause .parliamentAct ⟨2013, 11, 21, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2013, 11, 21, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 12, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2013, 12, 18, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2014, 2, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 12, 18, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2013, 12, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 12, 18, by decide +kernel⟩ .temporalApplication (.statutoryEvent none) .unconditional = .eventUnobserved ∧
    readClause .parliamentAct ⟨2013, 12, 18, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2013, 12, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 12, 18, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2014, 2, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2013, 12, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2013, 12, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by
  decide +kernel
