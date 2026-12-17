import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .welshPrimaryUnder1978 ⟨2014, 1, 27, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2014, 1, 27, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2014, 1, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2014, 1, 27, by decide +kernel⟩ .commencement (.namedDay ⟨2014, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2014, 4, 1, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2014, 1, 27, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2014, 1, 28, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2014, 5, 1, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .welshPrimaryUnder1978 ⟨2014, 5, 1, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2014, 5, 12, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2014, 5, 12, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2014, 5, 12, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .welshPrimaryUnder1978 ⟨2014, 5, 12, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2014, 7, 12, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2014, 5, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2014, 7, 30, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2014, 7, 30, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2014, 9, 17, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2014, 9, 17, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2014, 9, 17, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .welshPrimaryUnder1978 ⟨2014, 9, 17, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2014, 1, 17, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2014, 1, 18, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2014, 1, 17, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2014, 1, 21, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2014, 1, 21, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2014, 1, 21, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2014, 2, 19, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2014, 2, 20, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2014, 2, 19, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2014, 2, 25, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2014, 2, 26, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2014, 2, 25, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .scottishParliamentAct ⟨2014, 3, 12, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2014, 3, 13, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2014, 3, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2014, 3, 12, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2014, 3, 13, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2014, 3, 27, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2014, 3, 28, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2014, 3, 27, by decide +kernel⟩ .commencement (.daysFromAssent 7) .unconditional = .dated .commencement ⟨2014, 4, 3, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2014, 3, 27, by decide +kernel⟩ .commencement (.daysFromAssent 8) .unconditional = .dated .commencement ⟨2014, 4, 4, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2014, 3, 27, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2014, 3, 28, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2014, 3, 27, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2014, 3, 28, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2014, 3, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2014, 4, 1, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2014, 4, 2, by decide +kernel⟩ := by
  decide +kernel
