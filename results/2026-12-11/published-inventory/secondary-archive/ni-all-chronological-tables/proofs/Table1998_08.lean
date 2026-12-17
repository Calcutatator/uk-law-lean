import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"96", "Further …", true, ["- rev. 200…"]⟩,
  ⟨"97", "New Line…", false, []⟩,
  ⟨"98", "Road Rac…", true, []⟩,
  ⟨"99", "Road Rac…", true, []⟩
]
private def catalogueNumbers : List String := ["96"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded] := by decide +kernel
