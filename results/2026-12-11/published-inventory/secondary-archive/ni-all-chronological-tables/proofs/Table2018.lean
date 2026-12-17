import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Welfare …", false, []⟩,
  ⟨"10", "Parking …", false, []⟩,
  ⟨"100", "Enforcem…", false, []⟩,
  ⟨"101", "Magistra…", false, []⟩,
  ⟨"102", "Enforcem…", false, []⟩,
  ⟨"103", "Magistra…", false, []⟩,
  ⟨"104", "Quality …", false, []⟩,
  ⟨"105", "Student …", false, []⟩,
  ⟨"106", "Sea Fish…", false, ["Art. 2 a…", "Art. 8 a…"]⟩,
  ⟨"107", "Withdraw…", true, []⟩,
  ⟨"108", "Attorney…", false, []⟩,
  ⟨"109", "Rate Rel…", false, []⟩,
  ⟨"11", "Waiting …", false, []⟩,
  ⟨"110", "Attorney…", true, ["- rev. 202…"]⟩,
  ⟨"111", "Parking …", false, []⟩,
  ⟨"112", "Parking …", false, []⟩,
  ⟨"113", "Waiting …", false, []⟩,
  ⟨"114", "Parking …", false, []⟩,
  ⟨"115", "Rural Ne…", false, []⟩,
  ⟨"116", "Radioact…", false, []⟩,
  ⟨"117", "Hillsbor…", false, []⟩,
  ⟨"118", "Station …", false, []⟩,
  ⟨"119", "M1 Motor…", false, []⟩,
  ⟨"12", "Parking …", false, []⟩,
  ⟨"120", "C161 Der…", false, []⟩,
  ⟨"121", "Personal…", false, []⟩,
  ⟨"122", "Common A…", false, []⟩,
  ⟨"123", "Northern…", false, []⟩,
  ⟨"124", "Bus Lane…", false, ["Sch. 1 a…"]⟩,
  ⟨"125", "Bus Lane…", false, []⟩,
  ⟨"126", "Road Rac…", true, []⟩,
  ⟨"127", "Road Rac…", true, []⟩,
  ⟨"128", "Policing…", false, []⟩,
  ⟨"129", "Protecti…", false, []⟩,
  ⟨"13", "Woodtown…", false, []⟩,
  ⟨"130", "Whole of…", false, []⟩,
  ⟨"131", "Industri…", false, []⟩,
  ⟨"132", "Motor Ve…", false, []⟩,
  ⟨"133", "Road Rac…", true, []⟩,
  ⟨"134", "Road Rac…", true, []⟩,
  ⟨"135", "State Pe…", false, []⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "102", "103", "104", "105", "106", "108", "109", "11", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "12", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "13", "130", "131", "132", "133", "134", "135"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding] := by decide +kernel
