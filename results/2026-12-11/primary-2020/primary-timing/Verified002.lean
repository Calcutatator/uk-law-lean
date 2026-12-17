import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2020, 3, 25, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2020, 6, 8, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2020, 6, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 6, 8, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2020, 6, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 6, 8, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2020, 6, 8, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2020, 6, 25, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2020, 6, 25, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 6, 25, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2020, 8, 25, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 6, 25, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2020, 6, 25, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2020, 6, 25, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 6, 25, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2020, 6, 25, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2020, 6, 25, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2020, 6, 25, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2020, 6, 25, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2020, 6, 25, by decide +kernel⟩ .commencement (.namedDay ⟨2020, 4, 27, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2020, 4, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 6, 25, by decide +kernel⟩ .commencement (.namedDay ⟨2020, 4, 27, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2020, 4, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 6, 25, by decide +kernel⟩ .commencement (.namedDay ⟨2020, 4, 27, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2020, 4, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 6, 25, by decide +kernel⟩ .commencement (.namedDay ⟨2020, 4, 27, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2020, 4, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 6, 25, by decide +kernel⟩ .commencement (.namedDay ⟨2020, 4, 27, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2020, 4, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 6, 25, by decide +kernel⟩ .commencement (.namedDay ⟨2020, 4, 27, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2020, 4, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 6, 25, by decide +kernel⟩ .commencement (.namedDay ⟨2020, 4, 27, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2020, 4, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 6, 25, by decide +kernel⟩ .commencement (.namedDay ⟨2020, 4, 27, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2020, 4, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 6, 25, by decide +kernel⟩ .commencement (.namedDay ⟨2020, 4, 27, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2020, 4, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 6, 25, by decide +kernel⟩ .commencement (.namedDay ⟨2020, 4, 27, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2020, 4, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 6, 25, by decide +kernel⟩ .commencement (.namedDay ⟨2020, 4, 27, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2020, 4, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 6, 25, by decide +kernel⟩ .commencement (.namedDay ⟨2020, 4, 27, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2020, 4, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 7, 22, by decide +kernel⟩ .deemedCommencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2020, 7, 22, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2020, 4, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2020, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 7, 22, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2020, 3, 11, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2020, 3, 11, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 7, 22, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2020, 7, 22, by decide +kernel⟩ .commencement (.namedDay ⟨2020, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2020, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2020, 7, 22, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2020, 3, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2020, 3, 1, by decide +kernel⟩ := by
  decide +kernel
