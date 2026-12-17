import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"100", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"101", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"102", "Social S…", false, ["Am. - 19…", "Reg. 1 r…", "Reg. 2 r…"]⟩,
  ⟨"103", "Pensions…", false, []⟩,
  ⟨"104", "Compensa…", false, []⟩,
  ⟨"105", "Social S…", false, ["Am. - 19…", "Reg. 1A …", "Reg. 2 a…", "Reg. 2 r…", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 m…", "Sch. 3 a…"]⟩,
  ⟨"106", "Child Be…", true, ["- rev. 198…"]⟩,
  ⟨"107", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"108", "Social S…", false, ["Reg. 1 a…", "Reg. 2 r…", "Regs. 3,…"]⟩,
  ⟨"109", "Local", true, []⟩,
  ⟨"11", "Pharmacy…", false, []⟩,
  ⟨"110", "Local", true, []⟩,
  ⟨"111", "Seed Pot…", true, ["- rev. 197…"]⟩,
  ⟨"112", "Antioxid…", true, ["- rev. 199…"]⟩,
  ⟨"113", "Option M…", false, []⟩,
  ⟨"114", "Social S…", false, ["Applied …", "Am. - 19…", "Reg. 1 a…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 5A …", "Reg. 6 a…", "Reg. 7 r…", "Reg. 9 a…", "Reg. 11 …", "Reg. 12 …", "Reg. 12A…", "Reg. 13 …", "Reg. 14 …", "Reg. 15A…", "Reg. 16 …", "Reg. 18 …", "Sch. ren…", "Sch. 1 i…"]⟩,
  ⟨"115", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"116", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"117", "Pensions…", true, ["- rev. 198…"]⟩,
  ⟨"118", "Local", true, []⟩,
  ⟨"119", "Local", true, []⟩,
  ⟨"12", "Poisons …", false, []⟩,
  ⟨"120", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"121", "Occupati…", false, []⟩,
  ⟨"122", "Weight a…", true, ["- rev. 198…"]⟩,
  ⟨"123", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"124", "Local", true, []⟩,
  ⟨"125", "Local", true, []⟩,
  ⟨"126", "Weights …", true, ["- rev. 199…"]⟩,
  ⟨"127", "Local", true, []⟩,
  ⟨"128", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"129", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"13", "Local", true, []⟩,
  ⟨"130", "Forestry…", false, []⟩,
  ⟨"131", "Industri…", false, ["Am. - SI…", "Appl. wi…", "Reg. 4 s…", "Sch. 1 a…"]⟩,
  ⟨"132", "Industri…", false, []⟩,
  ⟨"133", "Agricult…", false, []⟩,
  ⟨"134", "Property…", false, []⟩,
  ⟨"135", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"136", "Petroleu…", true, ["- rev. 198…"]⟩,
  ⟨"137", "Mineral …", true, ["- rev. 198…"]⟩,
  ⟨"138", "Laundry …", true, ["- rev. 198…"]⟩,
  ⟨"139", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"14", "Strangfo…", true, ["- rev. 198…"]⟩,
  ⟨"140", "Road Tra…", true, ["- rev. 197…"]⟩,
  ⟨"141", "Local", true, []⟩,
  ⟨"142", "Ulster S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"143", "Local", true, []⟩,
  ⟨"144", "Local", true, []⟩,
  ⟨"145", "Local", true, []⟩,
  ⟨"146", "Local", true, []⟩,
  ⟨"147", "Teachers…", false, ["- rev. wit…"]⟩
]
private def catalogueNumbers : List String := ["10", "100", "101", "102", "103", "104", "105", "106", "107", "108", "11", "111", "112", "113", "114", "115", "116", "117", "12", "120", "121", "122", "123", "126", "128", "129", "130", "131", "132", "133", "134", "135", "136", "137", "138", "139", "14", "140", "142", "147"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
