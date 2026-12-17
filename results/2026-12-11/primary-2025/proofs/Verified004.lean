import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2025, 12, 2, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2025, 12, 2, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 12, 2, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 12, 2, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 12, 2, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 12, 2, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2025, 12, 2, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 12, 2, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 12, 2, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2025, 12, 2, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 12, 2, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 12, 2, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2026, 2, 2, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 12, 18, by decide +kernel⟩ .commencement (.monthsFromAssent 3) .unconditional = .dated .commencement ⟨2026, 3, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 12, 18, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2026, 2, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 12, 18, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 12, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 12, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2025, 12, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2025, 12, 18, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 12, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 12, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2025, 12, 18, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2026, 2, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 12, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2025, 12, 18, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 12, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 12, 18, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 12, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 12, 18, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2026, 2, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 12, 18, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2026, 2, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 12, 18, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2026, 2, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 12, 18, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 12, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 12, 18, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2026, 2, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 12, 18, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 12, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 12, 18, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2026, 2, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 12, 18, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2025, 12, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 12, 18, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2026, 2, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 12, 18, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2026, 2, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 12, 18, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2026, 2, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 12, 18, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2026, 2, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2025, 12, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by
  decide +kernel
