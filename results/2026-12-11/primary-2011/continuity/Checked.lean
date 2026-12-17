import UKLaw.Interpretation.Continuity
open UKLaw.Interpretation.Continuity
private def cases : List (Evidence × Reading × Nat) := [
  (⟨false, false, .absent⟩, .displayNeedsReview, 8),
  (⟨false, false, .different⟩, .displayNeedsReview, 6),
  (⟨false, false, .matching⟩, .displayNeedsReview, 50),
  (⟨false, true, .absent⟩, .changeNeedsReview, 38),
  (⟨true, false, .absent⟩, .passageNeedsReview, 581),
  (⟨true, false, .different⟩, .changedPassage, 719),
  (⟨true, false, .matching⟩, .matchingPassages, 4193),
  (⟨true, true, .absent⟩, .changeNeedsReview, 8),
  (⟨true, true, .matching⟩, .changeNeedsReview, 74)
]
example : cases.all (fun (e, r, _) =>
    compareEvidence .startedWithNoApplicableEndingLocated e == r) = true := by decide +kernel
example : (cases.map (·.2.2)).sum = 5677 := by decide +kernel
example : ((cases.filter (·.2.1 == .changeNeedsReview)).map (·.2.2)).sum = 120 := by decide +kernel
example : ((cases.filter (·.2.1 == .changedPassage)).map (·.2.2)).sum = 719 := by decide +kernel
example : ((cases.filter (·.2.1 == .displayNeedsReview)).map (·.2.2)).sum = 64 := by decide +kernel
example : ((cases.filter (·.2.1 == .matchingPassages)).map (·.2.2)).sum = 4193 := by decide +kernel
example : ((cases.filter (·.2.1 == .passageNeedsReview)).map (·.2.2)).sum = 581 := by decide +kernel
