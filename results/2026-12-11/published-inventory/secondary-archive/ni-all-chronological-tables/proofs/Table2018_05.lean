import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"9", "Educatio…", false, []⟩,
  ⟨"90", "Taxi Lic…", false, []⟩,
  ⟨"91", "Waste (F…", false, []⟩,
  ⟨"92", "Universa…", false, []⟩,
  ⟨"93", "Road Rac…", true, []⟩,
  ⟨"94", "Whole of…", false, []⟩,
  ⟨"95", "Road Rac…", true, []⟩,
  ⟨"96", "Road Rac…", true, []⟩,
  ⟨"97", "Welfare …", false, []⟩,
  ⟨"98", "Social S…", false, []⟩,
  ⟨"99", "Justice …", false, []⟩
]
private def catalogueNumbers : List String := ["9", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
