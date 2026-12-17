import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Rates (M…", false, []⟩,
  ⟨"10", "", false, ["Level Cr…"]⟩,
  ⟨"100", "Circular…", false, []⟩,
  ⟨"101", "Roads (S…", false, []⟩,
  ⟨"102", "Parking …", false, []⟩,
  ⟨"103", "", false, ["Parking …"]⟩,
  ⟨"104", "", false, ["Register…"]⟩,
  ⟨"105", "(C.7)", false, ["Period P…"]⟩,
  ⟨"106", "", false, ["Packagin…"]⟩,
  ⟨"107", "", false, ["Judicial…"]⟩,
  ⟨"108", "Road Rac…", true, []⟩,
  ⟨"109", "Road Rac…", true, []⟩,
  ⟨"11", "", false, ["Children…"]⟩,
  ⟨"110", "Road Rac…", true, []⟩,
  ⟨"111", "(C.8)", false, ["Welfare …"]⟩,
  ⟨"112", "", false, ["Child Su…"]⟩,
  ⟨"113", "Pensions…", true, ["- rev. 202…"]⟩,
  ⟨"114", "Grading …", false, []⟩,
  ⟨"115", "Parking …", false, []⟩,
  ⟨"116", "Road Rac…", true, []⟩,
  ⟨"117", "Occupati…", false, []⟩,
  ⟨"118", "Social S…", false, []⟩,
  ⟨"119", "Waiting …", false, []⟩,
  ⟨"12", "(C. 1)", false, ["Adoption…"]⟩,
  ⟨"120", "Road Rac…", true, []⟩,
  ⟨"121", "Road Rac…", true, []⟩,
  ⟨"122", "Police P…", false, []⟩,
  ⟨"123", "Taxi Dri…", false, []⟩,
  ⟨"124", "Motor Ve…", false, []⟩,
  ⟨"125", "Public S…", false, []⟩,
  ⟨"126", "Goods Ve…", false, []⟩,
  ⟨"127", "Taxis (T…", false, []⟩,
  ⟨"128", "Taxi Lic…", false, []⟩,
  ⟨"129", "Public S…", false, []⟩,
  ⟨"13", "", false, ["Guardian…"]⟩,
  ⟨"130", "Motor Ve…", false, []⟩,
  ⟨"131", "Teachers…", false, []⟩,
  ⟨"132", "Health a…", false, []⟩,
  ⟨"133", "Firefigh…", false, []⟩,
  ⟨"134", "Recovery…", false, []⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "11", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "12", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "13", "130", "131", "132", "133", "134"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
