import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .welshPrimaryUnder1978 ⟨2018, 1, 24, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2018, 1, 24, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2018, 1, 24, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .welshPrimaryUnder1978 ⟨2018, 1, 24, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2018, 1, 24, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2018, 1, 24, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2018, 3, 24, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2018, 1, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2018, 1, 24, by decide +kernel⟩ .earliestAppointment (.statutoryEvent none) .unconditional = .eventUnobserved ∧
    readClause .welshPrimaryUnder1978 ⟨2018, 1, 24, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2018, 1, 25, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2018, 1, 24, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2018, 3, 24, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2018, 1, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2018, 6, 6, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2018, 6, 7, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2018, 6, 13, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2018, 6, 14, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2018, 6, 13, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2018, 8, 9, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2018, 8, 10, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2018, 8, 9, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2018, 1, 12, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2018, 1, 13, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2018, 1, 12, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 1 1 1) .unconditional = .dated .commencement ⟨2018, 2, 14, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2018, 1, 12, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 1 1 2) .unconditional = .dated .commencement ⟨2018, 2, 15, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2018, 1, 18, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2018, 1, 19, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2018, 1, 24, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2018, 1, 25, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2018, 1, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2018, 3, 9, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2018, 3, 10, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2018, 3, 9, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2018, 3, 9, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2018, 3, 10, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2018, 3, 9, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2018, 3, 28, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2018, 3, 29, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2018, 4, 19, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2018, 4, 20, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2018, 5, 1, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2018, 5, 2, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2018, 5, 1, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2018, 6, 1, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2018, 6, 2, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2018, 6, 1, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2018, 6, 5, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2018, 6, 6, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2018, 6, 5, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2018, 8, 5, by decide +kernel⟩ := by
  decide +kernel
