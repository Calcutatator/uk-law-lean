import UKLaw.Interpretation.Continuity
open UKLaw.Interpretation.Continuity

-- Aggregate arithmetic on Python's classifications. No XML is processed in Lean.
private def cases : List (Reading × String × Nat × Nat) := [
  (.changedPassage, "apostrophes", 194, 225),
  (.changedPassage, "appendedText", 1, 4),
  (.changedPassage, "blockToInline", 12, 21),
  (.changedPassage, "boundaries", 4, 4),
  (.changedPassage, "dots", 2, 8),
  (.changedPassage, "enSpace", 1, 4),
  (.changedPassage, "quotation", 1, 4),
  (.changedPassage, "spacing", 296, 449),
  (.matchingPassages, "listNumbers", 21, 27),
  (.matchingPassages, "sameSequence", 3166, 4165),
  (.matchingPassages, "tableHeading", 1, 1)
]
private def changed := cases.filter (·.1 == .changedPassage)
private def matching := cases.filter (·.1 == .matchingPassages)
private def controls := matching.filter (·.2.1 != "sameSequence")

example : cases.all (fun r => 0 < r.2.2.1 && r.2.2.1 ≤ r.2.2.2 && r.2.2.2 ≤ 4 * r.2.2.1) = true := by decide +kernel
example : (cases.map (·.2.2.1)).sum = 3699 := by decide +kernel
example : (cases.map (·.2.2.2)).sum = 4912 := by decide +kernel
example : (changed.map (·.2.2.1)).sum = 511 := by decide +kernel
example : (changed.map (·.2.2.2)).sum = 719 := by decide +kernel
example : (matching.map (·.2.2.1)).sum = 3188 := by decide +kernel
example : (matching.map (·.2.2.2)).sum = 4193 := by decide +kernel
example : (controls.map (·.2.2.1)).sum = 22 := by decide +kernel
example : (controls.map (·.2.2.2)).sum = 28 := by decide +kernel
example : 5677 - (cases.map (·.2.2.2)).sum = 765 := by decide +kernel
example : (changed.map (·.2.2.2)).sum + (matching.map (·.2.2.2)).sum = (cases.map (·.2.2.2)).sum := by decide +kernel
