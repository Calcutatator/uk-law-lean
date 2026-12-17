import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"89", "Shipbuil…", true, ["- spent"]⟩,
  ⟨"9", "Local", true, []⟩,
  ⟨"90", "Forestry…", false, []⟩,
  ⟨"91", "Factorie…", false, ["- rev. wit…"]⟩,
  ⟨"92", "Agricult…", false, ["Am. - 19…"]⟩,
  ⟨"93", "Local", true, []⟩,
  ⟨"94", "Anthrax …", true, ["- rev. 197…"]⟩,
  ⟨"95", "Importat…", true, ["- rev. 197…"]⟩,
  ⟨"96", "Silage P…", true, ["- expired"]⟩,
  ⟨"97", "Roads (S…", false, ["Art. 2 r…"]⟩,
  ⟨"98", "Local", true, []⟩,
  ⟨"99", "Local", true, []⟩
]
private def catalogueNumbers : List String := ["89", "90", "91", "92", "94", "95", "97"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
