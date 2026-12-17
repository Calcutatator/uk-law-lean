import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2018, 12, 20, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2018, 12, 20, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2018, 12, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2018, 12, 20, by decide +kernel⟩ .commencement (.monthsFromAssent 3) .unconditional = .dated .commencement ⟨2019, 3, 20, by decide +kernel⟩ := by
  decide +kernel
