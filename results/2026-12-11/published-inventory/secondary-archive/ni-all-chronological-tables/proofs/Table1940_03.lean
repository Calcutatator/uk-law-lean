import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"97", "Min. of …", true, ["- spent"]⟩,
  ⟨"98", "Min. of …", true, ["- spent"]⟩,
  ⟨"99", "National…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .spent, .spent] := by decide +kernel
