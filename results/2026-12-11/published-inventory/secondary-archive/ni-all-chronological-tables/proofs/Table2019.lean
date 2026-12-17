import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Gas (Des…", false, []⟩,
  ⟨"10", "Human Me…", false, []⟩,
  ⟨"100", "Ballybee…", false, []⟩,
  ⟨"101", "Road Rac…", true, []⟩,
  ⟨"102", "Student …", false, []⟩,
  ⟨"103", "Parking …", false, []⟩,
  ⟨"104", "Prohibit…", true, ["- rev. 202…"]⟩,
  ⟨"105", "Parking …", false, []⟩,
  ⟨"106", "One-Way …", false, []⟩,
  ⟨"107", "Welfare …", false, []⟩,
  ⟨"108", "Agricult…", true, ["- rev. 202…"]⟩,
  ⟨"109", "Firefigh…", false, []⟩,
  ⟨"11", "Agricult…", false, []⟩,
  ⟨"110", "Food Hyg…", false, []⟩,
  ⟨"111", "Carriage…", false, ["Reg. 9 r…"]⟩,
  ⟨"112", "Planning…", false, []⟩,
  ⟨"113", "Road Rac…", true, []⟩,
  ⟨"114", "Road Rac…", true, []⟩,
  ⟨"115", "Occupati…", false, []⟩,
  ⟨"116", "Child Su…", true, ["- rev. 201…"]⟩,
  ⟨"117", "Healthy …", false, []⟩,
  ⟨"118", "Personal…", false, []⟩,
  ⟨"119", "Civil Le…", false, []⟩,
  ⟨"12", "Drivers'…", false, []⟩,
  ⟨"120", "Dundrod …", false, []⟩,
  ⟨"121", "Road Rac…", true, []⟩,
  ⟨"122", "Legal Ai…", false, []⟩,
  ⟨"123", "Magistra…", false, []⟩,
  ⟨"124", "Road Rac…", true, []⟩,
  ⟨"125", "Child Su…", true, ["- rev. 201…"]⟩,
  ⟨"126", "Roads (S…", false, []⟩,
  ⟨"127", "U1364 Ch…", false, []⟩,
  ⟨"128", "Parking …", false, []⟩,
  ⟨"129", "Taxis (B…", false, []⟩,
  ⟨"13", "Civil Le…", false, []⟩,
  ⟨"130", "Parking …", false, []⟩,
  ⟨"131", "Criminal…", false, []⟩,
  ⟨"132", "Salaries…", true, ["- rev. 202…"]⟩,
  ⟨"133", "Road Rac…", true, []⟩,
  ⟨"134", "Prohibit…", true, ["- rev. 202…"]⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "11", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "12", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "13", "130", "131", "132", "133", "134"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded] := by decide +kernel
