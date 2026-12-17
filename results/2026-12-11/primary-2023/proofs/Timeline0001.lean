import UKLaw.Interpretation.ProvisionLifecycle
open Std.Time UKLaw.Interpretation.AppointedCommencement
open UKLaw.Interpretation.ProvisionAssessment UKLaw.Interpretation.ProvisionLifecycle
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases : List (TerritorialEvidence × List PlainDate × List PlainDate × Option DayBoundary × Bool × StartReading × OrdinaryReading × Nat) := [
  (.insidePublishedExtent, [⟨2023, 12, 1, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2023, 12, 1, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 1061),
  (.insidePublishedExtent, [⟨2024, 5, 1, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2024, 5, 1, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 200),
  (.insidePublishedExtent, [⟨2023, 11, 18, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2023, 11, 18, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 409),
  (.insidePublishedExtent, [⟨2023, 9, 18, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2023, 9, 18, by decide +kernel⟩), .laterEffectNeedsReview, 1),
  (.insidePublishedExtent, [⟨2025, 5, 1, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2025, 5, 1, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 15),
  (.insidePublishedExtent, [⟨2024, 1, 10, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2024, 1, 10, by decide +kernel⟩), .laterEffectNeedsReview, 8124),
  (.insidePublishedExtent, [⟨2023, 10, 26, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2023, 10, 26, by decide +kernel⟩), .laterEffectNeedsReview, 6272),
  (.insidePublishedExtent, [⟨2026, 11, 11, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2026, 11, 11, by decide +kernel⟩), .laterEffectNeedsReview, 108),
  (.insidePublishedExtent, [⟨2025, 1, 17, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2025, 1, 17, by decide +kernel⟩), .laterEffectNeedsReview, 52),
  (.insidePublishedExtent, [⟨2023, 11, 22, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2023, 11, 22, by decide +kernel⟩), .laterEffectNeedsReview, 8),
  (.insidePublishedExtent, [⟨2024, 1, 31, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2024, 1, 31, by decide +kernel⟩), .laterEffectNeedsReview, 869),
  (.insidePublishedExtent, [⟨2025, 7, 25, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2025, 7, 25, by decide +kernel⟩), .laterEffectNeedsReview, 28),
  (.insidePublishedExtent, [], [⟨2026, 11, 11, by decide +kernel⟩], none, true, (.fullyStartedBy ⟨2026, 11, 11, by decide +kernel⟩), .laterEffectNeedsReview, 76),
  (.insidePublishedExtent, [⟨2024, 10, 26, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2024, 10, 26, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 27),
  (.insidePublishedExtent, [⟨2023, 10, 26, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2023, 10, 26, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 2007),
  (.insidePublishedExtent, [⟨2024, 10, 1, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2024, 10, 1, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 33),
  (.insidePublishedExtent, [⟨2023, 12, 26, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2023, 12, 26, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 4583),
  (.insidePublishedExtent, [⟨2024, 9, 10, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2024, 9, 10, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 727),
  (.insidePublishedExtent, [⟨2024, 1, 31, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2024, 1, 31, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 471),
  (.insidePublishedExtent, [⟨2024, 1, 11, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2024, 1, 11, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 1684),
  (.insidePublishedExtent, [⟨2026, 9, 30, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2026, 9, 30, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 28),
  (.insidePublishedExtent, [⟨2023, 11, 21, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2023, 11, 21, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 1),
  (.insidePublishedExtent, [⟨2023, 11, 21, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2023, 11, 21, by decide +kernel⟩), .laterEffectNeedsReview, 1),
  (.insidePublishedExtent, [⟨2024, 1, 19, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2024, 1, 19, by decide +kernel⟩), .laterEffectNeedsReview, 336),
  (.insidePublishedExtent, [⟨2025, 2, 24, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2025, 2, 24, by decide +kernel⟩), .laterEffectNeedsReview, 7420),
  (.insidePublishedExtent, [], [⟨2025, 2, 24, by decide +kernel⟩], none, true, (.fullyStartedBy ⟨2025, 2, 24, by decide +kernel⟩), .laterEffectNeedsReview, 860),
  (.insidePublishedExtent, [⟨2024, 5, 23, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2024, 5, 23, by decide +kernel⟩), .laterEffectNeedsReview, 52),
  (.insidePublishedExtent, [], [⟨2024, 3, 31, by decide +kernel⟩], none, true, (.fullyStartedBy ⟨2024, 3, 31, by decide +kernel⟩), .laterEffectNeedsReview, 236),
  (.insidePublishedExtent, [⟨2026, 4, 14, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2026, 4, 14, by decide +kernel⟩), .laterEffectNeedsReview, 280),
  (.insidePublishedExtent, [], [⟨2025, 12, 2, by decide +kernel⟩], none, true, (.fullyStartedBy ⟨2025, 12, 2, by decide +kernel⟩), .laterEffectNeedsReview, 12),
  (.insidePublishedExtent, [⟨2024, 12, 2, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2024, 12, 2, by decide +kernel⟩), .laterEffectNeedsReview, 562),
  (.insidePublishedExtent, [⟨2024, 3, 31, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2024, 3, 31, by decide +kernel⟩), .laterEffectNeedsReview, 364),
  (.insidePublishedExtent, [⟨2024, 11, 1, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2024, 11, 1, by decide +kernel⟩), .laterEffectNeedsReview, 248),
  (.insidePublishedExtent, [⟨2024, 4, 25, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2024, 4, 25, by decide +kernel⟩), .laterEffectNeedsReview, 280),
  (.insidePublishedExtent, [⟨2024, 7, 25, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2024, 7, 25, by decide +kernel⟩), .laterEffectNeedsReview, 20),
  (.insidePublishedExtent, [⟨2024, 2, 12, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2024, 2, 12, by decide +kernel⟩), .laterEffectNeedsReview, 28),
  (.insidePublishedExtent, [⟨2023, 12, 26, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2023, 12, 26, by decide +kernel⟩), .laterEffectNeedsReview, 680),
  (.insidePublishedExtent, [⟨2025, 1, 31, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2025, 1, 31, by decide +kernel⟩), .laterEffectNeedsReview, 54),
  (.insidePublishedExtent, [], [⟨2024, 12, 2, by decide +kernel⟩], none, true, (.fullyStartedBy ⟨2024, 12, 2, by decide +kernel⟩), .laterEffectNeedsReview, 134),
  (.insidePublishedExtent, [], [⟨2024, 4, 26, by decide +kernel⟩], none, true, (.fullyStartedBy ⟨2024, 4, 26, by decide +kernel⟩), .laterEffectNeedsReview, 264),
  (.insidePublishedExtent, [⟨2024, 1, 15, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2024, 1, 15, by decide +kernel⟩), .laterEffectNeedsReview, 872),
  (.insidePublishedExtent, [], [⟨2025, 9, 1, by decide +kernel⟩], none, true, (.fullyStartedBy ⟨2025, 9, 1, by decide +kernel⟩), .laterEffectNeedsReview, 540),
  (.insidePublishedExtent, [], [⟨2024, 3, 4, by decide +kernel⟩], none, true, (.fullyStartedBy ⟨2024, 3, 4, by decide +kernel⟩), .laterEffectNeedsReview, 556),
  (.insidePublishedExtent, [], [⟨2024, 11, 7, by decide +kernel⟩], none, true, (.fullyStartedBy ⟨2024, 11, 7, by decide +kernel⟩), .laterEffectNeedsReview, 147),
  (.insidePublishedExtent, [⟨2024, 3, 4, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2024, 3, 4, by decide +kernel⟩), .laterEffectNeedsReview, 1332),
  (.insidePublishedExtent, [⟨2025, 3, 18, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2025, 3, 18, by decide +kernel⟩), .laterEffectNeedsReview, 56),
  (.insidePublishedExtent, [⟨2023, 10, 26, by decide +kernel⟩], [⟨2024, 4, 26, by decide +kernel⟩], none, true, (.wholeStarted ⟨2023, 10, 26, by decide +kernel⟩), .laterEffectNeedsReview, 24),
  (.insidePublishedExtent, [⟨2025, 11, 18, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2025, 11, 18, by decide +kernel⟩), .laterEffectNeedsReview, 132),
  (.insidePublishedExtent, [], [⟨2025, 3, 18, by decide +kernel⟩], none, true, (.fullyStartedBy ⟨2025, 3, 18, by decide +kernel⟩), .laterEffectNeedsReview, 88),
  (.insidePublishedExtent, [⟨2024, 3, 5, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2024, 3, 5, by decide +kernel⟩), .laterEffectNeedsReview, 8)
]

example : cases.all (fun (extent, whole, rest, endAt, later, start, ordinary, _) => readStart ⟨2026, 12, 11, by decide +kernel⟩ extent whole rest == start && readOrdinary ⟨2026, 12, 11, by decide +kernel⟩ start endAt later == ordinary) = true ∧
    (cases.map (fun (_, _, _, _, _, _, _, count) => count)).sum = 42370 := by decide +kernel
