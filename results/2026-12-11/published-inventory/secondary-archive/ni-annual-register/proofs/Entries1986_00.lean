import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Lough Er…", false, []⟩,
  ⟨"10", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"100", "Route UR…", false, []⟩,
  ⟨"101", "Belfast …", false, []⟩,
  ⟨"102", "One-Way …", false, []⟩,
  ⟨"103", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"104", "Route DR…", false, []⟩,
  ⟨"105", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"106", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"107", "Mental H…", false, []⟩,
  ⟨"108", "Credit U…", false, []⟩,
  ⟨"109", "Holywood…", false, []⟩,
  ⟨"11", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"110", "Coarse F…", true, ["- rev. 198…"]⟩,
  ⟨"111", "Angling …", true, ["- rev. 198…"]⟩,
  ⟨"112", "Drift Ne…", true, ["- rev. 198…"]⟩,
  ⟨"113", "Grasslan…", false, ["Arts. 2,…", "Arts. 5A…", "Sch. 2 s…"]⟩,
  ⟨"114", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"115", "Level Cr…", true, ["- rev. 198…"]⟩,
  ⟨"116", "Animals …", false, []⟩,
  ⟨"117", "One-Way …", false, []⟩,
  ⟨"118", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"119", "Importat…", true, ["- rev. 198…"]⟩,
  ⟨"12", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"120", "Industri…", false, []⟩,
  ⟨"121", "Road Rac…", true, []⟩,
  ⟨"122", "Road Rac…", true, []⟩,
  ⟨"123", "Road Tra…", true, ["- rev. 198…"]⟩,
  ⟨"124", "Betting,…", false, []⟩,
  ⟨"125", "Gaming M…", false, ["Reg. 2 a…", "Sch. For…"]⟩,
  ⟨"126", "Amusemen…", false, []⟩,
  ⟨"127", "Gaming M…", true, ["- rev. 200…"]⟩,
  ⟨"128", "Rules of…", false, []⟩,
  ⟨"129", "Credit U…", false, ["- rev with…"]⟩,
  ⟨"13", "Control …", false, []⟩,
  ⟨"130", "Credit U…", true, ["- rev. SI …"]⟩,
  ⟨"131", "Welfare …", false, []⟩,
  ⟨"132", "Companie…", false, []⟩,
  ⟨"133", "Magistra…", false, ["Rule 2 a…", "Rule 3 a…", "Rule 5 s…", "Rule 9 a…", "Sch. am.…"]⟩,
  ⟨"134", "Glen Vie…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

