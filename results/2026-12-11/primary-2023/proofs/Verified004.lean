import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2023, 9, 18, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 9, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 10, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 10, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 12) .unconditional = .dated .commencement ⟨2024, 10, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 10, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 12, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.statutoryEvent none) .unconditional = .eventUnobserved ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 10, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2024, 4, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2024, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 12, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 10, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2024, 4, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2024, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2022, 6, 28, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2022, 6, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 12, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 10, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .fallback .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 12, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 12, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 10, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2023, 12, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2023, 10, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2023, 10, 26, by decide +kernel⟩ := by
  decide +kernel
