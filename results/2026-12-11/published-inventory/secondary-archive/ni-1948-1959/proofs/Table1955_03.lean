import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"51", "Voluntar…", true, ["- rev. 196…"]⟩,
  ⟨"52", "Milk and…", true, ["- rev. 197…"]⟩,
  ⟨"53", "Electora…", true, ["- rev. 196…"]⟩,
  ⟨"54", "Forestry…", false, []⟩,
  ⟨"55", "Local", true, []⟩,
  ⟨"56", "Water Su…", false, ["Am. - 19…", "Rule 6 r…", "Sch. am.…"]⟩,
  ⟨"57", "Aerated …", true, ["- rev. 195…"]⟩,
  ⟨"58", "Local", true, []⟩,
  ⟨"59", "Agricult…", true, ["- expired"]⟩,
  ⟨"6", "Bee Pest…", true, ["- rev. 195…"]⟩,
  ⟨"60", "Pig Indu…", true, ["- expired"]⟩,
  ⟨"61", "Ministri…", true, ["- spent"]⟩,
  ⟨"62", "Pigs Mar…", false, []⟩,
  ⟨"63", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"64", "Local", true, []⟩,
  ⟨"65", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"66", "Local", true, []⟩,
  ⟨"67", "Accredit…", true, ["- expired"]⟩,
  ⟨"68", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"69", "Coal Dis…", true, ["- expired"]⟩,
  ⟨"7", "National…", true, ["- spent"]⟩,
  ⟨"70", "Foyle Ar…", true, ["- rev. 196…"]⟩,
  ⟨"71", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"72", "National…", true, ["- rev. 196…"]⟩,
  ⟨"73", "Supreme …", true, ["- rev. 198…"]⟩,
  ⟨"74", "Technica…", true, ["- rev. 196…"]⟩,
  ⟨"75", "Poisons …", true, ["- rev. 195…"]⟩,
  ⟨"76", "Headage …", true, ["- expired"]⟩,
  ⟨"77", "National…", false, ["Appl. wi…", "Mod. - 2…"]⟩,
  ⟨"78", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"79", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"8", "National…", true, ["- spent"]⟩,
  ⟨"80", "Tubercul…", true, ["- rev. 195…"]⟩,
  ⟨"81", "Local", true, []⟩,
  ⟨"82", "Brush an…", true, ["- rev. 195…"]⟩,
  ⟨"83", "Importat…", true, ["- rev. 197…"]⟩,
  ⟨"84", "Foyle Ar…", true, ["- rev. 195…"]⟩,
  ⟨"85", "Local", true, []⟩,
  ⟨"86", "General …", true, ["- rev. 195…"]⟩,
  ⟨"87", "Road Veh…", true, ["- spent"]⟩,
  ⟨"88", "Paper Bo…", true, ["- rev. 196…"]⟩,
  ⟨"89", "Local", true, []⟩,
  ⟨"9", "Licence …", false, []⟩,
  ⟨"90", "Agricult…", true, ["- spent"]⟩,
  ⟨"91", "Civil De…", true, ["- spent"]⟩,
  ⟨"92", "Road Veh…", false, []⟩,
  ⟨"93", "Agricult…", true, ["- rev. 195…"]⟩,
  ⟨"94", "Headage …", true, ["- expired"]⟩,
  ⟨"95", "Ulster T…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["51", "52", "53", "54", "56", "59", "6", "60", "61", "62", "63", "65", "67", "68", "69", "7", "70", "71", "72", "73", "74", "75", "76", "77", "79", "8", "80", "82", "83", "84", "86", "87", "88", "9", "90", "91", "92", "93", "94", "95"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .expired, .revocationRecorded, .expired, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .expired, .spent] := by decide +kernel
