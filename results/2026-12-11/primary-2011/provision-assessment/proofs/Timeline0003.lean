import UKLaw.Interpretation.ProvisionLifecycle
open Std.Time UKLaw.Interpretation.AppointedCommencement
open UKLaw.Interpretation.ProvisionAssessment UKLaw.Interpretation.ProvisionLifecycle
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases : List (TerritorialEvidence × List PlainDate × List PlainDate × Option DayBoundary × Bool × StartReading × OrdinaryReading × Nat) := [
  (.insidePublishedExtent, [⟨2011, 11, 16, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2011, 11, 16, by decide +kernel⟩), .laterEffectNeedsReview, 18),
  (.insidePublishedExtent, [], [⟨2012, 1, 15, by decide +kernel⟩], none, true, (.fullyStartedBy ⟨2012, 1, 15, by decide +kernel⟩), .laterEffectNeedsReview, 384),
  (.insidePublishedExtent, [], [⟨2013, 12, 17, by decide +kernel⟩], none, true, (.fullyStartedBy ⟨2013, 12, 17, by decide +kernel⟩), .laterEffectNeedsReview, 10),
  (.insidePublishedExtent, [], [⟨2012, 4, 6, by decide +kernel⟩], none, true, (.fullyStartedBy ⟨2012, 4, 6, by decide +kernel⟩), .laterEffectNeedsReview, 148),
  (.insidePublishedExtent, [], [⟨2012, 6, 18, by decide +kernel⟩], none, true, (.fullyStartedBy ⟨2012, 6, 18, by decide +kernel⟩), .laterEffectNeedsReview, 62),
  (.insidePublishedExtent, [], [⟨2012, 1, 15, by decide +kernel⟩, ⟨2012, 6, 18, by decide +kernel⟩], none, true, (.fullyStartedBy ⟨2012, 1, 15, by decide +kernel⟩), .laterEffectNeedsReview, 4),
  (.insidePublishedExtent, [⟨2012, 11, 9, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2012, 11, 9, by decide +kernel⟩), .laterEffectNeedsReview, 33),
  (.insidePublishedExtent, [⟨2011, 12, 3, by decide +kernel⟩], [⟨2012, 1, 15, by decide +kernel⟩], none, true, (.wholeStarted ⟨2011, 12, 3, by decide +kernel⟩), .laterEffectNeedsReview, 82),
  (.insidePublishedExtent, [⟨2013, 1, 15, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2013, 1, 15, by decide +kernel⟩), .laterEffectNeedsReview, 2),
  (.insidePublishedExtent, [], [⟨2012, 6, 7, by decide +kernel⟩], none, true, (.fullyStartedBy ⟨2012, 6, 7, by decide +kernel⟩), .laterEffectNeedsReview, 46),
  (.insidePublishedExtent, [⟨2013, 4, 1, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2013, 4, 1, by decide +kernel⟩), .laterEffectNeedsReview, 47),
  (.insidePublishedExtent, [], [⟨2012, 1, 15, by decide +kernel⟩, ⟨2012, 11, 22, by decide +kernel⟩], none, true, (.fullyStartedBy ⟨2012, 1, 15, by decide +kernel⟩), .laterEffectNeedsReview, 2),
  (.insidePublishedExtent, [⟨2012, 5, 31, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2012, 5, 31, by decide +kernel⟩), .laterEffectNeedsReview, 764),
  (.insidePublishedExtent, [⟨2011, 12, 3, by decide +kernel⟩], [⟨2012, 4, 1, by decide +kernel⟩], none, true, (.wholeStarted ⟨2011, 12, 3, by decide +kernel⟩), .laterEffectNeedsReview, 1),
  (.insidePublishedExtent, [⟨2011, 12, 3, by decide +kernel⟩], [⟨2012, 2, 18, by decide +kernel⟩], none, true, (.wholeStarted ⟨2011, 12, 3, by decide +kernel⟩), .laterEffectNeedsReview, 2),
  (.insidePublishedExtent, [], [⟨2012, 6, 27, by decide +kernel⟩], none, true, (.fullyStartedBy ⟨2012, 6, 27, by decide +kernel⟩), .laterEffectNeedsReview, 142),
  (.insidePublishedExtent, [⟨2012, 2, 1, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2012, 2, 1, by decide +kernel⟩), .laterEffectNeedsReview, 480),
  (.insidePublishedExtent, [⟨2012, 1, 15, by decide +kernel⟩], [⟨2012, 4, 1, by decide +kernel⟩], none, true, (.wholeStarted ⟨2012, 1, 15, by decide +kernel⟩), .laterEffectNeedsReview, 2),
  (.insidePublishedExtent, [], [⟨2013, 9, 1, by decide +kernel⟩], none, true, (.fullyStartedBy ⟨2013, 9, 1, by decide +kernel⟩), .laterEffectNeedsReview, 6),
  (.insidePublishedExtent, [⟨2012, 9, 1, by decide +kernel⟩], [⟨2013, 9, 1, by decide +kernel⟩], none, true, (.wholeStarted ⟨2012, 9, 1, by decide +kernel⟩), .laterEffectNeedsReview, 4),
  (.insidePublishedExtent, [⟨2012, 5, 1, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2012, 5, 1, by decide +kernel⟩), .laterEffectNeedsReview, 40),
  (.insidePublishedExtent, [], [⟨2012, 9, 1, by decide +kernel⟩], none, true, (.fullyStartedBy ⟨2012, 9, 1, by decide +kernel⟩), .laterEffectNeedsReview, 110),
  (.insidePublishedExtent, [⟨2012, 2, 1, by decide +kernel⟩], [⟨2012, 9, 1, by decide +kernel⟩], none, true, (.wholeStarted ⟨2012, 2, 1, by decide +kernel⟩), .laterEffectNeedsReview, 2),
  (.insidePublishedExtent, [⟨2011, 11, 17, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2011, 11, 17, by decide +kernel⟩), .laterEffectNeedsReview, 18),
  (.insidePublishedExtent, [⟨2012, 8, 1, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2012, 8, 1, by decide +kernel⟩), .laterEffectNeedsReview, 32),
  (.insidePublishedExtent, [], [⟨2013, 8, 1, by decide +kernel⟩], none, true, (.fullyStartedBy ⟨2013, 8, 1, by decide +kernel⟩), .laterEffectNeedsReview, 8),
  (.insidePublishedExtent, [⟨2012, 8, 1, by decide +kernel⟩], [⟨2013, 8, 1, by decide +kernel⟩], none, true, (.wholeStarted ⟨2012, 8, 1, by decide +kernel⟩), .laterEffectNeedsReview, 4),
  (.insidePublishedExtent, [⟨2012, 4, 1, by decide +kernel⟩], [⟨2013, 8, 1, by decide +kernel⟩], none, true, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩), .laterEffectNeedsReview, 2),
  (.insidePublishedExtent, [⟨2011, 11, 15, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2011, 11, 15, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 82),
  (.insidePublishedExtent, [⟨2012, 2, 14, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2012, 2, 14, by decide +kernel⟩), .laterEffectNeedsReview, 1611),
  (.insidePublishedExtent, [⟨2012, 2, 14, by decide +kernel⟩], [], none, false, (.wholeStarted ⟨2012, 2, 14, by decide +kernel⟩), .startedWithNoApplicableEndingLocated, 69),
  (.insidePublishedExtent, [⟨2012, 2, 14, by decide +kernel⟩], [], (some (.beginsDay ⟨2012, 9, 15, by decide +kernel⟩)), false, (.wholeStarted ⟨2012, 2, 14, by decide +kernel⟩), .endedUnderReviewedRule, 49),
  (.outsidePublishedExtent, [], [], (some (.beginsDay ⟨2012, 9, 15, by decide +kernel⟩)), false, .outsidePublishedExtent, .outsidePublishedExtent, 47),
  (.insidePublishedExtent, [⟨2011, 12, 15, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2011, 12, 15, by decide +kernel⟩), .laterEffectNeedsReview, 4424),
  (.insidePublishedExtent, [⟨2011, 12, 14, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2011, 12, 14, by decide +kernel⟩), .laterEffectNeedsReview, 248),
  (.insidePublishedExtent, [⟨2011, 12, 16, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2011, 12, 16, by decide +kernel⟩), .laterEffectNeedsReview, 12),
  (.insidePublishedExtent, [⟨2012, 3, 14, by decide +kernel⟩], [], none, true, (.wholeStarted ⟨2012, 3, 14, by decide +kernel⟩), .laterEffectNeedsReview, 8518)
]

example : cases.all (fun (extent, whole, rest, endAt, later, start, ordinary, _) => readStart ⟨2026, 12, 11, by decide +kernel⟩ extent whole rest == start && readOrdinary ⟨2026, 12, 11, by decide +kernel⟩ start endAt later == ordinary) = true ∧
    (cases.map (fun (_, _, _, _, _, _, _, count) => count)).sum = 17515 := by decide +kernel
