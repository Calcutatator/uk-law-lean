import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .welshPrimaryUnder1978 ⟨2015, 3, 12, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2015, 3, 12, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2015, 3, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2015, 4, 29, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2015, 4, 30, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2015, 4, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2015, 4, 29, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .welshPrimaryUnder1978 ⟨2015, 4, 29, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2015, 6, 29, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2015, 4, 29, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2015, 7, 6, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2015, 7, 6, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2015, 7, 6, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2015, 9, 6, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2015, 7, 6, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2015, 8, 5, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2015, 8, 5, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2015, 8, 5, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2015, 11, 25, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2016, 1, 25, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2015, 11, 25, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .scottishParliamentAct ⟨2015, 1, 13, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2015, 1, 14, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2015, 1, 13, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2015, 3, 11, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2015, 3, 12, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2015, 3, 25, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2015, 3, 26, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2015, 4, 1, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2015, 4, 2, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2015, 4, 1, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2015, 4, 8, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2015, 4, 9, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2015, 4, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2015, 7, 24, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2015, 7, 25, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2015, 7, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2015, 7, 24, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2015, 7, 25, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2015, 8, 4, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2015, 8, 5, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2015, 8, 4, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2015, 8, 4, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .scottishParliamentAct ⟨2015, 8, 4, by decide +kernel⟩ .commencement (.statutoryEvent none) .unconditional = .eventUnobserved ∧
    readClause .scottishParliamentAct ⟨2015, 8, 4, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2015, 8, 5, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2015, 8, 4, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2015, 8, 4, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2015, 8, 5, by decide +kernel⟩ := by
  decide +kernel
