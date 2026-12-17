import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"96", "Ulster T…", true, ["- spent"]⟩,
  ⟨"97", "Summary …", true, ["- spent"]⟩,
  ⟨"98", "National…", true, ["- spent"]⟩,
  ⟨"99", "Intoxica…", true, ["- expired"]⟩
]
private def catalogueNumbers : List String := ["96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .spent, .spent, .expired] := by decide +kernel
