import UKLaw.Interpretation.EventCommencement

open Std.Time UKLaw.Interpretation

theorem earlierOrderHasNoDayWithinBothWrittenBounds (day : PlainDate) :
    ¬ InstrumentDates.betweenWrittenDays ⟨2025, 12, 31, by decide +kernel⟩ ⟨2025, 1, 2, by decide +kernel⟩ day := by
  apply InstrumentDates.reversedWrittenDaysAdmitNoCandidate
  decide +kernel

example : EventCommencement.activation ⟨2025, 12, 31, by decide +kernel⟩ (some ⟨2025, 12, 31, by decide +kernel⟩)
      ⟨2025, 12, 31, by decide +kernel⟩ = .sameDaySequenceUnknown ∧
    InstrumentDates.betweenWrittenDays ⟨2025, 12, 31, by decide +kernel⟩ ⟨2026, 1, 2, by decide +kernel⟩
      ⟨2026, 1, 1, by decide +kernel⟩ := by
  unfold InstrumentDates.betweenWrittenDays
  decide +kernel
