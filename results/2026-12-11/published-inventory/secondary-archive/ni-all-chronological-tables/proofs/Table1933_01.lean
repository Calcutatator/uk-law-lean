import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"4", "Company:…", true, ["- rev. 197…"]⟩,
  ⟨"40", "Local", true, []⟩,
  ⟨"41", "Local", true, []⟩,
  ⟨"42", "Road Veh…", false, ["Am. - 19…"]⟩,
  ⟨"43", "Local", true, []⟩,
  ⟨"44", "Secondar…", true, ["- rev. 193…"]⟩,
  ⟨"45", "Portal I…", true, ["- spent"]⟩,
  ⟨"46", "Musk Rat…", false, []⟩,
  ⟨"47", "Local", true, []⟩,
  ⟨"48", "Unemploy…", true, ["- expired"]⟩,
  ⟨"49", "Unemploy…", true, ["- spent"]⟩,
  ⟨"5", "Local", true, []⟩,
  ⟨"50", "Tubercul…", true, ["- rev. 194…"]⟩,
  ⟨"51", "Local", true, []⟩,
  ⟨"52", "Motor Ca…", true, ["- rev. 193…"]⟩,
  ⟨"53", "Portal I…", true, ["- rev. 197…"]⟩,
  ⟨"54", "Local", true, []⟩,
  ⟨"55", "Local", true, []⟩,
  ⟨"56", "Sanitary…", true, ["- rev. 193…"]⟩,
  ⟨"57", "Local", true, []⟩,
  ⟨"58", "Ulster S…", true, ["- rev. 193…"]⟩,
  ⟨"59", "Clay Wor…", true, ["- rev. 199…"]⟩,
  ⟨"6", "Gas: Rat…", true, ["- expired"]⟩,
  ⟨"60", "Local", true, []⟩,
  ⟨"61", "Public H…", true, ["- rev. 194…"]⟩,
  ⟨"62", "King's S…", true, ["- expired"]⟩,
  ⟨"63", "Local", true, []⟩,
  ⟨"64", "Pensions…", false, ["Am. - 19…"]⟩,
  ⟨"65", "Instruct…", true, ["- rev. 193…"]⟩,
  ⟨"66", "National…", true, ["- spent"]⟩,
  ⟨"67", "Royal Ul…", true, ["- rev. 193…"]⟩,
  ⟨"68", "National…", true, ["- spent"]⟩,
  ⟨"69", "Road Veh…", true, ["- rev. 196…"]⟩,
  ⟨"7", "Local", true, []⟩,
  ⟨"70", "Live Sto…", true, ["- rev. 197…"]⟩,
  ⟨"71", "Live Sto…", true, ["- rev. 193…"]⟩,
  ⟨"72", "Local", true, []⟩,
  ⟨"73", "Local", true, []⟩,
  ⟨"74", "Public H…", true, ["- rev. 193…"]⟩,
  ⟨"75", "Black Sc…", true, ["- rev. 195…"]⟩,
  ⟨"76", "Petroleu…", true, ["- rev. 193…"]⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Electric…", true, ["- spent"]⟩,
  ⟨"79", "Unemploy…", true, ["- expired"]⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Civil Au…", true, ["- rev. 195…"]⟩,
  ⟨"81", "Destruct…", true, ["- rev. 196…"]⟩,
  ⟨"82", "Importat…", true, ["- rev. 193…"]⟩,
  ⟨"83", "Public S…", true, ["- supersed…"]⟩,
  ⟨"84", "Probate:…", true, ["- rev. 196…"]⟩,
  ⟨"85", "Educatio…", true, ["- spent"]⟩,
  ⟨"86", "Agricult…", false, []⟩,
  ⟨"87", "National…", true, ["- rev. 193…"]⟩,
  ⟨"88", "Civil Au…", true, ["- spent"]⟩,
  ⟨"89", "Intoxica…", true, ["- expired"]⟩,
  ⟨"9", "Local", true, []⟩,
  ⟨"90", "Local", true, []⟩,
  ⟨"91", "Petty Se…", false, []⟩,
  ⟨"92", "Local", true, []⟩,
  ⟨"93", "Pigs Mar…", false, ["Am. - 19…"]⟩,
  ⟨"94", "Local", true, []⟩,
  ⟨"95", "Sheep Di…", true, ["- expired"]⟩
]
private def catalogueNumbers : List String := ["4", "42", "44", "46", "48", "49", "50", "52", "53", "56", "58", "59", "6", "61", "64", "65", "66", "67", "68", "69", "70", "71", "74", "75", "76", "78", "79", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "91", "93", "95"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .expired, .noClassifiedEnding, .noClassifiedEnding, .expired] := by decide +kernel
