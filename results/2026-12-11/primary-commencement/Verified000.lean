import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

set_option maxHeartbeats 0

theorem verifiedCommencement :
    readClause .welshAct ⟨2026, 1, 21, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 1, 22, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2026, 4, 27, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 4, 28, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2026, 4, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshAct ⟨2026, 4, 27, by decide +kernel⟩ .fallback (.namedDay ⟨2029, 3, 5, by decide +kernel⟩) .unconditional = .dated .fallback ⟨2029, 3, 5, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2026, 4, 27, by decide +kernel⟩ .fallback (.namedDay ⟨2030, 3, 4, by decide +kernel⟩) .unconditional = .dated .fallback ⟨2030, 3, 4, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2026, 4, 27, by decide +kernel⟩ .limitOnFallback (.namedDay ⟨2032, 3, 4, by decide +kernel⟩) .unconditional = .dated .limitOnFallback ⟨2032, 3, 4, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2026, 4, 27, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 4, 28, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2026, 4, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshAct ⟨2026, 4, 27, by decide +kernel⟩ .earliestAppointment (.namedDay ⟨2027, 4, 1, by decide +kernel⟩) .unconditional = .dated .earliestAppointment ⟨2027, 4, 1, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2026, 4, 27, by decide +kernel⟩ .latestAppointment (.namedDay ⟨2030, 4, 1, by decide +kernel⟩) .unconditional = .dated .latestAppointment ⟨2030, 4, 1, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2026, 2, 2, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 2, 3, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2026, 2, 2, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2026, 4, 2, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2026, 2, 2, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshAct ⟨2026, 4, 1, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 4, 2, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2026, 4, 1, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshAct ⟨2026, 4, 1, by decide +kernel⟩ .earliestAppointment (.statutoryEvent none) .unconditional = .eventUnobserved ∧
    readClause .welshAct ⟨2026, 4, 27, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 4, 28, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2026, 4, 27, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2026, 6, 27, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2026, 4, 27, by decide +kernel⟩ .commencement (.namedDay ⟨2027, 3, 31, by decide +kernel⟩) .unconditional = .dated .commencement ⟨2027, 3, 31, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2026, 4, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshAct ⟨2026, 4, 27, by decide +kernel⟩ .fallback (.monthsFromAssent 24) .unconditional = .dated .fallback ⟨2028, 4, 27, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2026, 4, 27, by decide +kernel⟩ .limitOnFallback (.monthsFromAssent 48) .unconditional = .dated .limitOnFallback ⟨2030, 4, 27, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2026, 4, 27, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 4, 28, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2026, 4, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshAct ⟨2026, 4, 27, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 4, 28, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2026, 4, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshAct ⟨2026, 4, 27, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 4, 28, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2026, 4, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment ∧
    readClause .welshAct ⟨2026, 4, 27, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 4, 28, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2026, 4, 27, by decide +kernel⟩ .commencement (.daysFromAssent 1) .unconditional = .dated .commencement ⟨2026, 4, 28, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2026, 4, 27, by decide +kernel⟩ .commencement (.monthsFromAssent 2) .unconditional = .dated .commencement ⟨2026, 6, 27, by decide +kernel⟩ ∧
    readClause .welshAct ⟨2026, 4, 27, by decide +kernel⟩ .commencement .byAppointment .unconditional = .delegatedAppointment := by
  decide +kernel
