import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"61", "Increase…", true, ["- spent"]⟩,
  ⟨"62", "Births, …", true, ["- rev. 197…"]⟩,
  ⟨"63", "Local", true, []⟩,
  ⟨"64", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"65", "Goods Ve…", true, ["- rev. 198…"]⟩,
  ⟨"66", "Cattle H…", true, ["- expired"]⟩,
  ⟨"67", "Transpor…", true, ["- spent"]⟩,
  ⟨"68", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"69", "Ulster S…", false, []⟩,
  ⟨"7", "Contract…", true, ["- rev. 198…"]⟩,
  ⟨"70", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"71", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"72", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"73", "Local", true, []⟩,
  ⟨"74", "Local", true, []⟩,
  ⟨"75", "Local", true, []⟩,
  ⟨"76", "Local", true, []⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Local", true, []⟩,
  ⟨"79", "Local", true, []⟩,
  ⟨"8", "Legal Ai…", false, []⟩,
  ⟨"80", "National…", true, ["- spent"]⟩,
  ⟨"81", "Poisons …", true, ["- rev. 196…"]⟩,
  ⟨"82", "Civil Au…", true, ["- spent"]⟩,
  ⟨"83", "New Town…", false, []⟩,
  ⟨"84", "Smoke Co…", true, ["- rev. 197…"]⟩,
  ⟨"85", "Fire Ser…", true, ["- rev. 197…"]⟩,
  ⟨"86", "Local", true, []⟩,
  ⟨"87", "Local", true, []⟩,
  ⟨"88", "Local", true, []⟩,
  ⟨"89", "Local", true, []⟩,
  ⟨"9", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"90", "National…", true, ["- spent"]⟩,
  ⟨"91", "Sheep He…", true, ["- rev. 196…"]⟩,
  ⟨"92", "National…", true, ["- rev. 197…"]⟩,
  ⟨"93", "Silage P…", true, ["- expired"]⟩,
  ⟨"94", "Brucello…", true, ["- rev. 196…"]⟩,
  ⟨"95", "Brucello…", true, ["- rev. 196…"]⟩,
  ⟨"96", "Seed Pot…", true, ["- rev. 197…"]⟩,
  ⟨"97", "Ulster F…", false, []⟩,
  ⟨"98", "Rope, Tw…", true, ["- rev. 196…"]⟩,
  ⟨"99", "Local", true, []⟩
]
private def catalogueNumbers : List String := ["61", "62", "64", "65", "66", "67", "68", "69", "7", "70", "71", "72", "8", "80", "81", "82", "83", "84", "85", "9", "90", "91", "92", "94", "95", "96", "97", "98"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
