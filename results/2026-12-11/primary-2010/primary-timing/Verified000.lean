import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .scottishParliamentAct ⟨2010, 1, 5, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 1, 5, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2010, 1, 5, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2010, 6, 3, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2010, 6, 4, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2010, 6, 3, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2010, 7, 19, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 7, 19, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2010, 7, 19, by decide +kernel⟩ .commencement (.namedDay ⟨2010, 8, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2010, 8, 1, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2010, 7, 19, by decide +kernel⟩ .commencement (.namedDay ⟨2010, 10, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2010, 10, 1, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2010, 7, 19, by decide +kernel⟩ .commencement (.namedDay ⟨2011, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2011, 4, 1, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2010, 7, 27, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2010, 9, 27, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2010, 7, 27, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2010, 7, 28, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2010, 8, 6, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2010, 8, 6, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2010, 8, 7, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2010, 8, 6, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2010, 8, 6, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2010, 8, 7, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2010, 10, 29, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2010, 10, 30, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2010, 11, 9, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2010, 11, 10, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2010, 11, 9, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2010, 12, 9, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 12, 9, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2010, 12, 9, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2010, 12, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2010, 12, 15, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2010, 12, 16, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2010, 1, 5, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2010, 1, 6, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2010, 1, 5, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2010, 3, 3, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 3, 3, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2010, 3, 3, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2010, 3, 10, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 3, 10, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2010, 3, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2010, 3, 10, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 3, 10, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2010, 3, 18, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 3, 18, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2010, 3, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2010, 4, 9, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2010, 6, 9, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2010, 4, 28, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2010, 4, 28, by decide +kernel⟩ := by
  decide +kernel
