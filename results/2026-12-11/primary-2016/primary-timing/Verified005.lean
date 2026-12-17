import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2016, 5, 12, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2016, 7, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 5, 12, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2016, 5, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 5, 12, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2016, 5, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 5, 12, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2016, 7, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 5, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2016, 5, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2016, 5, 12, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2016, 5, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 5, 12, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2016, 7, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 5, 12, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2016, 5, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 5, 12, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2016, 7, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 5, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2016, 9, 15, by decide +kernel⟩ .commencement (.namedDay ⟨2016, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2016, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 9, 15, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2016, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2016, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 9, 15, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2016, 7, 5, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2016, 7, 5, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 9, 15, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2016, 7, 5, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2016, 7, 5, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 9, 15, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2016, 9, 15, by decide +kernel⟩ .commencement (.namedDay ⟨2017, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2017, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 9, 15, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2016, 3, 16, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2016, 3, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 9, 15, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2016, 3, 21, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2016, 3, 21, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 9, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2016, 9, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2016, 9, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2016, 9, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2016, 9, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2016, 9, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2016, 9, 15, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 10, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 10, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 9, 15, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2013, 7, 17, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2013, 7, 17, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 9, 15, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 9, 15, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2012, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2012, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 9, 15, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2016, 9, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 11, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2016, 11, 29, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2016, 11, 29, by decide +kernel⟩ := by
  decide +kernel
