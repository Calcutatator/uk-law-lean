import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Beef Car…", true, ["- rev. 200…"]⟩,
  ⟨"10", "Level Cr…", true, ["- rev. 201…"]⟩,
  ⟨"100", "One-Way …", true, ["- rev. 201…"]⟩,
  ⟨"101", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"102", "Social S…", false, []⟩,
  ⟨"103", "Road Rac…", true, []⟩,
  ⟨"104", "Legal Ad…", true, ["- rev. 199…"]⟩,
  ⟨"105", "Legal Ad…", false, ["Reg. 4 r…"]⟩,
  ⟨"106", "Legal Ad…", false, ["Reg. 3 r…", "Reg. 4 r…"]⟩,
  ⟨"107", "Legal Ai…", false, ["Reg. 2 a…", "Reg. 3 r…", "Reg. 4 r…"]⟩,
  ⟨"108", "Legal Ai…", false, []⟩,
  ⟨"109", "Taxes (R…", false, []⟩,
  ⟨"11", "Level Cr…", false, []⟩,
  ⟨"110", "Level Cr…", false, []⟩,
  ⟨"111", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"112", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"113", "Rates (R…", false, []⟩,
  ⟨"114", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"115", "North St…", false, []⟩,
  ⟨"116", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"117", "Electric…", false, []⟩,
  ⟨"118", "Overhead…", false, []⟩,
  ⟨"119", "Electric…", false, []⟩,
  ⟨"12", "Level Cr…", false, []⟩,
  ⟨"120", "Electric…", false, []⟩,
  ⟨"121", "Route U1…", false, []⟩,
  ⟨"122", "Road Rac…", true, []⟩,
  ⟨"123", "Road Rac…", true, []⟩,
  ⟨"124", "One-Way …", false, []⟩,
  ⟨"125", "Welfare …", false, ["Reg. 3 r…"]⟩,
  ⟨"126", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"127", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"128", "Legal Ai…", false, []⟩,
  ⟨"129", "Tourism …", false, []⟩,
  ⟨"13", "Level Cr…", false, []⟩,
  ⟨"130", "Food Pro…", true, ["- rev. 199…"]⟩,
  ⟨"131", "(Pelican…", true, ["- rev. 200…"]⟩,
  ⟨"132", "Road Hum…", true, ["- rev. 199…"]⟩,
  ⟨"133", "Traffic …", false, []⟩,
  ⟨"134", "Social S…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

