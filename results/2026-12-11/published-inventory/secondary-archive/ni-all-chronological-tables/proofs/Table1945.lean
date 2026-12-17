import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"100", "Governme…", true, ["- spent"]⟩,
  ⟨"101", "Governme…", true, ["- rev. 196…"]⟩,
  ⟨"102", "Local Au…", true, ["- spent"]⟩,
  ⟨"103", "Potato R…", true, ["- rev. 195…"]⟩,
  ⟨"104", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"105", "Emergenc…", true, ["- spent"]⟩,
  ⟨"106", "Road Veh…", true, ["- spent"]⟩,
  ⟨"107", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"108", "Disabled…", false, ["Am. - 19…"]⟩,
  ⟨"109", "Disabled…", false, []⟩,
  ⟨"11", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"110", "Planning…", true, ["- spent"]⟩,
  ⟨"111", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"112", "Disabled…", false, []⟩,
  ⟨"113", "Electric…", true, ["- rev. 199…"]⟩,
  ⟨"114", "Unemploy…", true, ["- spent"]⟩,
  ⟨"115", "Unemploy…", true, ["- spent"]⟩,
  ⟨"116", "Safe Mil…", true, ["- spent"]⟩,
  ⟨"117", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"118", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"119", "Local", true, []⟩,
  ⟨"12", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"120", "Tillage …", true, ["- expired"]⟩,
  ⟨"121", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"122", "Furnitur…", true, ["- rev. 194…"]⟩,
  ⟨"123", "Bacon In…", true, ["- expired"]⟩,
  ⟨"124", "Horticul…", true, ["- spent"]⟩,
  ⟨"125", "Exported…", true, ["- expired"]⟩,
  ⟨"126", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"127", "Factorie…", false, []⟩,
  ⟨"128", "Housing …", true, ["- rev. 196…"]⟩,
  ⟨"129", "Preventi…", true, ["- spent"]⟩,
  ⟨"13", "Coal Sup…", true, ["- spent"]⟩,
  ⟨"130", "Preventi…", false, ["Am. - 19…"]⟩,
  ⟨"131", "Factorie…", true, ["- spent"]⟩,
  ⟨"132", "Local", true, []⟩,
  ⟨"133", "Local", true, []⟩,
  ⟨"134", "Motor Ca…", true, ["- spent"]⟩,
  ⟨"135", "Police (…", true, ["- spent"]⟩,
  ⟨"136", "Contribu…", true, ["- spent"]⟩,
  ⟨"137", "County O…", true, ["- spent"]⟩,
  ⟨"138", "Family A…", true, ["- spent"]⟩,
  ⟨"139", "Wages Co…", true, ["- rev. 198…"]⟩,
  ⟨"14", "Parliame…", true, ["- spent"]⟩,
  ⟨"15", "Public E…", true, ["- rev. 194…"]⟩
]
private def catalogueNumbers : List String := ["10", "100", "101", "102", "103", "105", "106", "107", "108", "109", "11", "110", "112", "113", "114", "115", "116", "117", "118", "12", "120", "122", "123", "124", "125", "126", "127", "128", "129", "13", "130", "131", "134", "135", "136", "137", "138", "139", "14", "15"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .expired, .spent, .expired, .expired, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .spent, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded] := by decide +kernel
