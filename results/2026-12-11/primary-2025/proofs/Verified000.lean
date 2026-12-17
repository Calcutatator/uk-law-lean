import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .welshAct ⟨2025, 3, 24, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2025, 3, 25, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2025, 3, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshAct ⟨2025, 7, 7, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2025, 7, 8, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2025, 7, 7, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2025, 9, 7, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2025, 7, 7, by decide +kernel⟩ .commencement (.namedDay ⟨2027, 8, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2027, 8, 1, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2025, 7, 7, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshAct ⟨2025, 7, 10, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2025, 7, 11, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2025, 7, 10, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2025, 9, 10, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2025, 7, 10, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .welshAct ⟨2025, 7, 10, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .welshAct ⟨2025, 7, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshAct ⟨2025, 9, 11, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2025, 9, 12, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2025, 9, 11, by decide +kernel⟩ .commencement (.namedDay ⟨2027, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2027, 4, 1, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2025, 9, 11, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshAct ⟨2025, 9, 18, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2025, 9, 19, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2025, 9, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2025, 1, 22, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2025, 1, 23, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2025, 1, 22, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2025, 1, 23, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2025, 1, 24, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2025, 1, 23, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2025, 1, 27, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2025, 1, 28, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2025, 1, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2025, 1, 29, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2025, 1, 30, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2025, 1, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2025, 3, 4, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2025, 3, 5, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2025, 3, 4, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2025, 3, 19, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2025, 5, 19, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2025, 3, 28, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2025, 3, 29, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2025, 6, 27, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 6, 27, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2025, 6, 27, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2025, 6, 28, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2025, 6, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2025, 7, 22, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2025, 7, 23, by decide +kernel⟩ := by
  decide +kernel
