import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Rural Di…", true, ["- spent"]⟩,
  ⟨"100", "Contribu…", true, ["- spent"]⟩,
  ⟨"101", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"102", "Slaughte…", true, ["- expired"]⟩,
  ⟨"103", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"104", "Marketin…", true, ["- spent"]⟩,
  ⟨"105", "Railways…", true, ["- rev. 196…"]⟩,
  ⟨"106", "Contribu…", true, ["- spent"]⟩,
  ⟨"107", "Contribu…", true, ["- spent"]⟩,
  ⟨"108", "National…", true, ["- spent"]⟩,
  ⟨"109", "National…", true, ["- spent"]⟩,
  ⟨"11", "Wild Bir…", true, ["- rev. 196…"]⟩,
  ⟨"110", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"111", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"112", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"113", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"114", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"115", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"116", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"117", "Teachers…", true, ["- spent"]⟩,
  ⟨"118", "Contribu…", true, ["- spent"]⟩,
  ⟨"119", "Contribu…", true, ["- spent"]⟩,
  ⟨"12", "Unemploy…", true, ["- spent"]⟩,
  ⟨"120", "Milk (Eq…", true, ["- expired"]⟩,
  ⟨"121", "Unemploy…", true, ["- spent"]⟩,
  ⟨"122", "Contribu…", true, ["- spent"]⟩,
  ⟨"123", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"124", "County C…", true, ["- spent"]⟩,
  ⟨"125", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"126", "Contribu…", true, ["- supersed…"]⟩,
  ⟨"127", "Contribu…", true, ["- spent"]⟩,
  ⟨"128", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"129", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"13", "Local", true, []⟩,
  ⟨"130", "Road Veh…", true, ["- rev. 197…"]⟩,
  ⟨"131", "Milk (Eq…", true, ["- expired"]⟩,
  ⟨"132", "Summary …", true, ["- spent"]⟩,
  ⟨"133", "Public H…", true, ["- rev. SI …"]⟩,
  ⟨"134", "Public S…", true, ["- rev. 194…"]⟩,
  ⟨"135", "Contribu…", true, ["- spent"]⟩,
  ⟨"136", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"137", "Contribu…", true, ["- spent"]⟩,
  ⟨"138", "Local", true, []⟩,
  ⟨"139", "Local", true, []⟩,
  ⟨"14", "Importat…", true, ["- rev. 196…"]⟩,
  ⟨"140", "Contribu…", true, ["- spent"]⟩,
  ⟨"141", "Summary …", true, ["- spent"]⟩,
  ⟨"142", "Petty Se…", true, ["- spent"]⟩,
  ⟨"143", "Local", true, []⟩,
  ⟨"144", "Non-Cont…", true, ["- rev. 194…"]⟩
]
private def catalogueNumbers : List String := ["10", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "11", "110", "117", "118", "119", "12", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "130", "131", "132", "133", "134", "135", "136", "137", "14", "140", "141", "142", "144"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .spent, .revocationRecorded, .expired, .expired, .spent, .revocationRecorded, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .expired, .spent, .spent, .expired, .spent, .spent, .italicWithoutClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded] := by decide +kernel
