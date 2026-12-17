import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2015, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2015, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2017, 1, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2017, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2014, 10, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2014, 10, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 4, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 4, 28, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 4, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2014, 10, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2014, 10, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2014, 10, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2014, 10, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2014, 10, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2014, 10, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2014, 8, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2014, 8, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2014, 7, 17, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 7, 17, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2014, 12, 17, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2014, 12, 17, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 12, 17, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 12, 17, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 12, 17, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 12, 17, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 12, 17, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 12, 17, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2014, 12, 17, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 12, 17, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2015, 2, 17, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 12, 17, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 12, 17, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2014, 12, 17, by decide +kernel⟩ .commencement (.statutoryEvent none) .unconditional = .eventUnobserved ∧
    readClause .parliamentAct ⟨2014, 12, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2015, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2015, 4, 6, by decide +kernel⟩ := by
  decide +kernel
