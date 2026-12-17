import UKLaw.Interpretation.ProvisionLifecycle
open Std.Time UKLaw.Interpretation.AppointedCommencement
open UKLaw.Interpretation.ProvisionAssessment UKLaw.Interpretation.ProvisionLifecycle
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases : List (TerritorialEvidence × List PlainDate × List PlainDate × Option DayBoundary × Bool × StartReading × OrdinaryReading × Nat) := [
  (.insidePublishedExtent, [⟨2017, 3, 10, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2017, 3, 10, by decide +kernel⟩), .laterEffectNeedsReview, 66),
  (.insidePublishedExtent, [⟨2016, 3, 2, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2016, 3, 2, by decide +kernel⟩), .laterEffectNeedsReview, 30),
  (.insidePublishedExtent, [⟨2016, 1, 1, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2016, 1, 1, by decide +kernel⟩), .laterEffectNeedsReview, 377),
  (.insidePublishedExtent, [⟨2015, 10, 10, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2015, 10, 10, by decide +kernel⟩), .laterEffectNeedsReview, 100),
  (.insidePublishedExtent, [⟨2016, 4, 6, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2016, 4, 6, by decide +kernel⟩), .laterEffectNeedsReview, 132),
  (.insidePublishedExtent, [⟨2016, 10, 1, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2016, 10, 1, by decide +kernel⟩), .laterEffectNeedsReview, 100),
  (.insidePublishedExtent, [⟨2016, 5, 2, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2016, 5, 2, by decide +kernel⟩), .laterEffectNeedsReview, 52),
  (.insidePublishedExtent, [⟨2015, 10, 1, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2015, 10, 1, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 10),
  (.insidePublishedExtent, [⟨2015, 6, 25, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2015, 6, 25, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 4),
  (.insidePublishedExtent, [⟨2016, 9, 26, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2016, 9, 26, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 12),
  (.insidePublishedExtent, [⟨2015, 10, 15, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2015, 10, 15, by decide +kernel⟩), .laterEffectNeedsReview, 66),
  (.insidePublishedExtent, [⟨2015, 11, 1, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2015, 11, 1, by decide +kernel⟩), .laterEffectNeedsReview, 52),
  (.insidePublishedExtent, [⟨2015, 10, 29, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2015, 10, 29, by decide +kernel⟩), .laterEffectNeedsReview, 66),
  (.insidePublishedExtent, [⟨2015, 9, 21, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2015, 9, 21, by decide +kernel⟩), .laterEffectNeedsReview, 32),
  (.insidePublishedExtent, [⟨2015, 11, 25, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2015, 11, 25, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 108),
  (.insidePublishedExtent, [⟨2015, 12, 17, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2015, 12, 17, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 100)
]

example : cases.all (fun (extent, whole, rest, endAt, later, start, ordinary, _) => readStart ⟨2026, 12, 11, by decide +kernel⟩ extent whole rest == start && readOrdinary ⟨2026, 12, 11, by decide +kernel⟩ start endAt later == ordinary) = true ∧
    (cases.map (fun (_, _, _, _, _, _, _, count) => count)).sum = 1307 := by decide +kernel
