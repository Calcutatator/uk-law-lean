import UKLaw.Interpretation.ProvisionLifecycle
open Std.Time UKLaw.Interpretation.AppointedCommencement
open UKLaw.Interpretation.ProvisionAssessment UKLaw.Interpretation.ProvisionLifecycle
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases : List (TerritorialEvidence × List PlainDate × List PlainDate × Option DayBoundary × Bool × StartReading × OrdinaryReading × Nat) := [
  (.insidePublishedExtent, [⟨2026, 11, 18, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2026, 11, 18, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 30),
  (.insidePublishedExtent, [⟨2027, 9, 1, by decide +kernel⟩], [], none, false, (.wholeStartScheduled ⟨2027, 9, 1, by decide +kernel⟩), .wholeStartScheduled, 54),
  (.insidePublishedExtent, [⟨2026, 6, 29, by decide +kernel⟩], [⟨2026, 6, 29, by decide +kernel⟩], none, false, (.wholeStarted ⟨2026, 6, 29, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 16),
  (.insidePublishedExtent, [], [⟨2026, 11, 27, by decide +kernel⟩], none, false, (.fullyStartedBy ⟨2026, 11, 27, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 98),
  (.insidePublishedExtent, [⟨2026, 11, 27, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2026, 11, 27, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 68),
  (.insidePublishedExtent, [⟨2026, 4, 29, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2026, 4, 29, by decide +kernel⟩), .laterEffectNeedsReview, 21),
  (.insidePublishedExtent, [⟨2026, 11, 13, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2026, 11, 13, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 32),
  (.insidePublishedExtent, [⟨2026, 11, 2, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2026, 11, 2, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 40),
  (.insidePublishedExtent, [⟨2026, 4, 12, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2026, 4, 12, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 22),
  (.insidePublishedExtent, [⟨2026, 8, 9, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2026, 8, 9, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 512),
  (.insidePublishedExtent, [⟨2026, 3, 6, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2026, 3, 6, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 356),
  (.insidePublishedExtent, [⟨2026, 5, 5, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2026, 5, 5, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 140),
  (.insidePublishedExtent, [⟨2026, 3, 5, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2026, 3, 5, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 680)
]

example : cases.all (fun (extent, whole, rest, endAt, later, start, ordinary, _) => readStart ⟨2026, 12, 11, by decide +kernel⟩ extent whole rest == start && readOrdinary ⟨2026, 12, 11, by decide +kernel⟩ start endAt later == ordinary) = true ∧
    (cases.map (fun (_, _, _, _, _, _, _, count) => count)).sum = 2069 := by decide +kernel
