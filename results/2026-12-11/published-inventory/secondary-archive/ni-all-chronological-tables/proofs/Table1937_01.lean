import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"145", "National…", true, ["- spent"]⟩,
  ⟨"146", "Local", true, []⟩,
  ⟨"147", "Road and…", true, ["- expired"]⟩,
  ⟨"148", "Unemploy…", true, ["- spent"]⟩,
  ⟨"149", "Unemploy…", true, ["- spent"]⟩,
  ⟨"15", "Sheep Di…", true, ["- rev. 193…"]⟩,
  ⟨"150", "Marketin…", true, ["- expired"]⟩,
  ⟨"151", "Marketin…", true, ["- expired"]⟩,
  ⟨"152", "Marketin…", true, ["- expired"]⟩,
  ⟨"153", "Marketin…", true, ["- expired"]⟩,
  ⟨"154", "Marketin…", true, ["- expired"]⟩,
  ⟨"155", "Marketin…", true, ["- expired"]⟩,
  ⟨"156", "Civil Au…", true, ["- rev. 194…"]⟩,
  ⟨"157", "Butter a…", true, ["- rev. 193…"]⟩,
  ⟨"16", "Sea-Fish…", true, ["- rev. 196…"]⟩,
  ⟨"17", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"18", "Nursery …", true, ["- expired"]⟩,
  ⟨"19", "Pigs Mar…", true, ["- rev.1937…"]⟩,
  ⟨"2", "Gas O: R…", true, ["- expired"]⟩,
  ⟨"20", "Importat…", true, ["- rev.1939…"]⟩,
  ⟨"21", "District…", true, ["- spent"]⟩,
  ⟨"22", "Road Tra…", true, ["- rev. 195…"]⟩,
  ⟨"23", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"24", "Local", true, []⟩,
  ⟨"25", "Local", true, []⟩,
  ⟨"26", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"27", "Unemploy…", true, ["- spent"]⟩,
  ⟨"28", "Butter a…", true, ["- rev. 194…"]⟩,
  ⟨"29", "Technica…", true, ["- rev. 193…"]⟩,
  ⟨"3", "Road and…", true, ["- expired"]⟩,
  ⟨"30", "Nursery …", true, ["- rev. 194…"]⟩,
  ⟨"31", "Summary …", true, ["- spent"]⟩,
  ⟨"32", "Agricult…", true, ["- rev. 196…"]⟩,
  ⟨"33", "Local", true, []⟩,
  ⟨"34", "Unemploy…", true, ["- spent"]⟩,
  ⟨"35", "Local", true, []⟩,
  ⟨"36", "King's S…", true, ["- expired"]⟩,
  ⟨"37", "Secondar…", true, ["- rev. 193…"]⟩,
  ⟨"38", "Evening …", true, ["- rev. 194…"]⟩,
  ⟨"39", "Unemploy…", true, ["- spent"]⟩,
  ⟨"4", "Local", true, []⟩,
  ⟨"40", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"41", "Local Ca…", true, ["- rev. 194…"]⟩,
  ⟨"42", "Unemploy…", true, ["- spent"]⟩,
  ⟨"43", "Unemploy…", true, ["- spent"]⟩,
  ⟨"44", "Local", true, []⟩,
  ⟨"45", "Measurin…", true, ["- rev. 196…"]⟩,
  ⟨"46", "Pig Indu…", true, ["- spent"]⟩,
  ⟨"47", "Local", true, []⟩,
  ⟨"48", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"49", "Contribu…", true, ["- rev. 194…"]⟩,
  ⟨"5", "Local", true, []⟩,
  ⟨"50", "Unemploy…", true, ["- spent"]⟩,
  ⟨"51", "Road and…", true, ["- expired"]⟩,
  ⟨"52", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"53", "Public H…", true, ["- rev. SI …"]⟩,
  ⟨"54", "Ancient …", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["145", "147", "148", "149", "15", "156", "157", "16", "17", "19", "2", "20", "21", "22", "23", "26", "27", "28", "29", "3", "30", "31", "32", "34", "37", "38", "39", "40", "41", "42", "43", "45", "46", "48", "49", "50", "51", "52", "53", "54"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .expired, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .expired, .italicWithoutClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .expired, .expired, .revocationRecorded, .spent] := by decide +kernel
