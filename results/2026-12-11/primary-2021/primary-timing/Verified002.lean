import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .parliamentAct ⟨2021, 4, 29, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2021, 6, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 4, 29, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2021, 4, 29, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2021, 4, 29, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 4, 29, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2021, 4, 29, by decide +kernel⟩ .commencement (.statutoryEvent none) .unconditional = .eventUnobserved ∧
    readClause .parliamentAct ⟨2021, 4, 29, by decide +kernel⟩ .commencement (.statutoryEvent none) .unconditional = .eventUnobserved ∧
    readClause .parliamentAct ⟨2021, 4, 29, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2021, 4, 29, by decide +kernel⟩ .commencement (.statutoryEvent none) .unconditional = .eventUnobserved ∧
    readClause .parliamentAct ⟨2021, 4, 29, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2021, 4, 29, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2021, 10, 20, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2021, 10, 20, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 10, 20, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2021, 2, 11, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2021, 2, 11, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2021, 2, 11, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2021, 2, 11, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 2, 11, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2021, 2, 11, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 2, 11, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2021, 2, 11, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 2, 11, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2021, 4, 11, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 2, 11, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2021, 2, 11, by decide +kernel⟩ .commencement .unresolved .unconditional = .unresolvedWording ∧
    readClause .parliamentAct ⟨2021, 3, 1, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2021, 3, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 3, 1, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .parliamentAct ⟨2021, 3, 1, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2021, 3, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 3, 15, by decide +kernel⟩ .commencement .statutoryDefault .unconditional = .dated .commencement ⟨2021, 3, 15, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 3, 15, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2020, 4, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2020, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 3, 15, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2020, 4, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2020, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 3, 15, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2019, 4, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2019, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 3, 15, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2019, 4, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2019, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 3, 15, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2018, 4, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2018, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 3, 15, by decide +kernel⟩ .temporalApplication (.namedDay ⟨2018, 4, 1, by decide +kernel⟩) .unconditional = .dated .temporalApplication ⟨2018, 4, 1, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 3, 15, by decide +kernel⟩ .commencement (.daysFromAssent 0) .unconditional = .dated .commencement ⟨2021, 3, 15, by decide +kernel⟩ ∧
    readClause .parliamentAct ⟨2021, 3, 15, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by
  decide +kernel
