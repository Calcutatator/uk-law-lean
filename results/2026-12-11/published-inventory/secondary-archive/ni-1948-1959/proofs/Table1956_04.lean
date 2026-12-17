import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"89", "Laundry …", true, ["- rev. 196…"]⟩,
  ⟨"9", "Training…", true, ["- rev. 199…"]⟩,
  ⟨"90", "Laundry …", true, ["- rev. 197…"]⟩,
  ⟨"91", "Local", true, []⟩,
  ⟨"92", "Local", true, []⟩,
  ⟨"93", "Milk and…", true, ["- rev. 196…"]⟩,
  ⟨"94", "Housing …", true, ["- rev. 197…"]⟩,
  ⟨"95", "Housing …", true, ["- rev. 197…"]⟩,
  ⟨"96", "The Trun…", true, ["- spent"]⟩,
  ⟨"97", "Local", true, []⟩,
  ⟨"98", "Aerated …", true, ["- rev. 195…"]⟩,
  ⟨"99", "Local Go…", false, ["Am.- 196…"]⟩
]
private def catalogueNumbers : List String := ["89", "9", "90", "93", "94", "95", "96", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
