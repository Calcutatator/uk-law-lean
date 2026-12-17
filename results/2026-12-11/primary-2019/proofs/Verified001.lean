import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .scottishParliamentAct ⟨2019, 7, 25, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2019, 7, 30, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2019, 7, 31, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2019, 7, 30, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2019, 10, 31, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2019, 11, 1, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2019, 10, 31, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2019, 11, 7, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2019, 11, 8, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2019, 11, 7, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .scottishParliamentAct ⟨2019, 11, 15, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2019, 11, 16, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2019, 11, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2019, 7, 4, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2019, 7, 4, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 7, 4, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2019, 2, 12, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2019, 2, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2019, 2, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 2, 12, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2019, 2, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2019, 2, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 2, 12, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2018, 10, 29, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2018, 10, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 2, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2019, 2, 12, by decide +kernel⟩ .commencement (.namedDay ⟨2019, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2019, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 2, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2019, 2, 12, by decide +kernel⟩ .commencement (.namedDay ⟨2019, 10, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2019, 10, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 2, 12, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2019, 4, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 2, 12, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2019, 2, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 2, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2019, 2, 12, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2019, 4, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 2, 12, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2019, 2, 12, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2019, 2, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 2, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2019, 2, 12, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2019, 2, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 3, 15, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2019, 3, 15, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 3, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2019, 3, 15, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2019, 3, 15, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 3, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2019, 3, 15, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2019, 3, 15, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2019, 3, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by
  decide +kernel
