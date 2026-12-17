import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Gas: Rat…", true, ["- expired"]⟩,
  ⟨"10", "Petroleu…", true, ["- rev. 193…"]⟩,
  ⟨"100", "Transit …", true, ["- rev. 193…"]⟩,
  ⟨"101", "Local", true, []⟩,
  ⟨"102", "Housing …", true, ["- spent"]⟩,
  ⟨"103", "Local", true, []⟩,
  ⟨"104", "Intoxica…", true, ["- expired"]⟩,
  ⟨"105", "National…", true, ["- spent"]⟩,
  ⟨"106", "Estate D…", true, ["- spent"]⟩,
  ⟨"107", "Parliame…", true, ["- expired"]⟩,
  ⟨"108", "Teachers…", true, ["- rev. 193…"]⟩,
  ⟨"109", "National…", true, ["- rev. 193…"]⟩,
  ⟨"11", "Petroleu…", false, ["Reg. 1 a…", "Reg. 2 s…", "Reg. 4 a…", "Regs. 5 …", "Reg. 7 a…", "Reg. 11 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15A…", "Sch. rev…"]⟩,
  ⟨"110", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"111", "Unemploy…", true, ["- expired"]⟩,
  ⟨"112", "Fisherie…", true, ["- rev. 196…"]⟩,
  ⟨"113", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"114", "Meeting …", true, ["- rev. 193…"]⟩,
  ⟨"115", "Contribu…", true, ["- spent"]⟩,
  ⟨"116", "National…", true, ["- rev. 193…"]⟩,
  ⟨"117", "Local", true, []⟩,
  ⟨"118", "Building…", true, ["- rev. 194…"]⟩,
  ⟨"119", "Malone T…", true, ["- rev. 193…"]⟩,
  ⟨"12", "Local", true, []⟩,
  ⟨"120", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"121", "Unemploy…", true, ["- spent"]⟩,
  ⟨"122", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"123", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"124", "Housing …", true, ["- spent"]⟩,
  ⟨"125", "Roads Im…", true, ["- spent"]⟩,
  ⟨"126", "National…", true, ["- spent"]⟩,
  ⟨"127", "Local", true, []⟩,
  ⟨"128", "Local", true, []⟩,
  ⟨"129", "National…", true, ["- rev. 193…"]⟩,
  ⟨"13", "Black Sc…", true, ["- rev. 193…"]⟩,
  ⟨"130", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"131", "Local", true, []⟩,
  ⟨"132", "Electric…", true, ["- rev. 193…"]⟩,
  ⟨"133", "National…", true, ["- spent"]⟩,
  ⟨"134", "Local", true, []⟩,
  ⟨"135", "Local", true, []⟩,
  ⟨"136", "Technica…", true, ["- rev. 193…"]⟩,
  ⟨"137", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"138", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"139", "National…", true, ["- rev. 193…"]⟩,
  ⟨"14", "Teachers…", true, ["- spent"]⟩,
  ⟨"140", "Local", true, []⟩,
  ⟨"141", "Local", true, []⟩,
  ⟨"142", "Heavy Mo…", true, ["- rev. 193…"]⟩,
  ⟨"143", "No Detai…", true, []⟩,
  ⟨"144", "Local", true, []⟩,
  ⟨"145", "Local", true, []⟩,
  ⟨"146", "Staffing…", true, ["- rev. 193…"]⟩,
  ⟨"147", "Educatio…", true, ["- rev. 193…"]⟩,
  ⟨"148", "Salaries…", true, ["- rev. 193…"]⟩,
  ⟨"149", "Educatio…", true, ["- rev. 193…"]⟩,
  ⟨"15", "Drainage…", true, ["- rev. 193…"]⟩,
  ⟨"150", "County C…", true, ["- spent"]⟩,
  ⟨"151", "Legitima…", false, ["Am. - 19…"]⟩,
  ⟨"152", "Local", true, []⟩,
  ⟨"153", "Road Veh…", true, ["- rev. 193…"]⟩,
  ⟨"154", "Deposits…", true, ["- rev. 196…"]⟩
]
private def catalogueNumbers : List String := ["1", "10", "102", "104", "105", "106", "107", "109", "11", "110", "111", "112", "113", "114", "116", "118", "119", "120", "121", "122", "124", "125", "126", "129", "130", "132", "133", "136", "137", "138", "139", "14", "142", "143", "147", "149", "150", "151", "153", "154"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.expired, .revocationRecorded, .spent, .expired, .spent, .spent, .expired, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
