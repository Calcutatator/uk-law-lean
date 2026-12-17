import UKLaw.Interpretation.ProvisionLifecycle
open Std.Time UKLaw.Interpretation.AppointedCommencement
open UKLaw.Interpretation.ProvisionAssessment UKLaw.Interpretation.ProvisionLifecycle
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases : List (TerritorialEvidence × List PlainDate × List PlainDate × Option DayBoundary × Bool × StartReading × OrdinaryReading × Nat) := [
  (.insidePublishedExtent, [], [⟨2024, 5, 17, by decide +kernel⟩], none, true, (.fullyStartedBy ⟨2024, 5, 17, by decide +kernel⟩), .laterEffectNeedsReview, 4),
  (.insidePublishedExtent, [⟨2022, 9, 29, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2022, 9, 29, by decide +kernel⟩), .laterEffectNeedsReview, 20),
  (.insidePublishedExtent, [⟨2021, 12, 15, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2021, 12, 15, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 124)
]

example : cases.all (fun (extent, whole, rest, endAt, later, start, ordinary, _) => readStart ⟨2026, 12, 11, by decide +kernel⟩ extent whole rest == start && readOrdinary ⟨2026, 12, 11, by decide +kernel⟩ start endAt later == ordinary) = true ∧
    (cases.map (fun (_, _, _, _, _, _, _, count) => count)).sum = 148 := by decide +kernel
