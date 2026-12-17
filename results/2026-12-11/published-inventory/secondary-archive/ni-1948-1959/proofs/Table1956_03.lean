import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"46", "Brush an…", true, ["- rev. 195…"]⟩,
  ⟨"47", "Road Hau…", true, ["- rev. 195…"]⟩,
  ⟨"48", "Lough Ne…", false, []⟩,
  ⟨"49", "Royal Ul…", false, []⟩,
  ⟨"5", "Training…", true, ["- rev. 195…"]⟩,
  ⟨"50", "Foyle Ar…", true, ["- rev. 196…"]⟩,
  ⟨"51", "Foyle Ar…", true, ["- rev. 196…"]⟩,
  ⟨"52", "Supreme …", true, ["- rev. 198…"]⟩,
  ⟨"53", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"54", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"55", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"56", "Registra…", true, ["- rev. 196…"]⟩,
  ⟨"57", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"58", "Local", true, []⟩,
  ⟨"59", "Blackfac…", true, ["- rev. 195…"]⟩,
  ⟨"6", "Road Tra…", true, ["- spent"]⟩,
  ⟨"60", "Local", true, []⟩,
  ⟨"61", "Births (…", true, ["- rev. 196…"]⟩,
  ⟨"62", "General …", true, ["- rev. 195…"]⟩,
  ⟨"63", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"64", "Coal Dis…", true, ["- expired"]⟩,
  ⟨"65", "Meat Exa…", true, ["- rev. 195…"]⟩,
  ⟨"66", "Training…", true, ["- expired"]⟩,
  ⟨"67", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"68", "The Milk…", false, []⟩,
  ⟨"69", "Nursery …", true, ["- rev. 197…"]⟩,
  ⟨"7", "Agricult…", true, ["- spent"]⟩,
  ⟨"70", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"71", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"72", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"73", "Game Pre…", true, ["- expired"]⟩,
  ⟨"74", "Game Pre…", true, ["- expired"]⟩,
  ⟨"75", "Ulster S…", false, []⟩,
  ⟨"76", "Motor Ca…", true, ["- rev. 195…"]⟩,
  ⟨"77", "Land Reg…", false, ["- rev. wit…"]⟩,
  ⟨"78", "Acreage …", true, ["- expired"]⟩,
  ⟨"79", "Acreage …", true, ["- expired"]⟩,
  ⟨"8", "National…", true, ["- rev. 196…"]⟩,
  ⟨"80", "Resident…", true, ["- rev. 195…"]⟩,
  ⟨"81", "Sheep Di…", true, ["- rev. 197…"]⟩,
  ⟨"82", "Retail B…", true, ["- rev. 196…"]⟩,
  ⟨"83", "Road Tra…", true, ["- spent"]⟩,
  ⟨"84", "Local", true, []⟩,
  ⟨"85", "Local", true, []⟩,
  ⟨"86", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"87", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"88", "Erne Dra…", false, []⟩
]
private def catalogueNumbers : List String := ["46", "48", "49", "5", "50", "51", "52", "53", "54", "55", "56", "57", "59", "6", "61", "62", "63", "64", "65", "66", "67", "68", "69", "7", "70", "71", "72", "75", "76", "77", "78", "79", "8", "80", "81", "82", "83", "86", "87", "88"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .expired, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .expired, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
