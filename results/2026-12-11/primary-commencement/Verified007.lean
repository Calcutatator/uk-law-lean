import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2026, 2, 12, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2026, 2, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 2, 12, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2026, 4, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 2, 12, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2026, 2, 12, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 2, 12, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2026, 3, 5, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2026, 3, 5, by decide +kernel⟩ .commencement (.namedDay ⟨2026, 3, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2026, 3, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 5, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2026, 5, 5, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 5, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2026, 3, 5, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2026, 3, 5, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2026, 5, 5, by decide +kernel⟩ := by
  decide +kernel
