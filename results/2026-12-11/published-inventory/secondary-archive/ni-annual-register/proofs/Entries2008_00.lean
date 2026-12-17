import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Moneymor…", false, []⟩,
  ⟨"10", "Parking …", false, ["Art. 1 r…", "Arts. 2-…", "Sch. 1 a…", "Sch. 1 r…"]⟩,
  ⟨"100", "Housing …", false, ["Reg. 2 a…", "Reg. 3 a…", "Sch. rev…", "Sch. am.…"]⟩,
  ⟨"101", "Housing …", false, []⟩,
  ⟨"102", "Housing …", false, []⟩,
  ⟨"103", "Housing …", false, []⟩,
  ⟨"104", "Pensions…", false, []⟩,
  ⟨"105", "Social S…", false, []⟩,
  ⟨"106", "Legal ad…", true, ["- rev. 200…"]⟩,
  ⟨"107", "Legal ad…", true, ["- rev. 200…"]⟩,
  ⟨"108", "Legal ai…", true, ["- rev. 200…"]⟩,
  ⟨"109", "Motor Ve…", false, []⟩,
  ⟨"11", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"110", "Medicine…", false, []⟩,
  ⟨"111", "Discreti…", false, []⟩,
  ⟨"112", "Social S…", false, ["Reg. 2 r…", "Reg. 4 r…"]⟩,
  ⟨"113", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"114", "Seeds (M…", false, ["- rev. wit…"]⟩,
  ⟨"115", "Workmen'…", false, []⟩,
  ⟨"116", "Occupati…", false, ["Reg. 2 a…", "Reg. 6 r…"]⟩,
  ⟨"117", "Occupati…", false, []⟩,
  ⟨"118", "Insolven…", false, []⟩,
  ⟨"119", "Child Su…", false, ["Reg. 2 r…"]⟩,
  ⟨"12", "Roshure …", false, []⟩,
  ⟨"120", "Social S…", false, []⟩,
  ⟨"121", "Social S…", false, []⟩,
  ⟨"122", "Medicine…", true, ["- rev. 200…"]⟩,
  ⟨"123", "Pensions…", false, []⟩,
  ⟨"124", "Rate Rel…", false, ["Sch. am.…"]⟩,
  ⟨"125", "Potatoes…", true, ["- rev. 200…"]⟩,
  ⟨"126", "Honey (A…", true, ["- rev. 201…"]⟩,
  ⟨"127", "Safeguar…", false, []⟩,
  ⟨"128", "Optical …", false, []⟩,
  ⟨"129", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"13", "Airports…", false, []⟩,
  ⟨"130", "Health a…", false, []⟩,
  ⟨"131", "Health S…", false, []⟩,
  ⟨"132", "Occupati…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 12 …", "Reg. 19 …"]⟩,
  ⟨"133", "Companie…", false, []⟩,
  ⟨"134", "Limited …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

