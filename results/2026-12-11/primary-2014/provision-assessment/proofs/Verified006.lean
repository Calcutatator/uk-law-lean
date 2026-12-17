import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2014, 12, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2015, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2015, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 12, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2015, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2015, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 12, 17, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 12, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2015, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2015, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 12, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2015, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2015, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 12, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2015, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2015, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 12, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2015, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2015, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 12, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2015, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2015, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 12, 17, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2014, 12, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2015, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2015, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2014, 12, 17, by decide +kernel⟩ .commencement (.namedDay ⟨2015, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2015, 4, 6, by decide +kernel⟩ := by
  decide +kernel
