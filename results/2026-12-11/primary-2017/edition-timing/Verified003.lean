import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2017, 4, 27, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2017, 4, 27, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2017, 4, 27, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2017, 4, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2017, 4, 27, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2017, 6, 27, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2017, 4, 27, by decide +kernel⟩ .commencement (.namedDay ⟨2020, 6, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2020, 6, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2017, 4, 27, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2017, 4, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2017, 4, 27, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2017, 11, 16, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2016, 11, 23, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2016, 11, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2017, 11, 16, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2017, 11, 16, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2017, 11, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2017, 12, 7, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2017, 12, 7, by decide +kernel⟩ := by
  decide +kernel
