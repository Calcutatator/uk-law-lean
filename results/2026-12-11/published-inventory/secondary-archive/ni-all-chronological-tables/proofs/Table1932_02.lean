import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"89", "Intoxica…", true, ["- expired"]⟩,
  ⟨"9", "Local", true, []⟩,
  ⟨"90", "Contribu…", true, ["- spent"]⟩,
  ⟨"91", "Contribu…", true, ["- spent"]⟩,
  ⟨"92", "Superann…", true, ["- rev. 195…"]⟩,
  ⟨"93", "Malone T…", true, ["- supersed…"]⟩,
  ⟨"94", "Criminal…", true, ["- spent"]⟩,
  ⟨"95", "Local", true, []⟩,
  ⟨"96", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"97", "Fertilis…", true, ["- rev. 195…"]⟩,
  ⟨"98", "New Indu…", true, ["- spent"]⟩,
  ⟨"99", "Local", true, []⟩
]
private def catalogueNumbers : List String := ["89", "90", "91", "92", "93", "94", "96", "97", "98"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.expired, .spent, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .spent] := by decide +kernel
