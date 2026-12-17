import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"9", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"90", "Social S…", false, ["Am. - 19…", "Reg. 4 r…", "Reg. 6 r…"]⟩,
  ⟨"91", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"92", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"93", "Police C…", true, ["- rev. 198…"]⟩,
  ⟨"94", "Baking W…", true, ["- rev. 198…"]⟩,
  ⟨"95", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"96", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"97", "Hire-Pur…", true, ["- rev. 198…"]⟩,
  ⟨"98", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"99", "Control …", false, []⟩
]
private def catalogueNumbers : List String := ["9", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
