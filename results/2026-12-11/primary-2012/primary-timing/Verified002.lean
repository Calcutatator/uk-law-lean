import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2012, 5, 1, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2012, 5, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 5, 1, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2012, 7, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 5, 1, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2012, 5, 1, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2012, 5, 1, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2012, 5, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2012, 7, 17, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2012, 4, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2012, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2012, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2012, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2010, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2010, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2013, 1, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2013, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2013, 1, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2013, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2011, 12, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2011, 12, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2012, 3, 21, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2012, 3, 21, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2012, 3, 26, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2012, 3, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2012, 6, 20, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2012, 6, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2012, 4, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2012, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2012, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2012, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2012, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2012, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2012, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2012, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2010, 4, 8, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2010, 4, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2012, 6, 30, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2012, 6, 30, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2013, 1, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2013, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2012, 7, 17, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .temporalApplication (.statutoryEvent none) .unconditional = .eventUnobserved ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2013, 2, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2013, 2, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2013, 2, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2013, 2, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2013, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2013, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2015, 10, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2015, 10, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2012, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2012, 1, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2012, 1, 1, by decide +kernel⟩ := by
  decide +kernel
