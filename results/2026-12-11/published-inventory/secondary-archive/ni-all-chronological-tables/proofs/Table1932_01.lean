import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"36", "Unemploy…", true, ["- spent"]⟩,
  ⟨"37", "Unemploy…", true, ["- spent"]⟩,
  ⟨"38", "Local", true, []⟩,
  ⟨"39", "Public H…", true, ["- spent"]⟩,
  ⟨"4", "Black Sc…", true, ["- rev. 193…"]⟩,
  ⟨"40", "Unemploy…", true, ["- spent"]⟩,
  ⟨"41", "National…", true, ["- rev. 193…"]⟩,
  ⟨"42", "Technica…", true, ["- rev. 193…"]⟩,
  ⟨"43", "National…", true, ["- rev. 193…"]⟩,
  ⟨"44", "King's S…", true, ["- expired"]⟩,
  ⟨"45", "Local", true, []⟩,
  ⟨"46", "Drainage…", true, ["- rev. 193…"]⟩,
  ⟨"47", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"48", "Foreign …", true, ["- rev. 193…"]⟩,
  ⟨"49", "Electric…", true, ["- spent"]⟩,
  ⟨"5", "King's S…", true, ["- expired"]⟩,
  ⟨"50", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"51", "Public S…", true, ["- rev. 195…"]⟩,
  ⟨"52", "Local", true, []⟩,
  ⟨"53", "Local", true, []⟩,
  ⟨"54", "Agricult…", true, ["- spent"]⟩,
  ⟨"55", "Marketin…", true, ["- spent"]⟩,
  ⟨"56", "Public H…", true, ["- spent"]⟩,
  ⟨"57", "Public H…", true, ["- spent"]⟩,
  ⟨"58", "Public H…", true, ["- spent"]⟩,
  ⟨"59", "Local", true, []⟩,
  ⟨"6", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"60", "Foreign …", true, ["- rev. 193…"]⟩,
  ⟨"61", "Sheep Di…", true, ["- spent"]⟩,
  ⟨"62", "Parasiti…", true, ["- rev. 198…"]⟩,
  ⟨"63", "Housing …", true, ["- rev. 193…"]⟩,
  ⟨"64", "Anthrax …", true, ["- rev. 196…"]⟩,
  ⟨"65", "Contribu…", true, ["- spent"]⟩,
  ⟨"66", "National…", true, ["- rev. 193…"]⟩,
  ⟨"67", "Local", true, []⟩,
  ⟨"68", "Public S…", true, ["- rev. 196…"]⟩,
  ⟨"69", "Local", true, []⟩,
  ⟨"7", "Electric…", true, ["- spent"]⟩,
  ⟨"70", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"71", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"72", "National…", true, ["- rev. 193…"]⟩,
  ⟨"73", "Internat…", true, ["- expired"]⟩,
  ⟨"74", "Importat…", true, ["- rev. 197…"]⟩,
  ⟨"75", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"76", "Rates of…", true, ["- rev. 193…"]⟩,
  ⟨"77", "Workmen'…", true, ["- spent"]⟩,
  ⟨"78", "Local", true, []⟩,
  ⟨"79", "Poor Law…", true, ["- spent"]⟩,
  ⟨"8", "Preventi…", false, []⟩,
  ⟨"80", "Local", true, []⟩,
  ⟨"81", "Local", true, []⟩,
  ⟨"82", "Local", true, []⟩,
  ⟨"83", "Land Law…", true, ["- rev. 195…"]⟩,
  ⟨"84", "Local Go…", true, ["- spent"]⟩,
  ⟨"85", "Local", true, []⟩,
  ⟨"86", "Local", true, []⟩,
  ⟨"87", "Weights …", true, ["- rev. 196…"]⟩,
  ⟨"88", "National…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["36", "37", "39", "4", "40", "41", "42", "43", "46", "47", "49", "50", "51", "54", "55", "56", "57", "58", "6", "61", "63", "64", "65", "66", "68", "7", "70", "71", "72", "73", "74", "75", "76", "77", "79", "8", "83", "84", "87", "88"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent] := by decide +kernel
