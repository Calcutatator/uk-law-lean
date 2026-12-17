import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .welshPrimaryUnder1978 ⟨2016, 1, 18, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2016, 1, 19, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2016, 1, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2016, 1, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2016, 1, 18, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2016, 1, 19, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2016, 3, 21, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2016, 3, 21, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2016, 3, 21, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2016, 5, 21, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2016, 3, 21, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2016, 3, 21, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2016, 3, 21, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2016, 3, 21, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2016, 5, 21, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2016, 3, 21, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2016, 3, 21, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .welshPrimaryUnder1978 ⟨2016, 4, 25, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2016, 4, 26, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2016, 4, 25, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2016, 1, 13, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2016, 1, 14, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2016, 1, 13, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2016, 1, 14, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2016, 1, 15, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2016, 1, 14, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2016, 1, 21, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2016, 1, 22, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2016, 1, 21, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2016, 1, 21, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .scottishParliamentAct ⟨2016, 1, 21, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .scottishParliamentAct ⟨2016, 1, 21, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2016, 1, 22, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2016, 1, 21, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .scottishParliamentAct ⟨2016, 2, 23, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2016, 2, 24, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2016, 2, 23, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2016, 2, 23, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2016, 2, 24, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2016, 3, 3, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2016, 3, 4, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2016, 3, 3, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2016, 3, 8, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2016, 3, 9, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2016, 3, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2016, 3, 9, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2016, 3, 10, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2016, 3, 9, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by
  decide +kernel
