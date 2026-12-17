import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"76", "Friendly…", true, ["- rev. 198…"]⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Local", true, []⟩,
  ⟨"79", "Urban Cl…", false, []⟩,
  ⟨"8", "Angling …", true, ["- rev. 198…"]⟩,
  ⟨"80", "Firearms…", true, ["- rev. 198…"]⟩,
  ⟨"81", "Ulster S…", false, []⟩,
  ⟨"82", "Ulster S…", false, []⟩,
  ⟨"83", "Processi…", false, []⟩,
  ⟨"84", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"85", "Pollutio…", false, []⟩,
  ⟨"86", "Clean Ai…", false, []⟩,
  ⟨"87", "Prohibit…", true, ["- rev. 198…"]⟩,
  ⟨"88", "Local", true, []⟩,
  ⟨"89", "Dressmak…", true, ["- rev. 198…"]⟩,
  ⟨"9", "Ulster S…", false, []⟩,
  ⟨"90", "Dressmak…", false, ["- rev. 198…"]⟩,
  ⟨"91", "Forestry…", false, []⟩,
  ⟨"92", "Forestry…", false, []⟩,
  ⟨"93", "Agricult…", false, []⟩,
  ⟨"94", "Agricult…", false, []⟩,
  ⟨"95", "Clean Ai…", false, []⟩,
  ⟨"96", "Local Go…", false, ["- rev. wit…", "Reg. 13 …"]⟩,
  ⟨"97", "One-Way …", false, ["Sch. am.…"]⟩,
  ⟨"98", "Blackfac…", true, ["- spent"]⟩,
  ⟨"99", "Not prin…", true, []⟩
]
private def catalogueNumbers : List String := ["76", "79", "8", "80", "81", "82", "83", "84", "85", "86", "87", "89", "9", "90", "91", "92", "93", "94", "95", "96", "97", "98"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent] := by decide +kernel
