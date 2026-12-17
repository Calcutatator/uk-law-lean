import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .scottishParliamentAct ⟨2011, 1, 6, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2011, 1, 20, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2011, 1, 20, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2011, 1, 20, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2011, 1, 20, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .scottishParliamentAct ⟨2011, 2, 23, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2011, 3, 16, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2011, 3, 17, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2011, 3, 31, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2011, 3, 31, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2011, 3, 31, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2011, 4, 7, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2011, 4, 7, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2011, 4, 7, by decide +kernel⟩ .fallback (.namedDay ⟨2012, 10, 1, by decide +kernel⟩) .unconditional = .dated .fallback ⟨2012, 10, 1, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2011, 4, 7, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2011, 4, 8, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2011, 4, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2011, 4, 20, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2011, 4, 20, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2011, 4, 21, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2011, 4, 20, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2011, 4, 20, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2011, 4, 20, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2011, 4, 21, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2011, 4, 20, by decide +kernel⟩ .commencement (.monthsFromAssent 3) .unconditional = .dated .commencement ⟨2011, 7, 20, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2011, 4, 20, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2011, 4, 21, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2011, 4, 20, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2011, 4, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2011, 4, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2011, 2, 9, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2011, 2, 9, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2011, 2, 9, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2011, 3, 16, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 2 0) .unconditional = .dated .commencement ⟨2011, 5, 16, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2011, 4, 7, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2011, 4, 8, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2011, 4, 7, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2011, 5, 10, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2011, 5, 11, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2011, 5, 10, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 2 0) .unconditional = .dated .commencement ⟨2011, 7, 10, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2011, 5, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2011, 5, 10, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 2 0) .unconditional = .dated .commencement ⟨2011, 7, 10, by decide +kernel⟩ := by
  decide +kernel
