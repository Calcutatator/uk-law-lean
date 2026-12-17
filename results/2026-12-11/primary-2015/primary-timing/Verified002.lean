import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2015, 2, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement (.monthsFromAssent 18) .unconditional = .dated .commencement ⟨2016, 8, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2015, 2, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2015, 4, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2015, 4, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2015, 2, 13, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2015, 4, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2015, 2, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2015, 4, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2015, 2, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2015, 4, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement (.namedDay ⟨2016, 6, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2016, 6, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2015, 4, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2015, 2, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2015, 4, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 2, 12, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2015, 2, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 3, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2015, 3, 3, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 3, by decide +kernel⟩ .commencement (.namedDay ⟨2015, 4, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2015, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 3, by decide +kernel⟩ .commencement (.namedDay ⟨2015, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2015, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 3, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2015, 3, 3, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2015, 3, 3, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2015, 3, 3, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2015, 3, 3, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2015, 5, 3, by decide +kernel⟩ := by
  decide +kernel
