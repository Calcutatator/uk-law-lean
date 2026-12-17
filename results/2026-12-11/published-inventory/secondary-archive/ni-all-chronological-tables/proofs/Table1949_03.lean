import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"29", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"3", "Industri…", false, ["Am.- 196…"]⟩,
  ⟨"30", "Boot and…", true, ["- rev. 195…"]⟩,
  ⟨"31", "Rope, Tw…", true, ["- rev. 195…"]⟩,
  ⟨"32", "Trunk Ro…", true, ["- expired"]⟩,
  ⟨"33", "Local Go…", true, ["- spent"]⟩,
  ⟨"34", "Control …", true, ["- spent"]⟩,
  ⟨"35", "Petroleu…", true, ["- rev. 197…"]⟩,
  ⟨"36", "Training…", true, ["- rev. 194…"]⟩,
  ⟨"37", "Retail B…", true, ["- rev. 198…"]⟩,
  ⟨"38", "General …", true, ["- rev. 194…"]⟩,
  ⟨"39", "Local Go…", true, ["- spent"]⟩,
  ⟨"4", "Local", true, []⟩,
  ⟨"40", "Health S…", true, ["- spent"]⟩,
  ⟨"41", "Local", true, []⟩,
  ⟨"42", "Local", true, []⟩,
  ⟨"43", "Local", true, []⟩,
  ⟨"44", "Laundry …", true, ["- rev. 195…"]⟩,
  ⟨"45", "Increase…", true, ["- rev. 195…"]⟩,
  ⟨"46", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"47", "Furnitur…", true, ["- rev. 195…"]⟩,
  ⟨"48", "National…", false, []⟩,
  ⟨"49", "Industri…", false, ["Am.- 196…"]⟩,
  ⟨"5", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"50", "National…", true, ["- rev. 196…"]⟩,
  ⟨"51", "Ministry…", true, ["- rev. 195…"]⟩,
  ⟨"52", "Primary …", true, ["- rev. 195…"]⟩,
  ⟨"53", "Fire Ser…", true, ["- rev. 195…"]⟩,
  ⟨"54", "Local", true, []⟩,
  ⟨"55", "Technica…", true, ["- rev. 196…"]⟩,
  ⟨"56", "Bee Pest…", true, ["- rev. 195…"]⟩,
  ⟨"57", "Local", true, []⟩,
  ⟨"58", "Agricult…", true, ["- rev. 196…"]⟩,
  ⟨"59", "State Ex…", true, ["- rev. 195…"]⟩,
  ⟨"6", "Rate of …", true, ["- expired"]⟩,
  ⟨"60", "Local", true, []⟩,
  ⟨"61", "Health S…", true, ["- spent"]⟩,
  ⟨"62", "Lurgan a…", true, ["- spent"]⟩,
  ⟨"63", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"64", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"65", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"66", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"67", "Gas Char…", true, ["- spent"]⟩,
  ⟨"68", "Industri…", false, []⟩,
  ⟨"69", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"7", "Factorie…", false, []⟩,
  ⟨"70", "Teachers…", true, ["- expired"]⟩,
  ⟨"71", "Road Aut…", true, ["- spent"]⟩,
  ⟨"72", "Health S…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["29", "3", "30", "31", "32", "33", "34", "35", "36", "37", "39", "40", "44", "45", "46", "47", "48", "49", "5", "50", "51", "52", "53", "55", "56", "58", "59", "61", "62", "63", "64", "65", "66", "67", "68", "69", "7", "70", "71", "72"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .expired, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .expired, .spent, .spent] := by decide +kernel
