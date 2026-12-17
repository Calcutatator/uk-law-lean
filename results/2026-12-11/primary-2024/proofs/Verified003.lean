import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2024, 5, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2024, 5, 24, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2024, 5, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2024, 5, 24, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2024, 7, 24, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2024, 5, 24, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2024, 7, 30, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2024, 7, 30, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2024, 9, 10, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2024, 11, 28, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2024, 11, 28, by decide +kernel⟩ := by
  decide +kernel
