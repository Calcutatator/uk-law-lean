import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"96", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"97", "Local", true, []⟩,
  ⟨"98", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"99", "Bacon Ma…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["96", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .spent] := by decide +kernel
