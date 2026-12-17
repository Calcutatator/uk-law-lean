import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"89", "Pigs Mar…", false, []⟩,
  ⟨"9", "Local", false, []⟩,
  ⟨"90", "Educatio…", true, ["- spent"]⟩,
  ⟨"91", "Sale of …", true, ["- rev. 191…"]⟩,
  ⟨"92", "Paper Bo…", true, ["- rev. 196…"]⟩,
  ⟨"93", "Family A…", false, ["Appl. wi…", "Mod. - 1…"]⟩,
  ⟨"94", "Local", true, []⟩,
  ⟨"95", "Local", true, []⟩,
  ⟨"96", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"97", "Teachers…", false, []⟩,
  ⟨"98", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"99", "Independ…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["89", "90", "91", "92", "93", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
