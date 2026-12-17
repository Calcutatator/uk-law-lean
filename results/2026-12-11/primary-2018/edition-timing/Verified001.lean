import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .scottishParliamentAct ⟨2018, 6, 5, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2018, 6, 22, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2018, 6, 23, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2018, 7, 6, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2018, 7, 7, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2018, 7, 6, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2018, 7, 6, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2018, 7, 7, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2018, 7, 6, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2018, 7, 11, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2018, 7, 12, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2018, 7, 11, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .scottishParliamentAct ⟨2018, 12, 18, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2018, 12, 19, by decide +kernel⟩ ∧
    readClause .scottishParliamentAct ⟨2018, 12, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2018, 5, 10, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2018, 5, 10, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2018, 5, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2018, 5, 10, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2018, 5, 10, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2018, 5, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2018, 5, 10, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2018, 5, 10, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2018, 5, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2018, 5, 10, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2018, 5, 10, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2018, 5, 10, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2018, 5, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2018, 5, 10, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2018, 5, 10, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2018, 5, 10, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2018, 12, 20, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2018, 12, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2018, 12, 20, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2018, 12, 20, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2018, 12, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2018, 12, 20, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2018, 12, 20, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2018, 12, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2018, 12, 20, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2018, 12, 20, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2018, 12, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2018, 12, 20, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2018, 11, 1, by decide +kernel⟩ .commencement (.daysFromAssent 28) .unconditional = .dated .commencement ⟨2018, 11, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2018, 2, 8, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2018, 2, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2018, 2, 8, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by
  decide +kernel
