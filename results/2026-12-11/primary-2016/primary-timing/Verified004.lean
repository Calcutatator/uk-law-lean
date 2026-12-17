import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2016, 3, 23, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2016, 3, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 3, 23, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2016, 3, 23, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2016, 3, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 3, 23, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2016, 3, 23, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2016, 5, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 3, 23, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2016, 3, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 3, 23, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2016, 3, 23, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2016, 3, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 3, 23, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2016, 3, 23, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2016, 5, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 3, 23, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2016, 3, 23, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2016, 3, 23, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2016, 5, 23, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 5, 4, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2016, 5, 4, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2016, 5, 4, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 5, 4, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2016, 7, 4, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 5, 4, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2016, 5, 4, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2016, 5, 4, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2016, 5, 4, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2016, 5, 4, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 5, 4, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2016, 7, 4, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 5, 4, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2016, 5, 4, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2016, 5, 4, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 5, 4, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2016, 5, 4, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2016, 5, 4, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2016, 5, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2016, 5, 12, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2016, 5, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 5, 12, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2016, 7, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 5, 12, by decide +kernel⟩ .commencement (.monthsFromAssent 3) .unconditional = .dated .commencement ⟨2016, 8, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2016, 5, 12, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2016, 5, 12, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2016, 5, 12, by decide +kernel⟩ := by
  decide +kernel
