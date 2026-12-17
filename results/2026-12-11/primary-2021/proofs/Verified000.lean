import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .welshAct ⟨2021, 1, 20, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2021, 1, 21, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2021, 1, 20, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2021, 3, 20, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2021, 1, 20, by decide +kernel⟩ .commencement (.namedDay ⟨2021, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2021, 4, 1, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2021, 1, 20, by decide +kernel⟩ .commencement (.namedDay ⟨2022, 5, 5, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2022, 5, 5, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2021, 1, 20, by decide +kernel⟩ .commencement (.namedDay ⟨2022, 5, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2022, 5, 6, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2021, 1, 20, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshAct ⟨2021, 3, 16, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2021, 3, 17, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2021, 4, 7, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2021, 4, 8, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2021, 4, 7, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshAct ⟨2021, 4, 7, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2021, 6, 7, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2021, 4, 29, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2021, 4, 30, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2021, 4, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2021, 1, 12, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2021, 1, 13, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2021, 1, 12, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .scottishParliamentAct ⟨2021, 1, 20, by decide +kernel⟩ .commencement (.monthsFromAssent 1) .unconditional = .dated .commencement ⟨2021, 2, 20, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2021, 1, 20, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2021, 1, 21, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2021, 1, 20, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2021, 1, 29, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2021, 1, 30, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2021, 1, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2021, 1, 29, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2021, 1, 30, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2021, 2, 24, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2021, 2, 25, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2021, 2, 24, by decide +kernel⟩ .commencement (.monthsFromAssent 6) .unconditional = .dated .commencement ⟨2021, 8, 24, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2021, 3, 22, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2021, 5, 22, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2021, 3, 29, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2021, 3, 30, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2021, 3, 30, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2021, 3, 31, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2021, 3, 30, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2021, 4, 21, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2021, 4, 22, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2021, 4, 21, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2021, 4, 21, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .scottishParliamentAct ⟨2021, 4, 21, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2021, 4, 22, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2021, 4, 21, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2021, 4, 22, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2021, 4, 21, by decide +kernel⟩ .commencement (.monthsFromAssent 6) .unconditional = .dated .commencement ⟨2021, 10, 21, by decide +kernel⟩ := by
  decide +kernel
