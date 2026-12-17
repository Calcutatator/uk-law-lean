import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"94", "Bacon In…", true, ["- expired"]⟩,
  ⟨"95", "Furnitur…", true, ["- rev. 194…"]⟩,
  ⟨"96", "Utility …", true, ["- rev. 194…"]⟩,
  ⟨"97", "Domestic…", true, ["- rev. 194…"]⟩,
  ⟨"98", "National…", true, ["- spent"]⟩,
  ⟨"99", "Unemploy…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent] := by decide +kernel
