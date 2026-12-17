import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"95", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"96", "Road Rac…", true, []⟩,
  ⟨"97", "Road Rac…", true, []⟩,
  ⟨"98", "Control …", false, ["- rev. wit…"]⟩,
  ⟨"99", "Asbestos…", false, ["- rev. wit…"]⟩
]
private def catalogueNumbers : List String := ["98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded] := by decide +kernel
