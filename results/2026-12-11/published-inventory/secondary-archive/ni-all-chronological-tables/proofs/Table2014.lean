import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Common A…", false, ["- rev. wit…"]⟩,
  ⟨"10", "Deregula…", false, []⟩,
  ⟨"100", "Police A…", false, []⟩,
  ⟨"101", "Register…", false, []⟩,
  ⟨"102", "Social S…", false, []⟩,
  ⟨"103", "Secure T…", false, []⟩,
  ⟨"104", "Road Rac…", true, []⟩,
  ⟨"105", "Social S…", false, []⟩,
  ⟨"106", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"107", "Welfare …", false, ["Reg. 16 …", "Reg. 11 …", "Reg. 13 …", "Reg. 28 …", "Reg. 38 …", "Sch. 2 a…", "Sch. 4 a…"]⟩,
  ⟨"108", "Recovery…", false, []⟩,
  ⟨"109", "Road Rac…", true, []⟩,
  ⟨"11", "Infant F…", true, ["- rev. 202…"]⟩,
  ⟨"110", "Whole of…", false, []⟩,
  ⟨"111", "Safeguar…", false, []⟩,
  ⟨"112", "North Ci…", false, []⟩,
  ⟨"113", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"114", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"115", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"116", "Student …", true, ["- rev. 201…"]⟩,
  ⟨"117", "Controll…", false, []⟩,
  ⟨"118", "Planning…", false, []⟩,
  ⟨"119", "Road Rac…", true, []⟩,
  ⟨"12", "Magistra…", false, []⟩,
  ⟨"120", "Road Rac…", true, []⟩,
  ⟨"121", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"122", "Road Rac…", true, []⟩,
  ⟨"123", "Public S…", false, []⟩,
  ⟨"124", "Westlink…", false, []⟩,
  ⟨"125", "Tobacco …", false, []⟩,
  ⟨"126", "Council …", true, ["- rev. 202…"]⟩,
  ⟨"127", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"128", "Bus Lane…", false, []⟩,
  ⟨"129", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"13", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"130", "Road Rac…", true, []⟩,
  ⟨"131", "Attorney…", false, []⟩,
  ⟨"132", "Attorney…", false, []⟩,
  ⟨"133", "Social S…", false, []⟩,
  ⟨"134", "Police a…", false, []⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "11", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "12", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "13", "130", "131", "132", "133", "134"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
