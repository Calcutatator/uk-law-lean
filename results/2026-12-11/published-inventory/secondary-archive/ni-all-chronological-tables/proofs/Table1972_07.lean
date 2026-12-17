import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"96", "Sea Fish…", true, ["- rev. 197…"]⟩,
  ⟨"97", "Fertilis…", false, []⟩,
  ⟨"98", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"99", "Industri…", false, []⟩
]
private def catalogueNumbers : List String := ["96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
