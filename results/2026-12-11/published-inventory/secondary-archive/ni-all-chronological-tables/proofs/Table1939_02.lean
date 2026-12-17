import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"194", "Sale of …", true, ["- rev. 194…"]⟩,
  ⟨"195", "Pigs Mar…", false, ["Am. - 19…"]⟩,
  ⟨"196", "Bacon In…", true, ["- rev. 194…"]⟩,
  ⟨"197", "National…", true, ["- spent"]⟩,
  ⟨"198", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"199", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"2", "Rate of …", true, ["- expired"]⟩,
  ⟨"20", "Goods Ve…", true, ["- spent"]⟩,
  ⟨"200", "National…", true, ["- spent"]⟩,
  ⟨"21", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"22", "Local", true, []⟩,
  ⟨"23", "Contribu…", true, ["- spent"]⟩,
  ⟨"24", "Pigs Mar…", false, ["Am. - 19…"]⟩,
  ⟨"25", "Local", true, []⟩,
  ⟨"26", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"27", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"28", "Local", true, []⟩,
  ⟨"29", "Local", true, []⟩,
  ⟨"3", "Rates of…", true, ["- rev. 193…"]⟩,
  ⟨"30", "Local", true, []⟩,
  ⟨"31", "Local", true, []⟩,
  ⟨"32", "Local", true, []⟩,
  ⟨"33", "Police S…", true, ["- spent"]⟩,
  ⟨"34", "Milk (Eq…", true, ["- spent"]⟩,
  ⟨"35", "Local", true, []⟩,
  ⟨"36", "Butter a…", true, ["- spent"]⟩,
  ⟨"37", "Milk and…", true, ["- spent"]⟩,
  ⟨"38", "Local", true, []⟩,
  ⟨"39", "Local", true, []⟩,
  ⟨"4", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"40", "Local", true, []⟩,
  ⟨"41", "Pigs Mar…", true, ["- rev. 193…"]⟩,
  ⟨"42", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"43", "Holidays…", true, ["- spent"]⟩,
  ⟨"44", "County a…", true, ["- rev. 196…"]⟩,
  ⟨"45", "Local", true, []⟩,
  ⟨"46", "Local", true, []⟩,
  ⟨"47", "Local", true, []⟩,
  ⟨"48", "Local", true, []⟩,
  ⟨"49", "Local", true, []⟩,
  ⟨"5", "Air-Raid…", true, ["- susp. by…"]⟩,
  ⟨"50", "Local", true, []⟩,
  ⟨"51", "Pigs Mar…", false, []⟩,
  ⟨"52", "King's S…", true, ["- expired"]⟩,
  ⟨"53", "Unemploy…", true, ["- spent"]⟩,
  ⟨"54", "Factorie…", true, ["- rev. 196…"]⟩,
  ⟨"55", "Factorie…", true, ["- rev. 196…"]⟩,
  ⟨"56", "Factorie…", true, ["- rev. 196…"]⟩,
  ⟨"57", "Factorie…", true, ["- rev. 196…"]⟩,
  ⟨"58", "Factorie…", true, ["- rev. 194…"]⟩,
  ⟨"59", "Factorie…", false, []⟩,
  ⟨"6", "Unemploy…", true, ["- rev. 195…"]⟩,
  ⟨"60", "Factorie…", true, ["- rev. 194…"]⟩,
  ⟨"61", "Factorie…", true, ["- rev. 199…"]⟩,
  ⟨"62", "Factorie…", false, []⟩,
  ⟨"63", "Factorie…", true, ["- rev. 197…"]⟩,
  ⟨"64", "Factorie…", true, ["- rev. 197…"]⟩,
  ⟨"65", "Factorie…", true, ["- rev. 201…"]⟩,
  ⟨"66", "Factorie…", false, ["- rev. wit…"]⟩,
  ⟨"67", "Factorie…", true, ["- rev.1963…"]⟩
]
private def catalogueNumbers : List String := ["194", "195", "197", "198", "199", "2", "20", "200", "21", "23", "24", "26", "27", "3", "33", "34", "36", "37", "4", "41", "42", "43", "44", "5", "53", "54", "55", "56", "57", "58", "59", "6", "60", "61", "62", "63", "64", "65", "66", "67"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .spent, .spent, .spent, .expired, .spent, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .expired, .revocationRecorded, .spent, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding] := by decide +kernel
