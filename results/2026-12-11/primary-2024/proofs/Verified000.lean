import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .welshAct ⟨2024, 2, 5, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2024, 2, 6, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2024, 2, 14, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2024, 2, 15, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2024, 2, 14, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2024, 4, 14, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2024, 2, 14, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshAct ⟨2024, 6, 3, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2024, 6, 4, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2024, 6, 3, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshAct ⟨2024, 6, 24, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2024, 6, 25, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2024, 6, 24, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2024, 8, 24, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2024, 6, 24, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .welshAct ⟨2024, 6, 24, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .welshAct ⟨2024, 9, 9, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2024, 9, 10, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2024, 9, 9, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2024, 11, 9, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2024, 9, 9, by decide +kernel⟩ .commencement (.namedDay ⟨2027, 5, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2027, 5, 6, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2024, 9, 9, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshAct ⟨2024, 9, 9, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .welshAct ⟨2024, 9, 16, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2024, 9, 17, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2024, 9, 16, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .welshAct ⟨2024, 9, 16, by decide +kernel⟩ .commencement (.namedDay ⟨2025, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2025, 4, 1, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2024, 9, 16, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2025, 4, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2025, 4, 1, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2024, 9, 16, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .welshAct ⟨2024, 9, 16, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2024, 1, 16, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2024, 1, 17, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2024, 1, 16, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .scottishParliamentAct ⟨2024, 1, 30, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2024, 1, 31, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2024, 1, 30, by decide +kernel⟩ .commencement (.monthsFromAssent 3) .unconditional = .dated .commencement ⟨2024, 4, 30, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2024, 1, 30, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2024, 3, 28, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2024, 3, 29, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2024, 4, 30, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2024, 5, 1, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2024, 4, 30, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2024, 6, 4, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2024, 6, 5, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2024, 6, 4, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .scottishParliamentAct ⟨2024, 6, 4, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by
  decide +kernel
