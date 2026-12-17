import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"8", "Electora…", true, ["- spent"]⟩,
  ⟨"80", "Labellin…", true, ["- rev. 198…"]⟩,
  ⟨"81", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"82", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"83", "\"Pelican…", true, ["- rev. 198…"]⟩,
  ⟨"84", "Road Tra…", true, ["- rev. 197…"]⟩,
  ⟨"85", "Egg Pack…", true, ["- rev. 197…"]⟩,
  ⟨"86", "Teachers…", true, ["- spent"]⟩,
  ⟨"87", "Training…", true, ["- spent"]⟩,
  ⟨"88", "Local", true, []⟩,
  ⟨"89", "Census o…", false, []⟩,
  ⟨"9", "College …", true, ["- rev. 197…"]⟩,
  ⟨"90", "Local", true, []⟩,
  ⟨"91", "Miners (…", true, ["- rev. 198…"]⟩,
  ⟨"92", "Baking W…", true, ["- rev. 197…"]⟩,
  ⟨"93", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"94", "Industri…", false, []⟩,
  ⟨"95", "Institut…", true, ["- rev. 197…"]⟩,
  ⟨"96", "Attendan…", false, ["Rules 3,…"]⟩,
  ⟨"97", "Harbour …", false, []⟩,
  ⟨"98", "Royal Ul…", false, []⟩,
  ⟨"99", "Ulster S…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["8", "80", "81", "82", "83", "84", "85", "86", "87", "89", "9", "91", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent] := by decide +kernel
