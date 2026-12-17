import UKLaw.Interpretation.AuthorityEvidence
open UKLaw.Interpretation.AuthorityEvidence
set_option maxHeartbeats 0
set_option maxRecDepth 8192
private def cases : List Comparison := [
  ⟨false, .insidePublishedExtent, [⟨⟨2010, 9, 1, by decide +kernel⟩, .whole, true⟩], [], [], .noWholeAuthorityLocated, 6⟩,
  ⟨false, .outsidePublishedExtent, [⟨⟨2010, 9, 1, by decide +kernel⟩, .whole, true⟩], [], [], .outsidePublishedExtent, 6⟩,
  ⟨true, .insidePublishedExtent, [⟨⟨2011, 1, 25, by decide +kernel⟩, .whole, true⟩], [⟨2011, 1, 25, by decide +kernel⟩], [], (.wholeStarted ⟨2011, 1, 25, by decide +kernel⟩), 24⟩,
  ⟨true, .unresolvedExtent, [⟨⟨2010, 12, 16, by decide +kernel⟩, .whole, true⟩], [], [], .extentUnresolved, 8⟩,
  ⟨true, .insidePublishedExtent, [⟨⟨2011, 1, 1, by decide +kernel⟩, .whole, true⟩], [⟨2011, 1, 1, by decide +kernel⟩], [], (.wholeStarted ⟨2011, 1, 1, by decide +kernel⟩), 24⟩,
  ⟨true, .insidePublishedExtent, [⟨⟨2023, 1, 1, by decide +kernel⟩, .whole, true⟩], [⟨2023, 1, 1, by decide +kernel⟩], [], (.wholeStarted ⟨2023, 1, 1, by decide +kernel⟩), 8⟩,
  ⟨true, .insidePublishedExtent, [⟨⟨2010, 12, 16, by decide +kernel⟩, .whole, false⟩, ⟨⟨2010, 12, 16, by decide +kernel⟩, .whole, true⟩], [⟨2010, 12, 16, by decide +kernel⟩], [], (.wholeStarted ⟨2010, 12, 16, by decide +kernel⟩), 52⟩,
  ⟨true, .insidePublishedExtent, [⟨⟨2011, 2, 16, by decide +kernel⟩, .whole, false⟩, ⟨⟨2011, 2, 16, by decide +kernel⟩, .whole, false⟩], [], [], .noWholeAuthorityLocated, 8⟩,
  ⟨true, .insidePublishedExtent, [⟨⟨2011, 2, 16, by decide +kernel⟩, .whole, false⟩, ⟨⟨2011, 2, 16, by decide +kernel⟩, .whole, true⟩], [⟨2011, 2, 16, by decide +kernel⟩], [], (.wholeStarted ⟨2011, 2, 16, by decide +kernel⟩), 16⟩,
  ⟨true, .insidePublishedExtent, [⟨⟨2010, 12, 16, by decide +kernel⟩, .whole, false⟩, ⟨⟨2010, 12, 16, by decide +kernel⟩, .whole, false⟩], [], [], .noWholeAuthorityLocated, 8⟩,
  ⟨true, .insidePublishedExtent, [⟨⟨2011, 2, 16, by decide +kernel⟩, .whole, true⟩], [⟨2011, 2, 16, by decide +kernel⟩], [], (.wholeStarted ⟨2011, 2, 16, by decide +kernel⟩), 20⟩,
  ⟨true, .insidePublishedExtent, [⟨⟨2010, 12, 17, by decide +kernel⟩, .whole, false⟩], [], [], .noWholeAuthorityLocated, 62⟩,
  ⟨true, .insidePublishedExtent, [⟨⟨2010, 12, 17, by decide +kernel⟩, .whole, true⟩], [⟨2010, 12, 17, by decide +kernel⟩], [], (.wholeStarted ⟨2010, 12, 17, by decide +kernel⟩), 1146⟩,
  ⟨true, .insidePublishedExtent, [⟨⟨2010, 12, 17, by decide +kernel⟩, .whole, false⟩, ⟨⟨2010, 12, 17, by decide +kernel⟩, .whole, false⟩, ⟨⟨2010, 12, 17, by decide +kernel⟩, .whole, true⟩], [⟨2010, 12, 17, by decide +kernel⟩], [], (.wholeStarted ⟨2010, 12, 17, by decide +kernel⟩), 260⟩,
  ⟨true, .insidePublishedExtent, [⟨⟨2012, 3, 31, by decide +kernel⟩, .whole, true⟩], [⟨2012, 3, 31, by decide +kernel⟩], [], (.wholeStarted ⟨2012, 3, 31, by decide +kernel⟩), 52⟩,
  ⟨true, .insidePublishedExtent, [⟨⟨2010, 12, 17, by decide +kernel⟩, .whole, false⟩, ⟨⟨2010, 12, 17, by decide +kernel⟩, .whole, true⟩], [⟨2010, 12, 17, by decide +kernel⟩], [], (.wholeStarted ⟨2010, 12, 17, by decide +kernel⟩), 708⟩,
  ⟨true, .insidePublishedExtent, [⟨⟨2010, 12, 17, by decide +kernel⟩, .whole, false⟩, ⟨⟨2010, 12, 17, by decide +kernel⟩, .whole, false⟩], [], [], .noWholeAuthorityLocated, 2⟩,
  ⟨true, .outsidePublishedExtent, [⟨⟨2010, 12, 17, by decide +kernel⟩, .whole, false⟩, ⟨⟨2010, 12, 17, by decide +kernel⟩, .whole, false⟩], [], [], .outsidePublishedExtent, 2⟩,
  ⟨true, .insidePublishedExtent, [⟨⟨2010, 12, 21, by decide +kernel⟩, .whole, true⟩], [⟨2010, 12, 21, by decide +kernel⟩], [], (.wholeStarted ⟨2010, 12, 21, by decide +kernel⟩), 252⟩,
  ⟨true, .insidePublishedExtent, [⟨⟨2010, 4, 1, by decide +kernel⟩, .whole, true⟩], [⟨2010, 4, 1, by decide +kernel⟩], [], (.wholeStarted ⟨2010, 4, 1, by decide +kernel⟩), 73532⟩,
  ⟨true, .unresolvedExtent, [⟨⟨2010, 4, 1, by decide +kernel⟩, .whole, true⟩], [], [], .extentUnresolved, 12⟩,
  ⟨false, .insidePublishedExtent, [⟨⟨2010, 4, 1, by decide +kernel⟩, .whole, true⟩], [], [], .noWholeAuthorityLocated, 2924⟩,
  ⟨true, .insidePublishedExtent, [⟨⟨2011, 1, 21, by decide +kernel⟩, .whole, true⟩], [⟨2011, 1, 21, by decide +kernel⟩], [], (.wholeStarted ⟨2011, 1, 21, by decide +kernel⟩), 744⟩,
  ⟨false, .insidePublishedExtent, [⟨⟨2011, 1, 21, by decide +kernel⟩, .whole, true⟩], [], [], .noWholeAuthorityLocated, 16⟩,
  ⟨false, .insidePublishedExtent, [⟨⟨2010, 3, 18, by decide +kernel⟩, .whole, true⟩], [], [], .noWholeAuthorityLocated, 376⟩,
  ⟨true, .insidePublishedExtent, [⟨⟨2014, 8, 1, by decide +kernel⟩, .whole, true⟩], [⟨2014, 8, 1, by decide +kernel⟩], [], (.wholeStarted ⟨2014, 8, 1, by decide +kernel⟩), 24⟩,
  ⟨true, .outsidePublishedExtent, [⟨⟨2014, 8, 1, by decide +kernel⟩, .whole, false⟩], [], [], .outsidePublishedExtent, 8⟩,
  ⟨true, .insidePublishedExtent, [⟨⟨2014, 4, 6, by decide +kernel⟩, .whole, true⟩], [⟨2014, 4, 6, by decide +kernel⟩], [], (.wholeStarted ⟨2014, 4, 6, by decide +kernel⟩), 3⟩,
  ⟨true, .outsidePublishedExtent, [⟨⟨2014, 4, 6, by decide +kernel⟩, .whole, false⟩], [], [], .outsidePublishedExtent, 1⟩,
  ⟨true, .insidePublishedExtent, [⟨⟨2013, 12, 1, by decide +kernel⟩, .whole, true⟩], [⟨2013, 12, 1, by decide +kernel⟩], [], (.wholeStarted ⟨2013, 12, 1, by decide +kernel⟩), 123⟩,
  ⟨true, .outsidePublishedExtent, [⟨⟨2013, 12, 1, by decide +kernel⟩, .whole, false⟩], [], [], .outsidePublishedExtent, 28⟩,
  ⟨true, .insidePublishedExtent, [⟨⟨2013, 12, 1, by decide +kernel⟩, .whole, false⟩], [], [], .noWholeAuthorityLocated, 13⟩,
  ⟨true, .outsidePublishedExtent, [⟨⟨2010, 3, 18, by decide +kernel⟩, .whole, false⟩], [], [], .outsidePublishedExtent, 7⟩,
  ⟨true, .insidePublishedExtent, [⟨⟨2010, 3, 25, by decide +kernel⟩, .whole, false⟩, ⟨⟨2010, 3, 25, by decide +kernel⟩, .whole, false⟩, ⟨⟨2010, 3, 25, by decide +kernel⟩, .whole, true⟩], [⟨2010, 3, 25, by decide +kernel⟩], [], (.wholeStarted ⟨2010, 3, 25, by decide +kernel⟩), 760⟩,
  ⟨false, .insidePublishedExtent, [⟨⟨2010, 3, 25, by decide +kernel⟩, .whole, false⟩, ⟨⟨2010, 3, 25, by decide +kernel⟩, .whole, false⟩, ⟨⟨2010, 3, 25, by decide +kernel⟩, .whole, true⟩], [], [], .noWholeAuthorityLocated, 60⟩,
  ⟨true, .outsidePublishedExtent, [⟨⟨2010, 3, 25, by decide +kernel⟩, .whole, false⟩], [], [], .outsidePublishedExtent, 156⟩,
  ⟨true, .insidePublishedExtent, [⟨⟨2010, 5, 25, by decide +kernel⟩, .whole, true⟩], [⟨2010, 5, 25, by decide +kernel⟩], [], (.wholeStarted ⟨2010, 5, 25, by decide +kernel⟩), 200⟩,
  ⟨true, .outsidePublishedExtent, [⟨⟨2010, 5, 25, by decide +kernel⟩, .whole, false⟩], [], [], .outsidePublishedExtent, 200⟩
]
example : cases.all (Comparison.matchesEvidence ⟨2026, 12, 11, by decide +kernel⟩) = true ∧
    (cases.map (·.occurrences)).sum = 81851 := by decide +kernel
