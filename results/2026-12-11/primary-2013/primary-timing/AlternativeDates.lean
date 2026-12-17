import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .northernIrelandAct ⟨2013, 7, 8, by decide +kernel⟩ .commencement (.monthsFromAssent 1) .unconditional = .dated .commencement ⟨2013, 8, 8, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2013, 7, 8, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 1 1 0) .unconditional = .dated .commencement ⟨2013, 8, 9, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2013, 7, 8, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2013, 9, 8, by decide +kernel⟩ ∧
    readClause .northernIrelandAct ⟨2013, 7, 8, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 1 2 0) .unconditional = .dated .commencement ⟨2013, 9, 9, by decide +kernel⟩ := by
  decide +kernel
