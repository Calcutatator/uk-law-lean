import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"42", "Local", true, []⟩,
  ⟨"43", "Local", true, []⟩,
  ⟨"44", "Local", true, []⟩,
  ⟨"45", "Welfare …", true, ["- rev. 196…"]⟩,
  ⟨"46", "Local", true, []⟩,
  ⟨"47", "Local", true, []⟩,
  ⟨"48", "Black Sc…", true, ["- rev. 195…"]⟩,
  ⟨"49", "Potatoes…", true, ["- rev. 196…"]⟩,
  ⟨"5", "Animals …", false, ["- rev. 199…"]⟩,
  ⟨"50", "Boot and…", true, ["- rev. 195…"]⟩,
  ⟨"51", "Local", true, []⟩,
  ⟨"52", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"53", "Local", true, []⟩,
  ⟨"54", "Accredit…", true, ["- rev. 196…"]⟩,
  ⟨"55", "Supreme …", true, ["- rev. 198…"]⟩,
  ⟨"56", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"57", "Silate P…", true, ["- expired"]⟩,
  ⟨"58", "Acreage …", true, ["- expired"]⟩,
  ⟨"59", "Family A…", true, ["- rev. 199…"]⟩,
  ⟨"6", "Land Reg…", false, ["- rev. wit…"]⟩,
  ⟨"60", "National…", true, ["- rev. 196…"]⟩,
  ⟨"61", "Ulster S…", true, []⟩,
  ⟨"62", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"63", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"64", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"65", "Mental H…", true, ["- spent"]⟩,
  ⟨"66", "Brush an…", true, ["- rev. 195…"]⟩,
  ⟨"67", "Readymad…", true, ["- rev. 196…"]⟩,
  ⟨"68", "Belfast …", true, ["- rev. 196…"]⟩,
  ⟨"69", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"7", "Motor Ve…", false, ["- rev. 196…"]⟩,
  ⟨"70", "Wholesal…", true, ["- rev. 195…"]⟩,
  ⟨"71", "Road Veh…", true, ["- rev. 196…"]⟩,
  ⟨"72", "Game Pre…", true, ["- expired"]⟩,
  ⟨"73", "County C…", true, ["- rev. 196…"]⟩,
  ⟨"74", "Housing …", true, ["- spent"]⟩,
  ⟨"75", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"76", "Rope, Tw…", true, ["- rev. 195…"]⟩,
  ⟨"77", "Road Tra…", true, ["- spent"]⟩,
  ⟨"78", "Intoxica…", true, ["- expired"]⟩,
  ⟨"79", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"8", "Motor Ve…", false, ["- rev. 198…"]⟩,
  ⟨"80", "Poultry …", true, ["- rev. 196…"]⟩,
  ⟨"81", "Royal Ul…", false, []⟩,
  ⟨"82", "Public R…", true, ["- rev. 197…"]⟩,
  ⟨"83", "Inland N…", true, ["- spent"]⟩,
  ⟨"84", "Housing …", true, ["- rev. 196…"]⟩,
  ⟨"85", "Housing …", true, ["- rev. 196…"]⟩,
  ⟨"86", "Health S…", true, ["- spent"]⟩,
  ⟨"87", "Shirtmak…", true, ["- rev. 195…"]⟩,
  ⟨"88", "Registra…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["45", "48", "49", "5", "50", "52", "54", "55", "56", "58", "59", "6", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "7", "70", "71", "73", "74", "75", "76", "77", "78", "79", "8", "80", "81", "82", "83", "86", "87", "88"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded] := by decide +kernel
