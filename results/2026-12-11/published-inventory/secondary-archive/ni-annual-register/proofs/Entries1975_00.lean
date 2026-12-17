import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Housing …", false, []⟩,
  ⟨"10", "Misuse o…", true, ["- rev. 197…"]⟩,
  ⟨"100", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"101", "Social S…", false, ["Am. - 19…", "Reg. 2 a…"]⟩,
  ⟨"102", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"103", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"104", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"105", "Social S…", false, ["Am. - 19…"]⟩,
  ⟨"106", "Social S…", false, ["Reg. 3 a…", "Reg. 5 a…", "Sch. am.…"]⟩,
  ⟨"107", "Social S…", false, ["Am. - 19…", "Reg. 1 a…", "Reg. 3B …", "Reg. 4 a…", "Reg. 5 a…", "Regs. 6,…"]⟩,
  ⟨"108", "Social S…", false, ["Am. - 19…", "Appl. wi…", "Reg. 1 a…", "Reg. 2 a…", "Regs. 4 …", "Reg. 6 a…", "Reg. 6 r…"]⟩,
  ⟨"109", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"11", "Baking W…", true, ["- rev. 197…"]⟩,
  ⟨"110", "Social S…", false, []⟩,
  ⟨"111", "Councill…", true, ["- rev. 197…"]⟩,
  ⟨"112", "Building…", true, ["- rev. 197…"]⟩,
  ⟨"113", "Social S…", false, ["Am.- 197…", "Appl. wi…", "Saved. -…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 a…", "Reg. 7A …", "Reg. 7B …", "Reg. 7C …", "Reg. 8 a…", "Reg. 8A …", "Reg. 8B …", "Reg. 8C …", "Regs. 8D…", "Reg. 8E …", "Reg. 8G …", "Reg. 9 a…", "Reg. 9 r…", "Reg. 9A …", "Reg. 9B …", "Reg. 9C …", "Reg. 9D …", "Reg. 9E …", "Reg. 9F …", "Reg. 10 …", "Sch. ins…", "Sch. am.…"]⟩,
  ⟨"114", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"115", "Northern…", true, ["- rev. 198…"]⟩,
  ⟨"116", "Salaries…", true, ["- rev. 197…"]⟩,
  ⟨"117", "Lands Tr…", true, ["- rev. 197…"]⟩,
  ⟨"118", "Northern…", true, ["- rev. 199…"]⟩,
  ⟨"119", "Local", true, []⟩,
  ⟨"12", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"120", "Northern…", true, ["- rev. 198…"]⟩,
  ⟨"121", "Northern…", true, ["- rev. 199…"]⟩,
  ⟨"122", "Northern…", true, ["- rev. 199…"]⟩,
  ⟨"123", "Northern…", true, ["- rev. 199…"]⟩,
  ⟨"124", "Medicine…", false, []⟩,
  ⟨"125", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"126", "Local", true, []⟩,
  ⟨"127", "Poultry …", true, ["- rev. 198…"]⟩,
  ⟨"128", "Local", true, []⟩,
  ⟨"129", "National…", true, ["- rev. 198…"]⟩,
  ⟨"13", "Social S…", false, []⟩,
  ⟨"130", "Local", true, []⟩,
  ⟨"131", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"132", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"133", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"134", "Planning…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

