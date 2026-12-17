import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"90", "Legal Ad…", true, ["- rev. 198…"]⟩,
  ⟨"91", "Environm…", false, ["- rev. wit…"]⟩,
  ⟨"92", "Road Rac…", true, []⟩,
  ⟨"93", "Road Rac…", true, []⟩,
  ⟨"94", "Road Rac…", true, []⟩,
  ⟨"95", "Statutor…", true, ["- rev. 199…"]⟩,
  ⟨"96", "Statutor…", true, ["- rev. 199…"]⟩,
  ⟨"97", "Mount Ve…", false, []⟩,
  ⟨"98", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"99", "Electric…", false, []⟩
]
private def catalogueNumbers : List String := ["90", "91", "95", "96", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
