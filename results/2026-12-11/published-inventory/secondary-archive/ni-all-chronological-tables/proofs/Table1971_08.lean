import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"86", "Registra…", true, ["- rev. 199…"]⟩,
  ⟨"87", "Family I…", false, []⟩,
  ⟨"88", "Welfare …", true, ["- rev. 197…"]⟩,
  ⟨"89", "Local", true, []⟩,
  ⟨"9", "Registra…", false, []⟩,
  ⟨"90", "Housing …", false, []⟩,
  ⟨"91", "Local", true, []⟩,
  ⟨"92", "Local", true, []⟩,
  ⟨"93", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"94", "Superann…", false, []⟩,
  ⟨"95", "Local", true, []⟩,
  ⟨"96", "Marketin…", true, ["- rev. 197…"]⟩,
  ⟨"97", "Marketin…", false, []⟩,
  ⟨"98", "Marketin…", true, ["- rev. 197…"]⟩,
  ⟨"99", "Local", true, []⟩
]
private def catalogueNumbers : List String := ["86", "87", "88", "9", "90", "93", "94", "96", "97", "98"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
