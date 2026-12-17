import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2023, 6, 29, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2023, 6, 29, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 6, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 6, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 6, 29, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 8, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 6, 29, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2023, 6, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 6, 29, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 6, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 6, 29, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 8, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 6, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 6, 29, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 6, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 6, 29, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 8, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 6, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 7, 11, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2022, 12, 15, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2022, 12, 15, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 7, 11, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2022, 11, 17, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2022, 11, 17, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 7, 11, by decide +kernel⟩ .conditionalExpiry (.statutoryEvent none) .unconditional = .eventUnobserved ∧
    readClause .parliamentAct ⟨2023, 7, 11, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 7, 11, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 7, 11, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 7, 11, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2023, 3, 15, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2023, 3, 15, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 7, 11, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2023, 3, 15, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2023, 3, 15, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 7, 11, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2023, 3, 15, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2023, 3, 15, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 7, 11, by decide +kernel⟩ .deemedCommencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2023, 7, 11, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 7, 11, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 7, 11, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2022, 6, 6, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2022, 6, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 7, 11, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2023, 3, 15, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2023, 3, 15, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 7, 11, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2022, 7, 20, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2022, 7, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 7, 11, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2023, 7, 11, by decide +kernel⟩ .commencement (.namedDay ⟨2023, 8, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2023, 8, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 7, 11, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2023, 7, 11, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 7, 11, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 7, 11, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 7, 11, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 7, 20, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 7, 20, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 7, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 7, 20, by decide +kernel⟩ .commencement (.monthsFromAssent 6) .unconditional = .dated .commencement ⟨2024, 1, 20, by decide +kernel⟩ := by
  decide +kernel
