import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Road Rac…", true, []⟩,
  ⟨"10", "Rural De…", false, []⟩,
  ⟨"100", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"101", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"102", "Legal Ad…", false, []⟩,
  ⟨"103", "Legal Ad…", false, []⟩,
  ⟨"104", "Legal Ai…", false, []⟩,
  ⟨"105", "Social S…", false, []⟩,
  ⟨"106", "Pensions…", false, []⟩,
  ⟨"107", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"108", "Social S…", false, []⟩,
  ⟨"109", "Pensions…", false, []⟩,
  ⟨"11", "Local Go…", false, []⟩,
  ⟨"110", "Social S…", false, []⟩,
  ⟨"111", "Social S…", false, []⟩,
  ⟨"112", "Social S…", false, []⟩,
  ⟨"113", "Pensions…", false, ["Reg. 3 r…"]⟩,
  ⟨"114", "Health a…", false, []⟩,
  ⟨"115", "Occupati…", false, ["Reg. 4 r…", "Reg. 5 r…", "Reg. 9 r…", "Reg. 14 …", "Reg. 17 …"]⟩,
  ⟨"116", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"117", "Road Rac…", true, []⟩,
  ⟨"118", "Road Rac…", true, []⟩,
  ⟨"119", "Road Rac…", true, []⟩,
  ⟨"12", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"120", "Criminal…", false, []⟩,
  ⟨"121", "Recovery…", false, []⟩,
  ⟨"122", "Bank Ins…", false, ["Rules ap…", "Rule 3 a…", "Rule 10 …", "Rule 20 …", "Rule 73 …", "Rule 94 …"]⟩,
  ⟨"123", "Librarie…", false, []⟩,
  ⟨"124", "Road Rac…", true, []⟩,
  ⟨"125", "Road Rac…", true, []⟩,
  ⟨"126", "Road Rac…", true, []⟩,
  ⟨"127", "Motor Ha…", true, ["- rev. 201…"]⟩,
  ⟨"128", "Educatio…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 9 a…", "Reg. 11 …", "Reg. 12 …", "Reg. 15 …", "Reg. 16 …", "Reg. 18 …", "Reg. 19 …", "Reg. 24 …", "Reg. 28 …", "Reg. 31 …", "Reg. 33 …", "Reg. 34 …", "Reg. 35 …", "Reg. 36 …", "Reg. 36A…", "Reg. 38 …", "Reg. 38A…", "Reg. 39 …", "Reg. 45 …", "Reg. 49 …", "Reg. 49A…", "Reg. 50 …", "Reg. 51 …", "Reg. 53 …", "Reg. 54 …", "Regs. 54…", "Reg. 54B…", "Reg. 54E…", "Reg. 54F…", "Reg. 54G…", "Reg. 57 …", "Reg. 62 …", "Reg. 63 …", "Reg. 65 …", "Reg. 66 …", "Reg. 70 …", "Reg. 71 …", "Reg. 75 …", "Sch. ren…", "Sch. 2 i…"]⟩,
  ⟨"129", "Aquatic …", false, ["Reg. 2 a…", "Reg. 4A …", "Reg. 14 …", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Reg. 25 …", "Reg. 27 …", "Reg. 31 …", "Reg. 37 …", "Reg. 51 …", "Reg. 52 …", "Reg. 56 …", "Sch. 1 a…", "Sch. 1A …"]⟩,
  ⟨"13", "Old Carr…", false, []⟩,
  ⟨"130", "Products…", false, []⟩,
  ⟨"131", "Road Rac…", true, []⟩,
  ⟨"132", "Health a…", false, ["- rev. wit…"]⟩,
  ⟨"133", "Child Su…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6 r…", "Regs. 7,…"]⟩,
  ⟨"134", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"135", "Social S…", false, []⟩,
  ⟨"136", "Road Rac…", true, []⟩,
  ⟨"137", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"138", "Charitie…", false, []⟩,
  ⟨"139", "Occupati…", true, ["- rev. 201…"]⟩,
  ⟨"14", "Motor Ve…", false, []⟩,
  ⟨"140", "Pension …", true, ["- rev. 201…"]⟩,
  ⟨"141", "Social S…", false, []⟩,
  ⟨"142", "Police a…", false, ["Art. 3 a…", "Sch. 2 a…"]⟩,
  ⟨"143", "Police S…", false, []⟩,
  ⟨"144", "Health a…", false, []⟩,
  ⟨"145", "Establis…", false, []⟩,
  ⟨"146", "Health a…", false, []⟩
]
private def catalogueNumbers : List String := ["10", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "11", "110", "111", "112", "113", "114", "115", "120", "121", "122", "123", "127", "128", "129", "130", "132", "133", "134", "135", "138", "139", "14", "140", "141", "142", "143", "144", "145", "146"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
