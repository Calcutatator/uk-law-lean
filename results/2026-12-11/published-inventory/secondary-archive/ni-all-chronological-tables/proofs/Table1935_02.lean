import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"54", "Local", true, []⟩,
  ⟨"55", "Poisons …", true, ["- spent"]⟩,
  ⟨"56", "General …", true, ["- spent"]⟩,
  ⟨"57", "Unemploy…", true, ["- spent"]⟩,
  ⟨"58", "Electric…", true, ["- spent"]⟩,
  ⟨"59", "Local", true, []⟩,
  ⟨"6", "Local", true, []⟩,
  ⟨"60", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"61", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"62", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"63", "Pig Mark…", true, ["- spent"]⟩,
  ⟨"64", "King's S…", true, ["- expired"]⟩,
  ⟨"65", "Dangerou…", true, ["- spent"]⟩,
  ⟨"66", "Dairies,…", true, ["- spent"]⟩,
  ⟨"67", "Workmen'…", false, ["Am. - 19…"]⟩,
  ⟨"68", "National…", true, ["- rev. 193…"]⟩,
  ⟨"69", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"7", "Local", true, []⟩,
  ⟨"70", "Technica…", true, ["- rev. 193…"]⟩,
  ⟨"71", "Urban Di…", true, ["- rev. 194…"]⟩,
  ⟨"72", "Unions a…", true, ["- rev. 194…"]⟩,
  ⟨"73", "Local", true, []⟩,
  ⟨"74", "Pigs Mar…", false, ["Am. - 19…"]⟩,
  ⟨"75", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"76", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"77", "Workmen'…", true, ["- spent"]⟩,
  ⟨"78", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"79", "Local", true, []⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Unemploy…", true, ["- spent"]⟩,
  ⟨"81", "Workmen'…", true, ["- spent"]⟩,
  ⟨"82", "Local", true, []⟩,
  ⟨"83", "Unemploy…", true, ["- spent"]⟩,
  ⟨"84", "Local", true, []⟩,
  ⟨"85", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"86", "Black Sc…", true, ["- rev. 195…"]⟩,
  ⟨"87", "Importat…", true, ["- rev. 194…"]⟩,
  ⟨"88", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"89", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"9", "Unemploy…", true, ["- spent"]⟩,
  ⟨"90", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"91", "Local Ca…", true, ["- spent"]⟩,
  ⟨"92", "Road Veh…", true, ["- rev. 193…"]⟩,
  ⟨"93", "Pigs Mar…", true, ["- spent"]⟩,
  ⟨"94", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"95", "Local", true, []⟩,
  ⟨"96", "Land Pur…", true, ["- rev. 195…"]⟩,
  ⟨"97", "Local Go…", true, ["- spent"]⟩,
  ⟨"98", "Intoxica…", true, ["- expired"]⟩,
  ⟨"99", "Local", true, []⟩
]
private def catalogueNumbers : List String := ["55", "56", "57", "58", "60", "61", "62", "63", "65", "66", "67", "68", "69", "70", "71", "72", "74", "75", "76", "77", "78", "80", "81", "83", "85", "86", "87", "88", "89", "9", "90", "91", "92", "93", "94", "96", "97", "98"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .spent, .spent, .spent, .expired, .spent, .spent, .spent, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .expired, .revocationRecorded, .spent, .expired] := by decide +kernel
