import UKLaw.Interpretation.ProvisionLifecycle
open Std.Time UKLaw.Interpretation.AppointedCommencement
open UKLaw.Interpretation.ProvisionAssessment UKLaw.Interpretation.ProvisionLifecycle
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases : List (TerritorialEvidence × List PlainDate × List PlainDate × Option DayBoundary × Bool × StartReading × OrdinaryReading × Nat) := [
  (.unresolvedExtent, [], [], none, false, .extentUnresolved, .startNeedsReview, 32478),
  (.unresolvedExtent, [], [], none, true, .extentUnresolved, .startNeedsReview, 170782),
  (.outsidePublishedExtent, [], [], none, true, .outsidePublishedExtent, .outsidePublishedExtent, 1926),
  (.insidePublishedExtent, [], [], none, true, .noWholeAuthorityLocated, .startNeedsReview, 637),
  (.insidePublishedExtent, [⟨2014, 3, 11, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2014, 3, 11, by decide +kernel⟩), .laterEffectNeedsReview, 5)
]

example : cases.all (fun (extent, whole, rest, endAt, later, start, ordinary, _) => readStart ⟨2026, 12, 11, by decide +kernel⟩ extent whole rest == start && readOrdinary ⟨2026, 12, 11, by decide +kernel⟩ start endAt later == ordinary) = true ∧
    (cases.map (fun (_, _, _, _, _, _, _, count) => count)).sum = 205828 := by decide +kernel
