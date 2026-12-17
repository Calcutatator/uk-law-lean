import UKLaw.Interpretation.AuthorityEvidence
open UKLaw.Interpretation.AuthorityEvidence
set_option maxHeartbeats 0
set_option maxRecDepth 8192
private def cases : List Comparison := [
  ⟨true, .insidePublishedExtent, [⟨⟨2011, 12, 16, by decide +kernel⟩, .whole, true⟩, ⟨⟨2012, 2, 14, by decide +kernel⟩, .whole, false⟩], [⟨2011, 12, 16, by decide +kernel⟩], [], (.wholeStarted ⟨2011, 12, 16, by decide +kernel⟩), 12⟩,
  ⟨true, .insidePublishedExtent, [⟨⟨2012, 2, 14, by decide +kernel⟩, .whole, false⟩, ⟨⟨2012, 7, 1, by decide +kernel⟩, .whole, true⟩], [⟨2012, 7, 1, by decide +kernel⟩], [], (.wholeStarted ⟨2012, 7, 1, by decide +kernel⟩), 36⟩,
  ⟨true, .insidePublishedExtent, [⟨⟨2012, 3, 14, by decide +kernel⟩, .whole, true⟩], [⟨2012, 3, 14, by decide +kernel⟩], [], (.wholeStarted ⟨2012, 3, 14, by decide +kernel⟩), 8518⟩,
  ⟨true, .outsidePublishedExtent, [⟨⟨2012, 3, 14, by decide +kernel⟩, .whole, true⟩], [], [], .outsidePublishedExtent, 7630⟩,
  ⟨false, .insidePublishedExtent, [⟨⟨2012, 3, 14, by decide +kernel⟩, .whole, true⟩], [], [], .noWholeAuthorityLocated, 1533⟩,
  ⟨false, .outsidePublishedExtent, [⟨⟨2012, 3, 14, by decide +kernel⟩, .whole, true⟩], [], [], .outsidePublishedExtent, 1219⟩,
  ⟨true, .unresolvedExtent, [⟨⟨2012, 3, 14, by decide +kernel⟩, .whole, true⟩], [], [], .extentUnresolved, 8⟩
]
example : cases.all (Comparison.matchesEvidence ⟨2026, 12, 11, by decide +kernel⟩) = true ∧
    (cases.map (·.occurrences)).sum = 18956 := by decide +kernel
