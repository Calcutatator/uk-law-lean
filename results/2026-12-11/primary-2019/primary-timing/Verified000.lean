import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .welshPrimaryUnder1978 ⟨2019, 1, 30, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2019, 1, 31, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2019, 1, 30, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2019, 5, 15, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2019, 5, 16, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2019, 5, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2019, 5, 22, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .welshPrimaryUnder1978 ⟨2019, 5, 22, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2019, 5, 22, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2019, 9, 10, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2019, 9, 11, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2019, 9, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2019, 1, 15, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2019, 1, 16, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2019, 1, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2019, 1, 17, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2019, 1, 18, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2019, 1, 17, by decide +kernel⟩ .commencement (.monthsFromAssent 3) .unconditional = .dated .commencement ⟨2019, 4, 17, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2019, 3, 29, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2019, 3, 30, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2019, 4, 24, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2019, 4, 25, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2019, 4, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2019, 4, 24, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .scottishParliamentAct ⟨2019, 5, 31, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .scottishParliamentAct ⟨2019, 6, 6, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2019, 6, 7, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2019, 6, 6, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2019, 6, 11, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2019, 6, 12, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2019, 6, 11, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2019, 6, 13, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2019, 6, 14, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2019, 6, 13, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2019, 7, 12, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2019, 7, 13, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2019, 7, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2019, 7, 18, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2019, 7, 19, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2019, 7, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2019, 7, 18, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2019, 7, 19, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2019, 7, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2019, 7, 18, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2019, 7, 19, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2019, 7, 18, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2019, 9, 18, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2019, 7, 25, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2019, 7, 26, by decide +kernel⟩ := by
  decide +kernel
