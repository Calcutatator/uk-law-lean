import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2022, 6, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 4, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2022, 6, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 4, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2022, 6, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 4, 28, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 4, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 6, 28, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 6, 28, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 10, 25, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 10, 25, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 10, 25, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 10, 25, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2022, 12, 25, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 10, 25, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 10, 25, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 10, 25, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2022, 12, 6, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 12, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 12, 6, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 12, 6, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 12, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 12, 6, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2022, 12, 6, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2022, 12, 7, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2022, 12, 6, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2022, 12, 6, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2022, 12, 6, by decide +kernel⟩ := by
  decide +kernel
