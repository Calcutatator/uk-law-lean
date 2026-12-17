import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"27", "Agricult…", false, []⟩,
  ⟨"28", "Local", true, []⟩,
  ⟨"29", "Local", true, []⟩,
  ⟨"3", "Gas: Rat…", true, ["- expired"]⟩,
  ⟨"30", "Secondar…", true, ["- rev. 193…"]⟩,
  ⟨"31", "King's S…", true, ["- expired"]⟩,
  ⟨"32", "Local", true, []⟩,
  ⟨"33", "Local", true, []⟩,
  ⟨"34", "Road Veh…", false, []⟩,
  ⟨"35", "County C…", true, ["- spent"]⟩,
  ⟨"36", "Teachers…", true, ["- rev. 194…"]⟩,
  ⟨"37", "Docks Re…", true, ["- rev. 198…"]⟩,
  ⟨"38", "Local", true, []⟩,
  ⟨"39", "Sea-Fish…", true, ["- rev. 193…"]⟩,
  ⟨"4", "Mental T…", true, ["- rev. 194…"]⟩,
  ⟨"40", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"41", "Fisherie…", true, ["- rev. 197…"]⟩,
  ⟨"42", "Public B…", true, ["- spent"]⟩,
  ⟨"43", "Local", true, []⟩,
  ⟨"44", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"45", "Local", true, []⟩,
  ⟨"46", "Meeting …", true, ["- rev. 194…"]⟩,
  ⟨"47", "Technica…", true, ["- rev. 193…"]⟩,
  ⟨"48", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"49", "Agricult…", true, ["- rev. 193…"]⟩,
  ⟨"5", "Civil Au…", true, ["- spent"]⟩,
  ⟨"50", "Sheep Di…", true, ["- spent"]⟩,
  ⟨"51", "Unemploy…", true, ["- spent"]⟩,
  ⟨"52", "Local", true, []⟩,
  ⟨"53", "Mines (W…", true, ["- spent"]⟩,
  ⟨"54", "Local Go…", true, ["- spent"]⟩,
  ⟨"55", "Petroleu…", true, ["- rev. 194…"]⟩,
  ⟨"56", "National…", true, ["- rev. 193…"]⟩,
  ⟨"57", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"58", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"59", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"6", "Local", true, []⟩,
  ⟨"60", "Public B…", true, ["- spent"]⟩,
  ⟨"61", "Electric…", true, ["- spent"]⟩,
  ⟨"62", "Milk (Eq…", true, ["- spent"]⟩,
  ⟨"63", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"64", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"65", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"66", "Intoxica…", true, ["- expired"]⟩,
  ⟨"67", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"68", "Road Veh…", true, ["- rev. 195…"]⟩,
  ⟨"69", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"7", "Local", true, []⟩,
  ⟨"70", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"71", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"72", "Unemploy…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["27", "30", "31", "34", "35", "36", "37", "39", "4", "40", "41", "42", "44", "46", "47", "48", "49", "5", "50", "51", "53", "54", "55", "56", "57", "58", "59", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "70", "71", "72"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .expired, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent] := by decide +kernel
