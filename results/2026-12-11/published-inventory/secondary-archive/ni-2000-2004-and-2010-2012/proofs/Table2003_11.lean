import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"85", "Social S…", false, []⟩,
  ⟨"86", "Teachers…", false, []⟩,
  ⟨"87", "Infected…", true, ["- rev. 200…"]⟩,
  ⟨"88", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"89", "Legal Ad…", true, ["- rev. 200…"]⟩,
  ⟨"9", "Animal B…", false, []⟩,
  ⟨"90", "Legal Ad…", true, ["- rev. 200…"]⟩,
  ⟨"91", "Child Su…", false, ["Reg. 2 r…"]⟩,
  ⟨"92", "Child Su…", false, []⟩,
  ⟨"93", "Valuatio…", true, ["- rev. 201…"]⟩,
  ⟨"94", "Legal Ad…", false, []⟩,
  ⟨"95", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"96", "Industri…", false, []⟩,
  ⟨"97", "Environm…", true, ["- rev. 201…"]⟩,
  ⟨"98", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"99", "Public S…", true, ["- rev. 200…"]⟩
]
private def catalogueNumbers : List String := ["85", "86", "87", "88", "89", "9", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
