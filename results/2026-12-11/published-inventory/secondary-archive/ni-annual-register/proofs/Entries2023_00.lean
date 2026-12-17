import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

