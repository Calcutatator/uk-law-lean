import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"91", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"92", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"93", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"94", "Local", true, []⟩,
  ⟨"95", "Contribu…", true, ["- spent"]⟩,
  ⟨"96", "Gas (Spe…", true, ["- rev. 197…"]⟩,
  ⟨"97", "Local Go…", true, ["- spent"]⟩,
  ⟨"98", "Egg Mark…", true, ["- rev. 195…"]⟩,
  ⟨"99", "Egg Mark…", true, ["- rev 1958…"]⟩
]
private def catalogueNumbers : List String := ["91", "92", "93", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .spent, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .italicWithoutClassifiedEnding] := by decide +kernel
