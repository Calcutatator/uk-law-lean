import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2015, 3, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2015, 3, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2015, 3, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2015, 5, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2015, 5, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2015, 5, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2015, 5, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2015, 3, 26, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 7, 21, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2015, 9, 21, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 11, 18, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2015, 11, 18, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2015, 11, 18, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2015, 4, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2015, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 11, 18, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2014, 1, 1, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2014, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 11, 18, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2015, 7, 15, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2015, 7, 15, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 11, 18, by decide +kernel⟩ .deemedCommencement (.namedDay ⟨2015, 7, 8, by decide +kernel⟩) .unconditional = .dated .deemedCommencement ⟨2015, 7, 8, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 11, 18, by decide +kernel⟩ .commencement (.namedDay ⟨2016, 1, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2016, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 11, 18, by decide +kernel⟩ .commencement (.namedDay ⟨2017, 1, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2017, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 11, 18, by decide +kernel⟩ .commencement (.namedDay ⟨2018, 1, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2018, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 11, 18, by decide +kernel⟩ .commencement (.namedDay ⟨2019, 1, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2019, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 11, 18, by decide +kernel⟩ .commencement (.namedDay ⟨2020, 1, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2020, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 11, 18, by decide +kernel⟩ .commencement (.namedDay ⟨2021, 1, 1, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2021, 1, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 11, 18, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2015, 11, 18, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 11, 25, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2015, 11, 25, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 12, 17, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2015, 12, 17, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2015, 12, 17, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording := by
  decide +kernel
