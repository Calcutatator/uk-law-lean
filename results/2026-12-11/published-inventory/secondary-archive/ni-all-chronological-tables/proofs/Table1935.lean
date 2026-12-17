import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Unemploy…", true, ["- spent"]⟩,
  ⟨"100", "National…", true, ["- spent"]⟩,
  ⟨"101", "Road Veh…", true, ["- rev. 194…"]⟩,
  ⟨"102", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"103", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"104", "Local", true, []⟩,
  ⟨"105", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"106", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"107", "Local", true, []⟩,
  ⟨"108", "Unemploy…", false, ["- spent"]⟩,
  ⟨"109", "Local", false, []⟩,
  ⟨"11", "Unemploy…", true, ["- rev. 194…"]⟩,
  ⟨"110", "County B…", false, ["- rev. 194…"]⟩,
  ⟨"111", "Local Go…", false, ["Am. -196…"]⟩,
  ⟨"112", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"113", "Malone T…", true, ["- rev. 193…"]⟩,
  ⟨"114", "Local", true, []⟩,
  ⟨"115", "Local", true, []⟩,
  ⟨"116", "Local", true, []⟩,
  ⟨"117", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"118", "Local", true, []⟩,
  ⟨"119", "Joint Mi…", true, ["- spent"]⟩,
  ⟨"12", "Local Au…", true, ["- spent"]⟩,
  ⟨"120", "Joint Mi…", true, ["- rev. 193…"]⟩,
  ⟨"121", "Local", true, []⟩,
  ⟨"122", "Local", true, []⟩,
  ⟨"123", "Local", true, []⟩,
  ⟨"124", "Factorie…", true, ["- rev. 193…"]⟩,
  ⟨"125", "Local", true, []⟩,
  ⟨"126", "Pigs Mar…", true, ["- rev. 193…"]⟩,
  ⟨"127", "Local", true, []⟩,
  ⟨"128", "Slaughte…", true, ["- expired"]⟩,
  ⟨"129", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"13", "Dangerou…", true, ["- rev. 193…"]⟩,
  ⟨"130", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"131", "Local", true, []⟩,
  ⟨"132", "Local", true, []⟩,
  ⟨"133", "Unemploy…", true, ["- spent"]⟩,
  ⟨"134", "Summary …", true, ["- spent"]⟩,
  ⟨"135", "Summary …", true, ["- spent"]⟩,
  ⟨"136", "Summary …", true, ["- spent"]⟩,
  ⟨"137", "Unemploy…", true, ["- spent"]⟩,
  ⟨"138", "Local", true, []⟩,
  ⟨"139", "Unemploy…", true, ["- spent"]⟩,
  ⟨"14", "Unemploy…", true, ["- rev. 194…"]⟩,
  ⟨"140", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"141", "Parliame…", true, ["- expired"]⟩,
  ⟨"142", "Dispensa…", true, ["- spent"]⟩,
  ⟨"143", "Technica…", true, ["- rev. 193…"]⟩,
  ⟨"144", "Appointm…", true, ["- rev. 195…"]⟩,
  ⟨"145", "NI Trans…", true, ["- spent"]⟩,
  ⟨"146", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"147", "Pig Mark…", true, ["- spent"]⟩,
  ⟨"148", "Dangerou…", true, ["- rev. 194…"]⟩,
  ⟨"149", "Local", true, []⟩,
  ⟨"15", "Unemploy…", true, ["- spent"]⟩,
  ⟨"150", "Marketin…", true, ["- rev. 193…"]⟩
]
private def catalogueNumbers : List String := ["10", "100", "101", "102", "105", "106", "108", "11", "110", "111", "112", "113", "117", "119", "12", "120", "124", "126", "128", "129", "13", "130", "133", "134", "135", "136", "137", "139", "14", "140", "141", "142", "143", "144", "145", "146", "147", "148", "15", "150"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .spent, .revocationRecorded, .spent, .expired, .expired, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .expired, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .spent, .expired, .spent, .revocationRecorded, .spent, .revocationRecorded] := by decide +kernel
