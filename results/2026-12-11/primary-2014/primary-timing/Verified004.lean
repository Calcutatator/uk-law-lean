import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2014, 5, 14, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2014, 5, 14, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2014, 5, 14, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2014, 5, 14, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 5, 14, by decide +kernel⟩ .commencement (.monthsFromAssent 3) .unconditional = .dated .commencement ⟨2014, 8, 14, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 5, 14, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2014, 5, 14, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .deemedCommencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 3, 24, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 3, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 3, 19, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 3, 19, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 4, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 4, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2014, 10, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2014, 10, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 4, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 4, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 1, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2014, 7, 17, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2014, 12, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2014, 12, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2013, 12, 5, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2013, 12, 5, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 3, 19, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 3, 19, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 3, 20, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 3, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 3, 20, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 3, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 4, 6, by decide +kernel⟩ := by
  decide +kernel
