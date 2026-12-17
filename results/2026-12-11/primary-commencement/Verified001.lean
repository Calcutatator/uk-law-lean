import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .scottishParliamentAct ⟨2026, 1, 7, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 1, 8, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2026, 4, 14, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 4, 15, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2026, 4, 14, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2026, 4, 15, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 4, 16, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2026, 4, 15, by decide +kernel⟩ .commencement (.monthsFromAssent 6) .unconditional = .dated .commencement ⟨2026, 10, 15, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2026, 4, 16, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 4, 17, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2026, 4, 16, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2026, 5, 12, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 5, 13, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2026, 5, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2026, 5, 12, by decide +kernel⟩ .earliestAppointment (.namedDay ⟨2027, 9, 6, by decide +kernel⟩) .unconditional = .dated .earliestAppointment ⟨2027, 9, 6, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2026, 5, 13, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 5, 14, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2026, 5, 13, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2026, 5, 13, by decide +kernel⟩ .conditionalExpiry (.statutoryEvent none) .unconditional = .eventUnobserved ∧
    readClause .scottishParliamentAct ⟨2026, 5, 14, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 5, 15, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2026, 5, 14, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2026, 5, 15, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 5, 16, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2026, 5, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2026, 5, 18, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 5, 19, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2026, 5, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2026, 5, 21, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 5, 22, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2026, 5, 21, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2026, 7, 21, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2026, 5, 21, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2026, 5, 21, by decide +kernel⟩ .commencement (.namedDay ⟨2026, 7, 22, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2026, 7, 22, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2026, 5, 26, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 5, 27, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2026, 5, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2026, 5, 26, by decide +kernel⟩ .deadlineToMakeInstrument (.namedDay ⟨2028, 7, 31, by decide +kernel⟩) .unconditional = .dated .deadlineToMakeInstrument ⟨2028, 7, 31, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2026, 2, 10, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 2, 11, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2026, 2, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2026, 2, 11, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 2, 12, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2026, 2, 11, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2026, 2, 11, by decide +kernel⟩ .deadlineToMakeInstrument (.namedDay ⟨2027, 9, 30, by decide +kernel⟩) .unconditional = .dated .deadlineToMakeInstrument ⟨2027, 9, 30, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2026, 2, 27, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 2, 28, by decide +kernel⟩ := by
  decide +kernel
