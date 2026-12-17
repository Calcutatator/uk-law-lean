import UKLaw.Interpretation.ProvisionLifecycle
open Std.Time UKLaw.Interpretation.AppointedCommencement
open UKLaw.Interpretation.ProvisionAssessment UKLaw.Interpretation.ProvisionLifecycle
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases : List (TerritorialEvidence × List PlainDate × List PlainDate × Option DayBoundary × Bool × StartReading × OrdinaryReading × Nat) := [
  (.insidePublishedExtent, [⟨2019, 1, 1, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2019, 1, 1, by decide +kernel⟩), .laterEffectNeedsReview, 126),
  (.insidePublishedExtent, [⟨2019, 4, 1, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2019, 4, 1, by decide +kernel⟩), .laterEffectNeedsReview, 60),
  (.insidePublishedExtent, [], [⟨2017, 12, 28, by decide +kernel⟩], none, true, (.fullyStartedBy ⟨2017, 12, 28, by decide +kernel⟩), .laterEffectNeedsReview, 668),
  (.insidePublishedExtent, [⟨2017, 12, 28, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2017, 12, 28, by decide +kernel⟩), .laterEffectNeedsReview, 340),
  (.insidePublishedExtent, [⟨2018, 5, 1, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2018, 5, 1, by decide +kernel⟩), .laterEffectNeedsReview, 57),
  (.insidePublishedExtent, [⟨2017, 7, 31, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2017, 7, 31, by decide +kernel⟩), .laterEffectNeedsReview, 564),
  (.insidePublishedExtent, [⟨2018, 5, 25, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2018, 5, 25, by decide +kernel⟩), .laterEffectNeedsReview, 36),
  (.insidePublishedExtent, [⟨2020, 8, 1, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2020, 8, 1, by decide +kernel⟩), .laterEffectNeedsReview, 10),
  (.insidePublishedExtent, [⟨2017, 10, 1, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2017, 10, 1, by decide +kernel⟩), .laterEffectNeedsReview, 44),
  (.insidePublishedExtent, [⟨2020, 6, 1, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2020, 6, 1, by decide +kernel⟩), .laterEffectNeedsReview, 32),
  (.insidePublishedExtent, [⟨2021, 10, 29, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2021, 10, 29, by decide +kernel⟩), .laterEffectNeedsReview, 64),
  (.insidePublishedExtent, [⟨2018, 7, 1, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2018, 7, 1, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 28)
]

example : cases.all (fun (extent, whole, rest, endAt, later, start, ordinary, _) => readStart ⟨2026, 12, 11, by decide +kernel⟩ extent whole rest == start && readOrdinary ⟨2026, 12, 11, by decide +kernel⟩ start endAt later == ordinary) = true ∧
    (cases.map (fun (_, _, _, _, _, _, _, count) => count)).sum = 2029 := by decide +kernel
