import UKLaw.Interpretation.Continuity
open UKLaw.Interpretation.Continuity
private def cases : List (Evidence × Reading × Nat) := [
  (⟨false, false, .absent⟩, .displayNeedsReview, 16),
  (⟨false, true, .absent⟩, .changeNeedsReview, 6),
  (⟨true, false, .absent⟩, .passageNeedsReview, 888),
  (⟨true, false, .different⟩, .changedPassage, 1225),
  (⟨true, false, .matching⟩, .matchingPassages, 7056),
  (⟨true, true, .absent⟩, .changeNeedsReview, 37),
  (⟨true, true, .different⟩, .changeNeedsReview, 54),
  (⟨true, true, .matching⟩, .changeNeedsReview, 172)
]
example : cases.all (fun (e, r, _) =>
    compareEvidence .startedWithNoApplicableEndingLocated e == r) = true := by decide +kernel
example : (cases.map (·.2.2)).sum = 9454 := by decide +kernel
example : ((cases.filter (·.2.1 == .changeNeedsReview)).map (·.2.2)).sum = 269 := by decide +kernel
example : ((cases.filter (·.2.1 == .changedPassage)).map (·.2.2)).sum = 1225 := by decide +kernel
example : ((cases.filter (·.2.1 == .displayNeedsReview)).map (·.2.2)).sum = 16 := by decide +kernel
example : ((cases.filter (·.2.1 == .matchingPassages)).map (·.2.2)).sum = 7056 := by decide +kernel
example : ((cases.filter (·.2.1 == .passageNeedsReview)).map (·.2.2)).sum = 888 := by decide +kernel

/-- No second edition means no comparison, even if a historical start was established. -/
private def secondPass (e : Option Evidence) : Option Reading :=
  e.map (compareEvidence .startedWithNoApplicableEndingLocated)
example : secondPass none = none := rfl
example : secondPass none ≠ some .matchingPassages := by decide +kernel
example : cases.all (fun (e, r, _) => secondPass (some e) == some r) = true := by decide +kernel
private def noComparison : List (Nat × Nat) := [
  (13, 52),
  (74, 296),
  (74, 296),
  (27, 108),
  (60, 240)
]
example : noComparison.all (fun (a, n) => n == 4 * a) = true := by decide +kernel
example : (noComparison.map Prod.fst).sum = 248 := by decide +kernel
example : (noComparison.map Prod.snd).sum = 992 := by decide +kernel
example : (cases.map (·.2.2)).sum + 0 = 9454 := by decide +kernel
example : 212 + 982 + 12 + 19 = 1225 := by decide +kernel
