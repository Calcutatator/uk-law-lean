import UKLaw.Interpretation.ProvisionLifecycle
open Std.Time UKLaw.Interpretation.AppointedCommencement
open UKLaw.Interpretation.ProvisionAssessment UKLaw.Interpretation.ProvisionLifecycle
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases : List (TerritorialEvidence × List PlainDate × List PlainDate × Option DayBoundary × Bool × StartReading × OrdinaryReading × Nat) := [
  (.insidePublishedExtent, [⟨2021, 6, 14, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2021, 6, 14, by decide +kernel⟩), .laterEffectNeedsReview, 292),
  (.insidePublishedExtent, [⟨2020, 12, 17, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2020, 12, 17, by decide +kernel⟩), .laterEffectNeedsReview, 44),
  (.insidePublishedExtent, [⟨2023, 12, 31, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2023, 12, 31, by decide +kernel⟩), .laterEffectNeedsReview, 4),
  (.insidePublishedExtent, [⟨2021, 3, 1, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2021, 3, 1, by decide +kernel⟩), .laterEffectNeedsReview, 88),
  (.insidePublishedExtent, [⟨2023, 5, 23, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2023, 5, 23, by decide +kernel⟩), .laterEffectNeedsReview, 40)
]

example : cases.all (fun (extent, whole, rest, endAt, later, start, ordinary, _) => readStart ⟨2026, 12, 11, by decide +kernel⟩ extent whole rest == start && readOrdinary ⟨2026, 12, 11, by decide +kernel⟩ start endAt later == ordinary) = true ∧
    (cases.map (fun (_, _, _, _, _, _, _, count) => count)).sum = 468 := by decide +kernel
