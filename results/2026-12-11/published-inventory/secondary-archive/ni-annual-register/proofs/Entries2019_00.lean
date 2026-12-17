import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded] := by decide +kernel

