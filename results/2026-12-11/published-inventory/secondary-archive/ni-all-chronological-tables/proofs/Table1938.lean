import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"100", "Marketin…", true, ["- expired"]⟩,
  ⟨"101", "Rules Pu…", true, ["- spent"]⟩,
  ⟨"102", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"103", "Parliame…", true, ["- expired"]⟩,
  ⟨"104", "National…", true, ["- spent"]⟩,
  ⟨"105", "Contribu…", true, ["- spent"]⟩,
  ⟨"106", "Local", true, []⟩,
  ⟨"107", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"108", "Local", true, []⟩,
  ⟨"109", "Milk (Eq…", true, ["- spent"]⟩,
  ⟨"11", "Local", true, []⟩,
  ⟨"110", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"111", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"112", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"113", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"114", "National…", true, ["- rev. 193…"]⟩,
  ⟨"115", "Petty Se…", true, ["- spent"]⟩,
  ⟨"116", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"117", "Local", true, []⟩,
  ⟨"118", "Weights …", true, ["- spent"]⟩,
  ⟨"119", "Contribu…", true, ["- spent"]⟩,
  ⟨"12", "National…", true, ["- spent"]⟩,
  ⟨"120", "Contribu…", true, ["- spent"]⟩,
  ⟨"121", "Milk (Eq…", true, ["- expired"]⟩,
  ⟨"122", "Unemploy…", true, ["- rev. 194…"]⟩,
  ⟨"123", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"124", "Foreign …", true, ["- rev. 196…"]⟩,
  ⟨"125", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"126", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"127", "Contribu…", true, ["- spent"]⟩,
  ⟨"128", "Exported…", true, ["- expired"]⟩,
  ⟨"129", "National…", true, ["- spent"]⟩,
  ⟨"13", "Local", true, []⟩,
  ⟨"130", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"131", "Petty Se…", true, ["- rev. 194…"]⟩,
  ⟨"132", "Unemploy…", true, ["- spent"]⟩,
  ⟨"133", "Nursery …", true, ["- rev. 194…"]⟩,
  ⟨"134", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"135", "Teachers…", true, ["- spent"]⟩,
  ⟨"136", "Teachers…", true, ["- spent"]⟩,
  ⟨"137", "Air Raid…", true, ["- spent"]⟩,
  ⟨"138", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"139", "Chrysant…", true, ["- rev. 193…"]⟩,
  ⟨"14", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"140", "Fruit Tr…", true, ["- rev. 198…"]⟩,
  ⟨"141", "National…", true, ["- spent"]⟩,
  ⟨"142", "Road and…", true, ["- expired"]⟩,
  ⟨"143", "National…", true, ["- spent"]⟩,
  ⟨"144", "Contribu…", true, ["- spent"]⟩,
  ⟨"145", "Contribu…", true, ["- spent"]⟩,
  ⟨"146", "Contribu…", true, ["- spent"]⟩,
  ⟨"147", "Contribu…", true, ["- spent"]⟩,
  ⟨"148", "Contribu…", true, ["- spent"]⟩,
  ⟨"15", "Local Go…", true, ["- spent"]⟩,
  ⟨"16", "Marketin…", true, ["- expired"]⟩,
  ⟨"17", "Marketin…", true, ["- expired"]⟩,
  ⟨"18", "Marketin…", true, ["- expired"]⟩,
  ⟨"19", "Marketin…", true, ["- expired"]⟩,
  ⟨"2", "Rate of …", true, ["- expired"]⟩,
  ⟨"20", "Marketin…", true, ["- expired"]⟩,
  ⟨"21", "Marketin…", true, ["- expired"]⟩,
  ⟨"22", "Marketin…", true, ["- expired"]⟩,
  ⟨"23", "Marketin…", true, ["- expired"]⟩,
  ⟨"24", "Marketin…", true, ["- expired"]⟩,
  ⟨"25", "Marketin…", true, ["- rev. 195…"]⟩
]
private def catalogueNumbers : List String := ["10", "101", "103", "105", "107", "110", "111", "112", "113", "114", "115", "116", "118", "119", "12", "120", "121", "122", "123", "124", "125", "127", "130", "131", "132", "133", "135", "137", "138", "14", "140", "141", "142", "143", "144", "146", "147", "15", "16", "25"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .expired, .spent, .expired, .spent, .spent, .spent, .expired, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .spent, .spent, .expired, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .expired, .revocationRecorded, .revocationRecorded, .spent, .expired, .spent, .spent, .spent, .spent, .spent, .expired, .revocationRecorded] := by decide +kernel
