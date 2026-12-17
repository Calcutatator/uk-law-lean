import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"81", "Motor Ve…", true, ["- expired"]⟩,
  ⟨"82", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"83", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"84", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"85", "Dangerou…", true, ["- spent"]⟩,
  ⟨"86", "National…", true, ["- spent"]⟩,
  ⟨"87", "Fire Ser…", true, ["- rev. 194…"]⟩,
  ⟨"88", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"89", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"9", "Kiers Sp…", false, ["Am. - 19…", "Regs. 17…"]⟩,
  ⟨"90", "Fire Ser…", true, ["- rev. 194…"]⟩,
  ⟨"91", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"92", "Emergenc…", true, ["- spent"]⟩,
  ⟨"93", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"94", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"95", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"96", "Control …", true, ["- rev. 194…"]⟩,
  ⟨"97", "Order ce…", true, ["- spent"]⟩,
  ⟨"98", "Armagh a…", true, ["- spent"]⟩,
  ⟨"99", "Local", true, []⟩
]
private def catalogueNumbers : List String := ["81", "82", "83", "84", "85", "86", "87", "88", "89", "9", "90", "91", "92", "93", "94", "95", "97", "98"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.expired, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent] := by decide +kernel
