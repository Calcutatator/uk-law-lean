import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .welshAct ⟨2020, 1, 15, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2020, 1, 15, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2020, 1, 15, by decide +kernel⟩ .commencement (.namedDay ⟨2020, 5, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2020, 5, 6, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2020, 1, 15, by decide +kernel⟩ .commencement (.namedDay ⟨2020, 6, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2020, 6, 1, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2020, 1, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshAct ⟨2020, 1, 15, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .welshAct ⟨2020, 2, 26, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2020, 2, 27, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2020, 3, 20, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2020, 3, 21, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2020, 3, 20, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .welshAct ⟨2020, 6, 1, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2020, 6, 2, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2020, 6, 1, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshAct ⟨2020, 9, 7, by decide +kernel⟩ .commencement (.namedDay ⟨2020, 12, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2020, 12, 1, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2020, 1, 23, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2020, 1, 24, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2020, 1, 23, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2020, 1, 23, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .scottishParliamentAct ⟨2020, 1, 29, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2020, 1, 30, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2020, 2, 25, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2020, 2, 26, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2020, 2, 25, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2020, 3, 11, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2020, 3, 12, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2020, 3, 11, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2020, 3, 18, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2020, 3, 19, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2020, 4, 1, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2020, 4, 2, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2020, 4, 1, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2020, 4, 6, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2020, 4, 7, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2020, 4, 6, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2020, 4, 20, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2020, 4, 21, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2020, 4, 20, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2020, 4, 24, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2020, 4, 25, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2020, 4, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2020, 5, 26, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2020, 5, 27, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2020, 6, 9, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2020, 6, 10, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2020, 6, 9, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2020, 7, 8, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2020, 7, 9, by decide +kernel⟩ := by
  decide +kernel
