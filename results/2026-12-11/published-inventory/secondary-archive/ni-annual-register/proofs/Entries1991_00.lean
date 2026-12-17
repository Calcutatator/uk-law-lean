import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Misuse o…", true, ["- rev. 200…"]⟩,
  ⟨"10", "Farm Div…", false, []⟩,
  ⟨"100", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"101", "Public S…", true, ["- rev. 199…"]⟩,
  ⟨"102", "Passenge…", true, ["- rev. 199…"]⟩,
  ⟨"103", "Control …", false, ["Art. 2 r…"]⟩,
  ⟨"104", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"105", "Health a…", false, ["Regs. 2,…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 8 a…", "Reg. 8 r…", "Sch. rev…", "Sch. am.…", "Sch. 1 i…", "Sch. 1 s…"]⟩,
  ⟨"106", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"107", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"108", "Workmen'…", true, ["- rev. 199…"]⟩,
  ⟨"109", "Educatio…", false, []⟩,
  ⟨"11", "Havelock…", false, []⟩,
  ⟨"110", "Social S…", false, []⟩,
  ⟨"111", "Rates (R…", false, []⟩,
  ⟨"112", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"113", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"114", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"115", "Optical …", true, ["- rev. 199…"]⟩,
  ⟨"116", "Financia…", false, []⟩,
  ⟨"117", "Colleges…", false, []⟩,
  ⟨"118", "Grammar …", true, ["- rev. 199…"]⟩,
  ⟨"119", "Planning…", false, ["Reg. 2 a…", "Reg. 3 s…", "Reg. 4 a…", "Reg. 4A …", "Reg. 9 a…", "Reg. 9A …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14A…"]⟩,
  ⟨"12", "Export o…", false, []⟩,
  ⟨"120", "Pneumoco…", false, []⟩,
  ⟨"121", "County C…", true, ["- rev. 199…"]⟩,
  ⟨"122", "Magistra…", true, ["- rev. 199…"]⟩,
  ⟨"123", "Judgment…", true, ["- rev. 199…"]⟩,
  ⟨"124", "Coroners…", false, []⟩,
  ⟨"125", "Old Rout…", false, []⟩,
  ⟨"126", "Road Rac…", true, []⟩,
  ⟨"127", "Educatio…", false, []⟩,
  ⟨"128", "Plant He…", true, ["- rev. 199…"]⟩,
  ⟨"129", "Statutor…", false, []⟩,
  ⟨"13", "Electric…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 19 …", "Reg. 29 …", "Reg. 30 …", "Reg. 30A…", "Reg. 32 …", "Sch. 1 a…", "Sch. 2 i…", "Schs. 2,…"]⟩,
  ⟨"130", "General …", true, ["- rev. 199…"]⟩,
  ⟨"131", "Health a…", false, []⟩,
  ⟨"132", "Teachers…", true, ["- rev. 201…"]⟩,
  ⟨"133", "Route U6…", false, []⟩,
  ⟨"134", "Glengall…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

