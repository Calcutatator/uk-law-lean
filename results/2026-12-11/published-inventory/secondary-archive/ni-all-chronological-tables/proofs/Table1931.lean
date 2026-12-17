import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Aldermen…", true, ["- rev. 194…"]⟩,
  ⟨"100", "Local", true, []⟩,
  ⟨"101", "Local", true, []⟩,
  ⟨"102", "Evening …", true, ["- rev. 194…"]⟩,
  ⟨"103", "Extra an…", true, ["- rev. 193…"]⟩,
  ⟨"104", "Pupil Te…", true, ["- rev. 193…"]⟩,
  ⟨"105", "Salaries…", true, ["- rev. 193…"]⟩,
  ⟨"106", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"107", "Local", true, []⟩,
  ⟨"108", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"109", "Local", true, []⟩,
  ⟨"11", "Aldermen…", true, ["- rev. 194…"]⟩,
  ⟨"110", "No Detai…", true, []⟩,
  ⟨"111", "Treasury…", true, ["- rev. 195…"]⟩,
  ⟨"112", "Malone T…", true, ["- rev. 193…"]⟩,
  ⟨"113", "Public S…", true, ["- rev. 195…"]⟩,
  ⟨"114", "Advertis…", true, ["- spent"]⟩,
  ⟨"115", "Drainage…", true, ["- spent"]⟩,
  ⟨"116", "Haypark …", true, ["- spent"]⟩,
  ⟨"117", "Unemploy…", true, ["- spent"]⟩,
  ⟨"118", "Unemploy…", true, ["- spent"]⟩,
  ⟨"119", "Unlawful…", true, ["- spent"]⟩,
  ⟨"12", "County a…", true, ["- rev. 194…"]⟩,
  ⟨"120", "Military…", true, ["- rev. 194…"]⟩,
  ⟨"121", "No Detai…", true, []⟩,
  ⟨"122", "Bovine T…", true, ["- rev. 193…"]⟩,
  ⟨"123", "Local", true, []⟩,
  ⟨"124", "Motor Ca…", true, ["- rev. 193…"]⟩,
  ⟨"125", "Housing …", true, ["- rev. 196…"]⟩,
  ⟨"126", "Planning…", true, ["- rev. 194…"]⟩,
  ⟨"127", "National…", true, ["- rev. 193…"]⟩,
  ⟨"128", "Colorado…", true, ["- rev. 193…"]⟩,
  ⟨"129", "Planning…", true, ["- spent"]⟩,
  ⟨"13", "Guardian…", true, ["- spent"]⟩,
  ⟨"130", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"131", "National…", true, ["- spent"]⟩,
  ⟨"132", "Local", true, []⟩,
  ⟨"133", "Local", true, []⟩,
  ⟨"134", "Local", true, []⟩,
  ⟨"135", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"136", "Parliame…", true, ["- expired"]⟩,
  ⟨"137", "Heavy Mo…", true, ["- spent"]⟩,
  ⟨"138", "Unemploy…", true, ["- spent"]⟩,
  ⟨"139", "Agricult…", true, ["- rev. 193…"]⟩,
  ⟨"14", "Urban Di…", true, ["- rev. 194…"]⟩,
  ⟨"140", "National…", true, ["- rev. 193…"]⟩,
  ⟨"141", "National…", true, ["- rev. 193…"]⟩,
  ⟨"142", "NI Elect…", true, ["- spent"]⟩,
  ⟨"143", "Unemploy…", true, ["- spent"]⟩,
  ⟨"144", "Electric…", true, ["- spent"]⟩,
  ⟨"145", "National…", true, ["- spent"]⟩,
  ⟨"146", "National…", true, ["- spent"]⟩,
  ⟨"147", "Educatio…", true, ["- rev. 194…"]⟩,
  ⟨"148", "Contribu…", true, ["- rev. 193…"]⟩
]
private def catalogueNumbers : List String := ["10", "102", "103", "104", "105", "108", "11", "112", "113", "114", "115", "116", "117", "118", "119", "12", "120", "122", "124", "125", "126", "127", "129", "13", "130", "131", "135", "137", "138", "139", "14", "140", "141", "142", "143", "144", "145", "146", "147", "148"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded] := by decide +kernel
