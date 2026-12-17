import UKLaw.Interpretation.ProvisionLifecycle
open Std.Time UKLaw.Interpretation.AppointedCommencement
open UKLaw.Interpretation.ProvisionAssessment UKLaw.Interpretation.ProvisionLifecycle
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases : List (TerritorialEvidence × List PlainDate × List PlainDate × Option DayBoundary × Bool × StartReading × OrdinaryReading × Nat) := [
  (.insidePublishedExtent, [], [⟨2025, 10, 1, by decide +kernel⟩], none, true, (.fullyStartedBy ⟨2025, 10, 1, by decide +kernel⟩), .laterEffectNeedsReview, 100),
  (.insidePublishedExtent, [], [⟨2025, 10, 1, by decide +kernel⟩, ⟨2026, 1, 1, by decide +kernel⟩], none, true, (.fullyStartedBy ⟨2025, 10, 1, by decide +kernel⟩), .laterEffectNeedsReview, 8),
  (.insidePublishedExtent, [⟨2025, 12, 29, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2025, 12, 29, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 39),
  (.insidePublishedExtent, [⟨2024, 7, 24, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2024, 7, 24, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 124),
  (.insidePublishedExtent, [⟨2025, 7, 22, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2025, 7, 22, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 52),
  (.insidePublishedExtent, [⟨2025, 4, 3, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2025, 4, 3, by decide +kernel⟩), .laterEffectNeedsReview, 10),
  (.insidePublishedExtent, [⟨2025, 5, 9, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2025, 5, 9, by decide +kernel⟩), .laterEffectNeedsReview, 42),
  (.insidePublishedExtent, [⟨2026, 12, 18, by decide +kernel⟩], [], none, true, (.wholeStartScheduled ⟨2026, 12, 18, by decide +kernel⟩), .laterEffectNeedsReview, 32),
  (.insidePublishedExtent, [⟨2026, 9, 15, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2026, 9, 15, by decide +kernel⟩), .laterEffectNeedsReview, 36),
  (.insidePublishedExtent, [⟨2025, 6, 25, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2025, 6, 25, by decide +kernel⟩), .laterEffectNeedsReview, 60),
  (.insidePublishedExtent, [⟨2025, 12, 31, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2025, 12, 31, by decide +kernel⟩), .laterEffectNeedsReview, 44),
  (.insidePublishedExtent, [⟨2026, 1, 12, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2026, 1, 12, by decide +kernel⟩), .laterEffectNeedsReview, 20),
  (.insidePublishedExtent, [⟨2026, 3, 31, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2026, 3, 31, by decide +kernel⟩), .laterEffectNeedsReview, 10),
  (.insidePublishedExtent, [⟨2024, 11, 1, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2024, 11, 1, by decide +kernel⟩), .laterEffectNeedsReview, 24),
  (.insidePublishedExtent, [⟨2024, 6, 17, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2024, 6, 17, by decide +kernel⟩), .laterEffectNeedsReview, 20),
  (.insidePublishedExtent, [⟨2024, 8, 2, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2024, 8, 2, by decide +kernel⟩), .laterEffectNeedsReview, 32),
  (.insidePublishedExtent, [⟨2025, 5, 27, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2025, 5, 27, by decide +kernel⟩), .laterEffectNeedsReview, 12),
  (.insidePublishedExtent, [⟨2024, 10, 31, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2024, 10, 31, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 56),
  (.insidePublishedExtent, [⟨2025, 3, 3, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2025, 3, 3, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 34),
  (.insidePublishedExtent, [⟨2024, 7, 30, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2024, 7, 30, by decide +kernel⟩), .laterEffectNeedsReview, 244),
  (.insidePublishedExtent, [⟨2024, 10, 15, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2024, 10, 15, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 24),
  (.insidePublishedExtent, [⟨2024, 11, 28, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2024, 11, 28, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 231)
]

example : cases.all (fun (extent, whole, rest, endAt, later, start, ordinary, _) => readStart ⟨2026, 12, 11, by decide +kernel⟩ extent whole rest == start && readOrdinary ⟨2026, 12, 11, by decide +kernel⟩ start endAt later == ordinary) = true ∧
    (cases.map (fun (_, _, _, _, _, _, _, count) => count)).sum = 1254 := by decide +kernel
