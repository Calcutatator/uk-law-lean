import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"100-155", "Local", true, []⟩,
  ⟨"11", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"12", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"13", "Trade Bo…", true, []⟩,
  ⟨"14", "Examinat…", true, ["- spent"]⟩,
  ⟨"15", "Road Veh…", true, ["- spent"]⟩,
  ⟨"16", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"17", "National…", true, ["- rev. 192…"]⟩,
  ⟨"18", "National…", true, ["- rev. 192…"]⟩,
  ⟨"19", "Gas (Car…", true, ["- spent"]⟩,
  ⟨"2", "Local", true, []⟩,
  ⟨"20", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"21", "Nurses' …", true, ["- spent"]⟩,
  ⟨"22", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"23", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"24", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"25", "Local", true, ["- spent"]⟩,
  ⟨"26", "Live Sto…", true, ["- rev. 192…"]⟩,
  ⟨"27", "National…", true, ["- rev. SI …"]⟩,
  ⟨"28", "Local", true, []⟩,
  ⟨"29", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"3", "Gas Fund…", true, ["- expired"]⟩,
  ⟨"30", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"31", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"32", "Unemploy…", true, ["- spent"]⟩,
  ⟨"33", "Unemploy…", true, ["- spent"]⟩,
  ⟨"34", "Unemploy…", true, ["- spent"]⟩,
  ⟨"35", "Represen…", true, ["- spent"]⟩,
  ⟨"36", "Royal Ul…", true, ["- rev.1951…"]⟩,
  ⟨"37", "Company …", true, ["- spent"]⟩,
  ⟨"38", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"39", "Parliame…", true, ["- rev. 192…"]⟩,
  ⟨"4", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"40", "Electric…", true, ["- spent"]⟩,
  ⟨"41", "Unemploy…", true, ["- rev. 192…"]⟩,
  ⟨"42", "Teachers…", true, ["- rev.1924…"]⟩,
  ⟨"43", "Executiv…", true, []⟩,
  ⟨"44", "Grants t…", true, ["- spent"]⟩,
  ⟨"45", "Local", true, []⟩,
  ⟨"46", "Unemploy…", true, ["- rev. 192…"]⟩,
  ⟨"47", "Unemploy…", true, ["- spent"]⟩,
  ⟨"48", "Interned…", true, ["- spent"]⟩,
  ⟨"49", "Intoxica…", true, ["- spent"]⟩,
  ⟨"5", "Workmen'…", true, ["- rev. 192…"]⟩,
  ⟨"50", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"51", "Parliame…", true, ["- spent"]⟩,
  ⟨"52", "Teachers…", true, ["- rev. 192…"]⟩,
  ⟨"53", "Retired …", true, ["- spent"]⟩,
  ⟨"54", "Teachers…", true, ["- supersed…"]⟩,
  ⟨"55", "Local", true, []⟩,
  ⟨"56", "Unemploy…", true, ["- expired."]⟩,
  ⟨"57", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"58", "Interned…", true, ["- rev. 194…"]⟩,
  ⟨"59", "Live Sto…", true, ["- rev. 192…"]⟩,
  ⟨"6", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"60", "Local", true, []⟩,
  ⟨"61", "Unemploy…", true, ["- spent"]⟩,
  ⟨"62", "Unemploy…", true, ["- spent"]⟩,
  ⟨"63", "Unemploy…", true, ["- rev. 192…"]⟩,
  ⟨"64", "Allegian…", true, ["- spent"]⟩,
  ⟨"65", "Allegian…", true, ["- spent"]⟩,
  ⟨"66", "Colorado…", true, ["- spent"]⟩,
  ⟨"67", "Black Sc…", true, ["- rev. 193…"]⟩
]
private def catalogueNumbers : List String := ["14", "15", "17", "18", "19", "21", "26", "27", "29", "3", "31", "32", "33", "34", "35", "36", "37", "39", "40", "41", "42", "44", "46", "47", "48", "49", "5", "51", "52", "53", "54", "56", "58", "61", "62", "63", "64", "65", "66", "67"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .spent, .spent, .spent, .spent, .italicWithoutClassifiedEnding, .spent, .revocationRecorded, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded] := by decide +kernel
