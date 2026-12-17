import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"10", "Rabies (…", false, []⟩,
  ⟨"100", "Asbestos…", false, ["- rev. wit…"]⟩,
  ⟨"101", "Planning…", false, ["Regs. re…"]⟩,
  ⟨"102", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"103", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"104", "Social S…", false, ["Reg. 1 r…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 s…", "Reg. 6 a…"]⟩,
  ⟨"105", "Social S…", false, []⟩,
  ⟨"106", "Social S…", false, []⟩,
  ⟨"107", "Occupati…", false, ["Reg. 3 r…"]⟩,
  ⟨"108", "Potatoes…", true, ["- rev. 200…"]⟩,
  ⟨"109", "Social S…", false, ["Reg. 4 r…", "Reg. 7 r…", "Reg. 9 r…"]⟩,
  ⟨"11", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"110", "Poultry …", false, []⟩,
  ⟨"111", "Road Rac…", true, []⟩,
  ⟨"112", "Roads (S…", false, ["Sch. 1 r…", "Sch. 2 r…", "Sch. 2 a…"]⟩,
  ⟨"113", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"114", "Personal…", false, []⟩,
  ⟨"115", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"116", "Rates (A…", false, []⟩,
  ⟨"117", "Roads (R…", false, []⟩,
  ⟨"118", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"119", "Transpor…", true, ["- rev. 200…"]⟩,
  ⟨"12", "Loading …", true, ["- rev. 200…"]⟩,
  ⟨"120", "Arable A…", false, ["- rev. wit…"]⟩,
  ⟨"121", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"122", "Employme…", false, []⟩,
  ⟨"123", "Off - St…", true, ["- rev. 200…"]⟩,
  ⟨"124", "Road Rac…", true, []⟩,
  ⟨"125", "Income -…", true, ["- rev. 200…"]⟩,
  ⟨"126", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"127", "Medicine…", false, []⟩,
  ⟨"128", "Cereal S…", true, ["- rev. 200…"]⟩,
  ⟨"129", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"13", "Off - St…", true, ["- rev. 200…"]⟩,
  ⟨"130", "Road Rac…", true, []⟩,
  ⟨"131", "Motor Ve…", false, []⟩,
  ⟨"132", "Medicine…", false, []⟩,
  ⟨"133", "Welfare …", false, ["Sch. Pt.…"]⟩,
  ⟨"134", "Pneumoco…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

