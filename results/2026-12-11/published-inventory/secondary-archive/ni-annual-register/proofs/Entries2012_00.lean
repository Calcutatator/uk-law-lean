import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Occupati…", false, []⟩,
  ⟨"10", "Local Go…", true, ["- rev. 201…"]⟩,
  ⟨"100", "Social S…", false, []⟩,
  ⟨"101", "Grange L…", false, []⟩,
  ⟨"102", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"103", "Shore Ro…", false, []⟩,
  ⟨"104", "Loopland…", false, []⟩,
  ⟨"105", "High Hed…", false, []⟩,
  ⟨"106", "Rates (S…", false, []⟩,
  ⟨"107", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"108", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"109", "Social S…", false, []⟩,
  ⟨"11", "Petroleu…", false, []⟩,
  ⟨"110", "Pensions…", false, []⟩,
  ⟨"111", "Recovery…", false, []⟩,
  ⟨"112", "Waste (F…", false, []⟩,
  ⟨"113", "Pension …", false, []⟩,
  ⟨"114", "Dog Cont…", false, []⟩,
  ⟨"115", "Pensions…", false, []⟩,
  ⟨"116", "Social S…", false, ["Arts. 3 …", "Art. 20 …", "Art. 21 …", "Arts. 22…"]⟩,
  ⟨"117", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"118", "Social S…", false, []⟩,
  ⟨"119", "Pensions…", false, []⟩,
  ⟨"12", "Plant Pr…", false, []⟩,
  ⟨"120", "Pensions…", false, ["Reg. 4 r…", "Reg. 6 r…", "Reg. 8 r…", "Reg. 13 …", "Regs. 15…", "Reg. 19 …", "Reg. 20 …"]⟩,
  ⟨"121", "Social S…", false, []⟩,
  ⟨"122", "Valuatio…", false, ["Reg. 5 a…"]⟩,
  ⟨"123", "Identifi…", true, ["- rev. 201…"]⟩,
  ⟨"124", "Pensions…", false, ["Pensions…"]⟩,
  ⟨"125", "Occupati…", false, []⟩,
  ⟨"126", "Teachers…", true, ["- rev. 201…"]⟩,
  ⟨"127", "Road Rac…", true, []⟩,
  ⟨"128", "Road Rac…", true, []⟩,
  ⟨"129", "College …", false, []⟩,
  ⟨"13", "Clean Ne…", false, []⟩,
  ⟨"130", "Food Hyg…", false, []⟩,
  ⟨"131", "Dogs (Am…", false, []⟩,
  ⟨"132", "Dog (Lic…", false, ["Reg. 7 r…", "Reg. 9A …", "Sch. 5 a…"]⟩,
  ⟨"133", "Plant He…", false, []⟩,
  ⟨"134", "Medicine…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

