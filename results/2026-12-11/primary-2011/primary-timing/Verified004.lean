import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2011, 10, 18, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2011, 10, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 10, 18, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2011, 12, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 10, 18, by decide +kernel⟩ .commencement (.namedDay ⟨2013, 1, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2013, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 10, 18, by decide +kernel⟩ .commencement (.namedDay ⟨2014, 4, 6, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2014, 4, 6, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 11, 3, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2012, 1, 3, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 11, 3, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2011, 11, 3, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 11, 3, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2012, 1, 3, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 11, 3, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2011, 11, 3, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2011, 11, 3, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2011, 11, 3, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨1997, 1, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨1997, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 11, 3, by decide +kernel⟩ .deemedCommencement (.statutoryEvent (some ⟨2010, 7, 5, by decide +kernel⟩)) .unconditional = .dated .deemedCommencement ⟨2010, 7, 5, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 11, 3, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2011, 11, 3, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 11, 3, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2011, 11, 3, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 11, 3, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 2 0) .unconditional = .dated .commencement ⟨2012, 1, 3, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 11, 3, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2011, 11, 15, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2012, 1, 15, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 11, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2011, 11, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2011, 11, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2011, 11, 15, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2011, 11, 15, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 11, 15, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2011, 11, 16, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 11, 15, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2011, 11, 15, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 11, 15, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2012, 1, 15, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 11, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2011, 12, 14, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2012, 2, 14, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 12, 14, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2011, 12, 15, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 12, 14, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2011, 12, 14, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 12, 14, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2011, 12, 14, by decide +kernel⟩ .commencement (.monthsAndDaysBeginningFromAssent 0 2 0) .unconditional = .dated .commencement ⟨2012, 2, 14, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2011, 12, 14, by decide +kernel⟩ .commencement (.monthsFromAssent 3) .unconditional = .dated .commencement ⟨2012, 3, 14, by decide +kernel⟩ := by
  decide +kernel
