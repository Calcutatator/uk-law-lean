import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"97", "Local", true, []⟩,
  ⟨"98", "Intoxica…", true, ["- expired"]⟩,
  ⟨"99", "Local", true, []⟩
]
private def catalogueNumbers : List String := ["98"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.expired] := by decide +kernel
