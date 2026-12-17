import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2013, 12, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by
  decide +kernel
