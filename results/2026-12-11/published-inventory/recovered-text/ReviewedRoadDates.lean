import UKLaw.Interpretation.InstrumentDates

open Std.Time UKLaw.Interpretation.InstrumentDates

private def asOf : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩
private def dates : List (PlainDate × PlainDate) := [
  (⟨2026, 2, 2, by decide +kernel⟩, ⟨2026, 9, 30, by decide +kernel⟩),
  (⟨2026, 2, 11, by decide +kernel⟩, ⟨2026, 2, 28, by decide +kernel⟩),
]

theorem bothPrintsGiveAnEarlierStartAndAnEndBeforeTheAudit :
    dates.all (fun (start, ended) => (compare start ended == .lt && compare ended asOf == .lt)) = true :=
  by decide +kernel
