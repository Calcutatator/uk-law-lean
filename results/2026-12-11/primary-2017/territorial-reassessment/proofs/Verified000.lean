import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .welshPrimaryUnder1978 ⟨2017, 5, 24, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2017, 5, 25, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2017, 5, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2017, 7, 3, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2017, 7, 3, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2017, 7, 3, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2017, 9, 7, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2017, 9, 8, by decide +kernel⟩ ∧
    readClause .welshPrimaryUnder1978 ⟨2017, 9, 7, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshPrimaryUnder1978 ⟨2017, 9, 7, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .scottishParliamentAct ⟨2017, 3, 31, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2017, 4, 1, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2017, 7, 25, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2017, 7, 26, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2017, 7, 25, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2017, 7, 28, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2017, 7, 29, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2017, 7, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2017, 8, 1, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2017, 8, 2, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2017, 8, 1, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2017, 10, 30, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2017, 10, 31, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2017, 10, 30, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2017, 12, 18, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2017, 12, 19, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2017, 12, 18, by decide +kernel⟩ .commencement (.namedDay ⟨2019, 7, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2019, 7, 1, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2017, 12, 18, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2018, 2, 18, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2017, 12, 18, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2017, 12, 19, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2017, 12, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2017, 12, 18, by decide +kernel⟩ .latestAppointment (.namedDay ⟨2021, 8, 31, by decide +kernel⟩) .unconditional = .dated .latestAppointment ⟨2021, 8, 31, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2017, 4, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2017, 4, 27, by decide +kernel⟩ .commencement (.statutoryEvent none) .unconditional = .eventUnobserved ∧
    readClause .parliamentAct ⟨2017, 11, 16, by decide +kernel⟩ .commencement (.daysFromAssent 28) .unconditional = .dated .commencement ⟨2017, 12, 14, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2017, 1, 16, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2017, 3, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2017, 1, 16, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2017, 1, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2017, 1, 16, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2017, 1, 31, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2017, 1, 31, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2017, 1, 31, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2017, 1, 31, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording := by
  decide +kernel
