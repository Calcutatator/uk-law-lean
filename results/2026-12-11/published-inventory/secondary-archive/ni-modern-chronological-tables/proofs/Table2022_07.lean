import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"86", "Social S…", false, []⟩,
  ⟨"87", "Occupati…", false, []⟩,
  ⟨"88", "Energy P…", false, []⟩,
  ⟨"89", "Licensin…", false, []⟩,
  ⟨"9", "Mines (A…", false, []⟩,
  ⟨"90", "Rate Rel…", false, []⟩,
  ⟨"91", "Energy P…", false, []⟩,
  ⟨"92", "Rate Rel…", false, []⟩,
  ⟨"93", "Private …", false, []⟩,
  ⟨"94", "Road Rac…", true, []⟩,
  ⟨"95", "Road Rac…", true, []⟩,
  ⟨"96", "Parking …", false, []⟩,
  ⟨"97", "Derrynas…", false, []⟩,
  ⟨"98", "Occupati…", false, []⟩,
  ⟨"99", "Registra…", false, []⟩
]
private def catalogueNumbers : List String := ["86", "87", "88", "89", "9", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
