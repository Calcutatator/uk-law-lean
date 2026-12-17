import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"151", "Road and…", true, ["- expired"]⟩,
  ⟨"152", "Census o…", true, ["- spent"]⟩,
  ⟨"153", "Pigs Mar…", true, ["- rev. 193…"]⟩,
  ⟨"154", "Local", true, []⟩,
  ⟨"155", "Black Sc…", true, ["- rev. 195…"]⟩,
  ⟨"156", "Local", true, []⟩,
  ⟨"157", "Importat…", true, ["- rev. 193…"]⟩,
  ⟨"16", "Unemploy…", true, ["- spent"]⟩,
  ⟨"17", "Pigs Mar…", true, ["- rev. 193…"]⟩,
  ⟨"18", "Marketin…", true, ["- spent"]⟩,
  ⟨"19", "Valuatio…", true, ["- spent"]⟩,
  ⟨"2", "Local", true, []⟩,
  ⟨"20", "General …", true, ["- spent"]⟩,
  ⟨"21", "Annual R…", true, ["- spent"]⟩,
  ⟨"22", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"23", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"24", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"25", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"26", "Local", true, []⟩,
  ⟨"27", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"28", "Motor Ca…", true, ["- rev. 194…"]⟩,
  ⟨"29", "Unemploy…", true, ["- spent"]⟩,
  ⟨"3", "Gas: Rat…", true, ["- expired"]⟩,
  ⟨"30", "Local", true, []⟩,
  ⟨"31", "Diseases…", true, ["- spent"]⟩,
  ⟨"32", "Pig Indu…", true, ["- spent"]⟩,
  ⟨"33", "Bacon Ma…", true, ["- spent"]⟩,
  ⟨"34", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"35", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"36", "Local", true, []⟩,
  ⟨"37", "Road Veh…", true, ["- rev. 193…"]⟩,
  ⟨"38", "County C…", true, ["- spent"]⟩,
  ⟨"39", "Bovine T…", true, ["- rev. 199…"]⟩,
  ⟨"4", "Local", true, []⟩,
  ⟨"40", "Workmen'…", true, ["- spent"]⟩,
  ⟨"41", "Workmen'…", true, ["- spent"]⟩,
  ⟨"42", "Workmen'…", true, ["- spent"]⟩,
  ⟨"43", "Electric…", true, ["- spent"]⟩,
  ⟨"44", "Local", true, []⟩,
  ⟨"45", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"46", "Wild Bir…", true, ["- rev. 196…"]⟩,
  ⟨"47", "Secondar…", true, ["- rev. 193…"]⟩,
  ⟨"48", "Local Au…", true, ["- rev. 196…"]⟩,
  ⟨"49", "Roads Im…", true, ["- spent"]⟩,
  ⟨"5", "Marketin…", false, []⟩,
  ⟨"50", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"51", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"52", "Anthrax …", true, ["- rev. 196…"]⟩,
  ⟨"53", "Cellulos…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["151", "152", "153", "155", "157", "16", "17", "18", "19", "20", "21", "22", "23", "24", "25", "27", "28", "29", "3", "31", "32", "33", "34", "35", "37", "38", "39", "40", "41", "42", "43", "45", "46", "47", "49", "5", "50", "51", "52", "53"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .spent, .spent, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .expired, .spent, .spent, .spent, .revocationRecorded, .expired, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .expired, .expired, .revocationRecorded, .revocationRecorded] := by decide +kernel
