import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"38", "No Detai…", true, []⟩,
  ⟨"39", "No Detai…", true, []⟩,
  ⟨"4", "Educatio…", true, ["- rev. 193…"]⟩,
  ⟨"40", "No Detai…", true, []⟩,
  ⟨"41", "Local", true, []⟩,
  ⟨"42", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"43", "Educatio…", true, ["- spent"]⟩,
  ⟨"44", "Local", true, []⟩,
  ⟨"45", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"46", "Parliame…", true, ["- rev. 192…"]⟩,
  ⟨"47", "Metallif…", true, ["- spent"]⟩,
  ⟨"48", "No Detai…", true, []⟩,
  ⟨"49", "Local", true, []⟩,
  ⟨"5", "Payments…", true, ["- rev. 194…"]⟩,
  ⟨"50", "Asylum B…", true, ["- rev. 194…"]⟩,
  ⟨"51", "No Detai…", true, []⟩,
  ⟨"52", "Irish La…", true, ["- spent"]⟩,
  ⟨"53", "Local", true, []⟩,
  ⟨"54", "Unemploy…", true, ["- expired"]⟩,
  ⟨"55", "Old Age …", true, ["- rev. 192…"]⟩,
  ⟨"56", "Justice …", true, ["- spent"]⟩,
  ⟨"57", "No Detai…", true, []⟩,
  ⟨"58", "Unemploy…", true, ["- spent"]⟩,
  ⟨"59", "Brush an…", true, ["- spent"]⟩,
  ⟨"6", "Local Go…", true, ["- rev. 193…"]⟩,
  ⟨"60", "Local Go…", true, ["- spent"]⟩,
  ⟨"61", "No Detai…", true, []⟩,
  ⟨"62", "Educatio…", true, ["- rev. 192…"]⟩,
  ⟨"63", "Parliame…", true, ["- rev. 192…"]⟩,
  ⟨"64", "No Detai…", true, []⟩,
  ⟨"65", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"66", "Heavy Mo…", true, ["- rev. 193…"]⟩,
  ⟨"67", "Live Sto…", true, ["- rev. 192…"]⟩,
  ⟨"68", "Technica…", true, ["- rev. 192…"]⟩,
  ⟨"69", "Under Sh…", true, ["- spent"]⟩,
  ⟨"7", "Local Go…", true, ["- spent"]⟩,
  ⟨"70", "Grant in…", true, ["- expired"]⟩,
  ⟨"71", "Educatio…", true, ["- spent"]⟩,
  ⟨"72", "No Detai…", true, []⟩,
  ⟨"73", "Local", true, []⟩,
  ⟨"74", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"75", "No Detai…", true, []⟩,
  ⟨"76", "Local Au…", true, ["- rev. 192…"]⟩,
  ⟨"77", "Marketin…", true, ["- rev. 192…"]⟩,
  ⟨"78", "Road Veh…", true, ["- spent"]⟩,
  ⟨"79", "Gas Mete…", true, ["- rev. 196…"]⟩,
  ⟨"8", "Cinemato…", true, ["- rev. 193…"]⟩,
  ⟨"80", "No Detai…", true, []⟩,
  ⟨"81", "Constabu…", true, ["- spent"]⟩,
  ⟨"82", "National…", true, ["- spent"]⟩,
  ⟨"83", "Electric…", true, ["- rev. 193…"]⟩,
  ⟨"84", "Industri…", false, []⟩,
  ⟨"85", "Road Veh…", true, ["- rev. 195…"]⟩,
  ⟨"86", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"87", "National…", true, ["- rev. 193…"]⟩,
  ⟨"88", "National…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["4", "42", "43", "45", "46", "47", "5", "50", "52", "54", "55", "56", "58", "59", "6", "60", "62", "63", "65", "66", "67", "68", "69", "7", "70", "71", "74", "76", "77", "78", "79", "8", "81", "82", "83", "84", "85", "86", "87", "88"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .expired, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent] := by decide +kernel
