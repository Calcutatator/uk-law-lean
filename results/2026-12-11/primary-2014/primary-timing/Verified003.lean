import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2014, 3, 13, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 3, 13, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2014, 3, 13, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 3, 13, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 3, 13, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2014, 3, 13, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 3, 13, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2014, 3, 13, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2014, 3, 13, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 3, 13, by decide +kernel⟩ .fallback .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 3, 13, by decide +kernel⟩ .fallback .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 3, 13, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 3, 13, by decide +kernel⟩ .fallback .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 3, 13, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 3, 13, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2014, 5, 14, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 5, 14, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2014, 7, 14, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 5, 14, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 5, 14, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 5, 14, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2014, 5, 14, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 5, 14, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2014, 5, 14, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2014, 5, 14, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2014, 5, 14, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 5, 14, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2014, 7, 14, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 5, 14, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 5, 14, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2014, 5, 14, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2014, 5, 14, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2014, 5, 14, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 5, 14, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 5, 14, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2014, 5, 14, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 5, 14, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2014, 7, 14, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 5, 14, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2014, 5, 14, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2014, 5, 14, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 5, 14, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2014, 7, 14, by decide +kernel⟩ := by
  decide +kernel
