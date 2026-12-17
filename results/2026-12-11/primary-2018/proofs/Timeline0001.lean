import UKLaw.Interpretation.ProvisionLifecycle
open Std.Time UKLaw.Interpretation.AppointedCommencement
open UKLaw.Interpretation.ProvisionAssessment UKLaw.Interpretation.ProvisionLifecycle
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases : List (TerritorialEvidence × List PlainDate × List PlainDate × Option DayBoundary × Bool × StartReading × OrdinaryReading × Nat) := [
  (.insidePublishedExtent, [⟨2018, 9, 13, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2018, 9, 13, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 20),
  (.insidePublishedExtent, [⟨2022, 3, 31, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2022, 3, 31, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 146),
  (.insidePublishedExtent, [], [⟨2022, 3, 31, by decide +kernel⟩], none, false, (.fullyStartedBy ⟨2022, 3, 31, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 12),
  (.insidePublishedExtent, [⟨2019, 10, 28, by decide +kernel⟩], [⟨2022, 3, 31, by decide +kernel⟩], none, false, (.wholeStarted ⟨2019, 10, 28, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 2),
  (.insidePublishedExtent, [⟨2022, 8, 18, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2022, 8, 18, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 14),
  (.insidePublishedExtent, [⟨2018, 11, 1, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2018, 11, 1, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 18),
  (.insidePublishedExtent, [⟨2022, 6, 6, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2022, 6, 6, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 1583),
  (.insidePublishedExtent, [⟨2022, 2, 24, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2022, 2, 24, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 60),
  (.insidePublishedExtent, [⟨2019, 4, 1, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2019, 4, 1, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 158),
  (.insidePublishedExtent, [⟨2019, 2, 20, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2019, 2, 20, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 108),
  (.insidePublishedExtent, [], [⟨2020, 4, 6, by decide +kernel⟩], none, false, (.fullyStartedBy ⟨2020, 4, 6, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 28),
  (.insidePublishedExtent, [⟨2019, 3, 20, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2019, 3, 20, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 40)
]

example : cases.all (fun (extent, whole, rest, endAt, later, start, ordinary, _) => readStart ⟨2026, 12, 11, by decide +kernel⟩ extent whole rest == start && readOrdinary ⟨2026, 12, 11, by decide +kernel⟩ start endAt later == ordinary) = true ∧
    (cases.map (fun (_, _, _, _, _, _, _, count) => count)).sum = 2189 := by decide +kernel
