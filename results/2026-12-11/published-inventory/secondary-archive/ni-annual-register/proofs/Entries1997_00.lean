import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Buses (S…", false, []⟩,
  ⟨"10", "Temporar…", true, []⟩,
  ⟨"100", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"101", "Health a…", false, ["Reg. 4 a…"]⟩,
  ⟨"102", "Register…", true, ["- rev. 200…"]⟩,
  ⟨"103", "Back Str…", false, []⟩,
  ⟨"104", "Planning…", true, ["- rev. 200…"]⟩,
  ⟨"105", "Guarante…", false, []⟩,
  ⟨"106", "Railways…", true, ["- rev. 200…"]⟩,
  ⟨"107", "Rates (T…", true, ["- rev. 200…"]⟩,
  ⟨"108", "Eggs (Ma…", true, ["- rev. 200…"]⟩,
  ⟨"109", "Motor Ve…", false, []⟩,
  ⟨"11", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"110", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"111", "Dental C…", true, ["- rev. 199…"]⟩,
  ⟨"112", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"113", "Social S…", false, ["Regs. 3 …", "Reg. 21 …", "Regs. 22…"]⟩,
  ⟨"114", "Social S…", false, []⟩,
  ⟨"115", "Rates (R…", false, []⟩,
  ⟨"116", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"117", "Health a…", false, []⟩,
  ⟨"118", "Valuatio…", true, ["- rev. 200…"]⟩,
  ⟨"119", "Rates (R…", false, []⟩,
  ⟨"12", "Ports (L…", false, ["Art. 36 …"]⟩,
  ⟨"120", "Statutor…", true, ["- rev. 199…"]⟩,
  ⟨"121", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"122", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"123", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"124", "Pensions…", false, []⟩,
  ⟨"125", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"126", "Child Ma…", true, ["- rev. 200…"]⟩,
  ⟨"127", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"128", "Road Rac…", true, []⟩,
  ⟨"129", "Criminal…", false, []⟩,
  ⟨"13", "Hill Liv…", false, ["- rev. wit…"]⟩,
  ⟨"130", "Social S…", false, ["Reg. 8 r…"]⟩,
  ⟨"131", "Personal…", false, ["Reg. 2 r…"]⟩,
  ⟨"132", "Health a…", false, []⟩,
  ⟨"133", "Personal…", false, []⟩,
  ⟨"134", "Route U1…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

