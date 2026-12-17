import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"16", "King's S…", true, ["- expired"]⟩,
  ⟨"17", "Grass Se…", true, ["- rev. 194…"]⟩,
  ⟨"18", "Housing …", true, ["- spent"]⟩,
  ⟨"19", "Electora…", true, ["- expired"]⟩,
  ⟨"2", "Rate of …", true, ["- expired"]⟩,
  ⟨"20", "Furnitur…", true, ["- rev. 194…"]⟩,
  ⟨"21", "Housing …", true, ["- spent"]⟩,
  ⟨"22", "Local", true, []⟩,
  ⟨"23", "Petty Se…", true, ["- rev. 194…"]⟩,
  ⟨"24", "Public U…", true, ["- spent"]⟩,
  ⟨"25", "Parliame…", true, ["- expired"]⟩,
  ⟨"26", "Tillage …", true, ["- spent"]⟩,
  ⟨"27", "Conditio…", true, ["- rev. 195…"]⟩,
  ⟨"28", "Bee Pest…", true, ["- rev. 194…"]⟩,
  ⟨"29", "Utility …", true, ["- rev. 194…"]⟩,
  ⟨"3", "Local", true, []⟩,
  ⟨"30", "Local", true, []⟩,
  ⟨"31", "Contribu…", true, ["- spent"]⟩,
  ⟨"32", "Local", true, []⟩,
  ⟨"33", "Nursery …", true, ["- rev. 194…"]⟩,
  ⟨"34", "Waste of…", true, ["- spent"]⟩,
  ⟨"35", "Ministri…", false, []⟩,
  ⟨"36", "Electora…", true, ["- expired"]⟩,
  ⟨"37", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"38", "Road Veh…", true, ["- spent"]⟩,
  ⟨"39", "Electora…", true, ["- expired"]⟩,
  ⟨"4", "Railways…", true, ["- expired"]⟩,
  ⟨"40", "Road Veh…", true, ["- rev. 194…"]⟩,
  ⟨"41", "Electric…", true, ["- rev. 199…"]⟩,
  ⟨"42", "Local Ca…", true, ["- spent"]⟩,
  ⟨"43", "NI Loans…", true, ["- spent"]⟩,
  ⟨"44", "NI Loans…", true, ["- spent"]⟩,
  ⟨"45", "Ulster L…", true, ["- rev. 195…"]⟩,
  ⟨"46", "Local", true, []⟩,
  ⟨"47", "Local", true, []⟩,
  ⟨"48", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"49", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"5", "Planning…", true, ["- spent"]⟩,
  ⟨"50", "Scutch M…", true, ["- spent"]⟩,
  ⟨"51", "Local", true, []⟩,
  ⟨"52", "Railway …", true, ["- spent"]⟩,
  ⟨"53", "Unemploy…", true, ["- spent"]⟩,
  ⟨"54", "National…", true, ["- spent"]⟩,
  ⟨"55", "Local", true, []⟩,
  ⟨"56", "Local", true, []⟩,
  ⟨"57", "Factorie…", true, ["- spent"]⟩,
  ⟨"58", "Parliame…", true, ["- spent"]⟩,
  ⟨"59", "Parliame…", true, ["- spent"]⟩,
  ⟨"6", "Public U…", true, ["- spent"]⟩,
  ⟨"60", "Importat…", true, ["- rev. 194…"]⟩,
  ⟨"61", "Ryegrass…", true, ["- expired"]⟩,
  ⟨"62", "Ryegrass…", true, ["- expired"]⟩,
  ⟨"63", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"64", "Medicine…", true, ["- spent"]⟩,
  ⟨"65", "Local", true, []⟩,
  ⟨"66", "Factorie…", false, []⟩
]
private def catalogueNumbers : List String := ["17", "18", "19", "20", "21", "23", "24", "25", "26", "27", "28", "29", "31", "33", "34", "35", "38", "39", "4", "40", "41", "42", "43", "44", "45", "48", "5", "50", "52", "53", "54", "57", "58", "59", "6", "60", "61", "62", "64", "66"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .expired, .revocationRecorded, .spent, .revocationRecorded, .spent, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .spent, .expired, .expired, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .expired, .expired, .spent, .noClassifiedEnding] := by decide +kernel
