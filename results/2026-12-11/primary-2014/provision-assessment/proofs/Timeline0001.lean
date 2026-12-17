import UKLaw.Interpretation.ProvisionLifecycle
open Std.Time UKLaw.Interpretation.AppointedCommencement
open UKLaw.Interpretation.ProvisionAssessment UKLaw.Interpretation.ProvisionLifecycle
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases : List (TerritorialEvidence × List PlainDate × List PlainDate × Option DayBoundary × Bool × StartReading × OrdinaryReading × Nat) := [
  (.insidePublishedExtent, [⟨2015, 11, 1, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2015, 11, 1, by decide +kernel⟩), .laterEffectNeedsReview, 24),
  (.insidePublishedExtent, [⟨2021, 7, 1, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2021, 7, 1, by decide +kernel⟩), .laterEffectNeedsReview, 24),
  (.insidePublishedExtent, [⟨2015, 3, 1, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2015, 3, 1, by decide +kernel⟩), .laterEffectNeedsReview, 152),
  (.insidePublishedExtent, [⟨2015, 4, 6, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2015, 4, 6, by decide +kernel⟩), .laterEffectNeedsReview, 80),
  (.insidePublishedExtent, [⟨2015, 3, 2, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2015, 3, 2, by decide +kernel⟩), .laterEffectNeedsReview, 44),
  (.insidePublishedExtent, [⟨2015, 1, 1, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩), .laterEffectNeedsReview, 562),
  (.insidePublishedExtent, [⟨2014, 7, 15, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2014, 7, 15, by decide +kernel⟩), .laterEffectNeedsReview, 158),
  (.insidePublishedExtent, [⟨2014, 12, 1, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2014, 12, 1, by decide +kernel⟩), .laterEffectNeedsReview, 36),
  (.insidePublishedExtent, [⟨2017, 12, 1, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2017, 12, 1, by decide +kernel⟩), .laterEffectNeedsReview, 24),
  (.insidePublishedExtent, [⟨2016, 7, 20, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2016, 7, 20, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 176),
  (.insidePublishedExtent, [⟨2014, 12, 17, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2014, 12, 17, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 272),
  (.insidePublishedExtent, [⟨2017, 1, 1, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2017, 1, 1, by decide +kernel⟩), .laterEffectNeedsReview, 44)
]

example : cases.all (fun (extent, whole, rest, endAt, later, start, ordinary, _) => readStart ⟨2026, 12, 11, by decide +kernel⟩ extent whole rest == start && readOrdinary ⟨2026, 12, 11, by decide +kernel⟩ start endAt later == ordinary) = true ∧
    (cases.map (fun (_, _, _, _, _, _, _, count) => count)).sum = 1596 := by decide +kernel
