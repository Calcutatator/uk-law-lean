import UKLaw.Interpretation.InstrumentDates

open Std.Time UKLaw.Interpretation.InstrumentDates

set_option maxHeartbeats 0
set_option maxRecDepth 8192

private def asOf : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩
private def checks : List (Expression × Option PlainDate × Option PlainDate × Reading) := [
  (.namedDay ⟨2024, 9, 1, by decide +kernel⟩, some ⟨2024, 5, 16, by decide +kernel⟩, none, ⟨.calendarDay ⟨2024, 9, 1, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2024, 11, 21, by decide +kernel⟩, some ⟨2024, 10, 30, by decide +kernel⟩, none, ⟨.calendarDay ⟨2024, 11, 21, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2024, 3, 31, by decide +kernel⟩, some ⟨2024, 2, 26, by decide +kernel⟩, none, ⟨.calendarDay ⟨2024, 3, 31, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2025, 1, 1, by decide +kernel⟩, some ⟨2024, 12, 9, by decide +kernel⟩, none, ⟨.calendarDay ⟨2025, 1, 1, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.unresolved, some ⟨2024, 12, 12, by decide +kernel⟩, none, ⟨.unresolvedWording, none, false, false, false⟩),
  (.namedDay ⟨2024, 3, 22, by decide +kernel⟩, some ⟨2024, 3, 21, by decide +kernel⟩, none, ⟨.calendarDay ⟨2024, 3, 22, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2024, 4, 8, by decide +kernel⟩, some ⟨2024, 3, 25, by decide +kernel⟩, none, ⟨.calendarDay ⟨2024, 4, 8, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2024, 5, 1, by decide +kernel⟩, some ⟨2024, 3, 26, by decide +kernel⟩, none, ⟨.calendarDay ⟨2024, 5, 1, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.unresolved, some ⟨2024, 4, 3, by decide +kernel⟩, none, ⟨.unresolvedWording, none, false, false, false⟩),
  (.namedDay ⟨2025, 7, 11, by decide +kernel⟩, some ⟨2025, 6, 19, by decide +kernel⟩, none, ⟨.calendarDay ⟨2025, 7, 11, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.unresolved, some ⟨2025, 2, 14, by decide +kernel⟩, none, ⟨.unresolvedWording, none, false, false, false⟩),
  (.namedDay ⟨2025, 3, 31, by decide +kernel⟩, some ⟨2025, 3, 5, by decide +kernel⟩, none, ⟨.calendarDay ⟨2025, 3, 31, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2025, 4, 7, by decide +kernel⟩, some ⟨2025, 3, 26, by decide +kernel⟩, none, ⟨.calendarDay ⟨2025, 4, 7, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2024, 4, 1, by decide +kernel⟩, some ⟨2024, 3, 21, by decide +kernel⟩, none, ⟨.calendarDay ⟨2024, 4, 1, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2024, 4, 8, by decide +kernel⟩, some ⟨2024, 1, 23, by decide +kernel⟩, none, ⟨.calendarDay ⟨2024, 4, 8, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2024, 4, 1, by decide +kernel⟩, some ⟨2024, 2, 7, by decide +kernel⟩, none, ⟨.calendarDay ⟨2024, 4, 1, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2024, 4, 1, by decide +kernel⟩, some ⟨2024, 2, 21, by decide +kernel⟩, none, ⟨.calendarDay ⟨2024, 4, 1, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2024, 4, 1, by decide +kernel⟩, some ⟨2024, 3, 20, by decide +kernel⟩, none, ⟨.calendarDay ⟨2024, 4, 1, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2025, 11, 17, by decide +kernel⟩, some ⟨2025, 10, 21, by decide +kernel⟩, none, ⟨.calendarDay ⟨2025, 11, 17, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2026, 1, 1, by decide +kernel⟩, some ⟨2025, 11, 4, by decide +kernel⟩, none, ⟨.calendarDay ⟨2026, 1, 1, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2025, 3, 31, by decide +kernel⟩, some ⟨2025, 2, 18, by decide +kernel⟩, none, ⟨.calendarDay ⟨2025, 3, 31, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2024, 11, 8, by decide +kernel⟩, some ⟨2024, 10, 16, by decide +kernel⟩, none, ⟨.calendarDay ⟨2024, 11, 8, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2024, 11, 27, by decide +kernel⟩, some ⟨2024, 11, 6, by decide +kernel⟩, none, ⟨.calendarDay ⟨2024, 11, 27, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2024, 12, 13, by decide +kernel⟩, some ⟨2024, 11, 14, by decide +kernel⟩, none, ⟨.calendarDay ⟨2024, 12, 13, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.daysAfterMaking 21, some ⟨2024, 11, 19, by decide +kernel⟩, none, ⟨.calendarDay ⟨2024, 12, 10, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2024, 12, 18, by decide +kernel⟩, some ⟨2024, 12, 17, by decide +kernel⟩, none, ⟨.calendarDay ⟨2024, 12, 18, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2024, 4, 6, by decide +kernel⟩, some ⟨2024, 2, 22, by decide +kernel⟩, none, ⟨.calendarDay ⟨2024, 4, 6, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2024, 4, 1, by decide +kernel⟩, some ⟨2024, 2, 26, by decide +kernel⟩, none, ⟨.calendarDay ⟨2024, 4, 1, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2024, 3, 20, by decide +kernel⟩, some ⟨2024, 2, 20, by decide +kernel⟩, none, ⟨.calendarDay ⟨2024, 3, 20, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2024, 4, 1, by decide +kernel⟩, some ⟨2024, 3, 11, by decide +kernel⟩, none, ⟨.calendarDay ⟨2024, 4, 1, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2024, 4, 1, by decide +kernel⟩, some ⟨2024, 3, 12, by decide +kernel⟩, none, ⟨.calendarDay ⟨2024, 4, 1, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2024, 4, 8, by decide +kernel⟩, some ⟨2024, 3, 15, by decide +kernel⟩, none, ⟨.calendarDay ⟨2024, 4, 8, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2024, 5, 6, by decide +kernel⟩, some ⟨2024, 4, 12, by decide +kernel⟩, none, ⟨.calendarDay ⟨2024, 5, 6, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2024, 5, 24, by decide +kernel⟩, some ⟨2024, 5, 22, by decide +kernel⟩, none, ⟨.calendarDay ⟨2024, 5, 24, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2024, 6, 3, by decide +kernel⟩, some ⟨2024, 5, 29, by decide +kernel⟩, none, ⟨.calendarDay ⟨2024, 6, 3, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2025, 1, 1, by decide +kernel⟩, some ⟨2024, 7, 8, by decide +kernel⟩, none, ⟨.calendarDay ⟨2025, 1, 1, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.unresolved, some ⟨2024, 8, 21, by decide +kernel⟩, none, ⟨.unresolvedWording, none, false, false, false⟩),
  (.namedDay ⟨2024, 10, 1, by decide +kernel⟩, some ⟨2024, 9, 3, by decide +kernel⟩, none, ⟨.calendarDay ⟨2024, 10, 1, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2026, 4, 1, by decide +kernel⟩, some ⟨2025, 12, 15, by decide +kernel⟩, none, ⟨.calendarDay ⟨2026, 4, 1, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.unresolved, some ⟨2025, 7, 10, by decide +kernel⟩, none, ⟨.unresolvedWording, none, false, false, false⟩),
  (.daysAfterMaking 1, some ⟨2025, 7, 16, by decide +kernel⟩, none, ⟨.calendarDay ⟨2025, 7, 17, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2024, 11, 29, by decide +kernel⟩, some ⟨2024, 11, 6, by decide +kernel⟩, none, ⟨.calendarDay ⟨2024, 11, 29, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2024, 1, 30, by decide +kernel⟩, some ⟨2024, 1, 8, by decide +kernel⟩, none, ⟨.calendarDay ⟨2024, 1, 30, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2025, 11, 21, by decide +kernel⟩, some ⟨2025, 11, 19, by decide +kernel⟩, none, ⟨.calendarDay ⟨2025, 11, 21, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2025, 12, 25, by decide +kernel⟩, some ⟨2025, 11, 25, by decide +kernel⟩, none, ⟨.calendarDay ⟨2025, 12, 25, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2025, 12, 25, by decide +kernel⟩, some ⟨2025, 11, 28, by decide +kernel⟩, none, ⟨.calendarDay ⟨2025, 12, 25, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2026, 1, 1, by decide +kernel⟩, some ⟨2025, 12, 3, by decide +kernel⟩, none, ⟨.calendarDay ⟨2026, 1, 1, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.unresolved, some ⟨2025, 12, 3, by decide +kernel⟩, none, ⟨.unresolvedWording, none, false, false, false⟩),
  (.namedDay ⟨2026, 1, 1, by decide +kernel⟩, some ⟨2025, 12, 9, by decide +kernel⟩, none, ⟨.calendarDay ⟨2026, 1, 1, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2026, 10, 31, by decide +kernel⟩, some ⟨2025, 12, 12, by decide +kernel⟩, none, ⟨.calendarDay ⟨2026, 10, 31, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2025, 12, 31, by decide +kernel⟩, some ⟨2025, 12, 17, by decide +kernel⟩, none, ⟨.calendarDay ⟨2025, 12, 31, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩),
  (.namedDay ⟨2025, 3, 28, by decide +kernel⟩, some ⟨2025, 3, 4, by decide +kernel⟩, none, ⟨.calendarDay ⟨2025, 3, 28, by decide +kernel⟩, some .beforeAuditDay, false, false, false⟩)
]

theorem calendarReadingsAgree :
    checks.all (fun (expr, made, ended, expected) => decide (readDates expr made ended asOf = expected)) = true := by
  decide +kernel
