import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2026, 4, 29, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2026, 4, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 4, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2026, 4, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2026, 4, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2026, 4, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2026, 4, 29, by decide +kernel⟩ .earliestAppointment (.namedDay ⟨2030, 1, 1, by decide +kernel⟩) .unconditional = .dated .earliestAppointment ⟨2030, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 4, 29, by decide +kernel⟩ .conditionalExpiry (.namedDay ⟨2033, 1, 1, by decide +kernel⟩) .unconditional = .dated .conditionalExpiry ⟨2033, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 4, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2026, 4, 29, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2026, 4, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 4, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2026, 4, 29, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2026, 4, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 4, 29, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2026, 6, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 4, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2026, 4, 29, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2026, 4, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 4, 29, by decide +kernel⟩ .commencement (.namedDay ⟨2026, 4, 1, by decide +kernel⟩) (.onOrBefore ⟨2026, 4, 1, by decide +kernel⟩) = .assentConditionNotMet ∧
    readClause .parliamentAct ⟨2026, 4, 29, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2026, 4, 1, by decide +kernel⟩) (.after ⟨2026, 4, 1, by decide +kernel⟩) = .dated .deemedCommencement ⟨2026, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 4, 29, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2007, 4, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2007, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 4, 29, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2026, 4, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 4, 29, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2026, 4, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 4, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2026, 4, 29, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2026, 4, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 4, 29, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2026, 4, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 4, 29, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2026, 4, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 4, 29, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2026, 6, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 7, 8, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2026, 7, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 7, 15, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2026, 7, 15, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 7, 15, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2026, 7, 15, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 7, 15, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2026, 7, 15, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 7, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2026, 11, 2, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2026, 11, 2, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 11, 2, by decide +kernel⟩ .commencement (.namedDay ⟨2027, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2027, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 1, 22, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2026, 3, 22, by decide +kernel⟩ := by
  decide +kernel
