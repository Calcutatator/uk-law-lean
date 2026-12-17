import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .welshPrimaryUnder1978 ⟨2013, 3, 4, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2013, 3, 5, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2013, 3, 4, by decide +kernel⟩ .commencement (.namedDay ⟨2013, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2013, 4, 1, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2013, 3, 4, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 2 0) .unconditional = .dated .commencement ⟨2013, 5, 4, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2013, 3, 4, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2013, 3, 4, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2013, 5, 4, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2013, 3, 4, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2013, 4, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2013, 4, 29, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2013, 4, 29, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2013, 7, 30, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2013, 7, 30, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2013, 7, 30, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2013, 9, 30, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2013, 7, 30, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2013, 9, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2013, 9, 10, by decide +kernel⟩ .earliestAppointment (.monthsAndDaysBeginningFromAssent 0 24 0) .unconditional = .dated .earliestAppointment ⟨2015, 9, 10, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2013, 9, 10, by decide +kernel⟩ .earliestAppointment (.statutoryEvent none) .unconditional = .eventUnobserved ∧
    readClause .welshPrimaryUnder1978 ⟨2013, 9, 10, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2013, 9, 10, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2013, 11, 4, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2013, 11, 5, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2013, 11, 4, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2013, 11, 4, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2013, 11, 4, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2013, 11, 5, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2013, 1, 10, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2013, 1, 11, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2013, 1, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2013, 2, 19, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2013, 2, 20, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2013, 2, 19, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2013, 3, 5, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2013, 3, 6, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2013, 3, 5, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2013, 3, 13, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2013, 3, 14, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2013, 4, 9, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2013, 4, 10, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2013, 4, 9, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2013, 5, 2, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2013, 5, 3, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2013, 5, 2, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2013, 6, 18, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2013, 6, 19, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2013, 6, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by
  decide +kernel
