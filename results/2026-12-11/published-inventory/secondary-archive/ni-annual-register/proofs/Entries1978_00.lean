import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"100", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"101", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"102", "Social S…", false, ["Am. - 19…", "Reg. 1 r…", "Reg. 2 r…"]⟩,
  ⟨"103", "Pensions…", false, []⟩,
  ⟨"104", "Compensa…", false, []⟩,
  ⟨"105", "Social S…", false, ["Am. - 19…", "Reg. 1A …", "Reg. 2 a…", "Reg. 2 r…", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 m…", "Sch. 3 a…"]⟩,
  ⟨"106", "Child Be…", true, ["- rev. 198…"]⟩,
  ⟨"107", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"108", "Social S…", false, ["Reg. 1 a…", "Reg. 2 r…", "Regs. 3,…"]⟩,
  ⟨"109", "Local", true, []⟩,
  ⟨"11", "Pharmacy…", false, []⟩,
  ⟨"110", "Local", true, []⟩,
  ⟨"111", "Seed Pot…", true, ["- rev. 197…"]⟩,
  ⟨"112", "Antioxid…", true, ["- rev. 199…"]⟩,
  ⟨"113", "Option M…", false, []⟩,
  ⟨"114", "Social S…", false, ["Applied …", "Am. - 19…", "Reg. 1 a…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 5A …", "Reg. 6 a…", "Reg. 7 r…", "Reg. 9 a…", "Reg. 11 …", "Reg. 12 …", "Reg. 12A…", "Reg. 13 …", "Reg. 14 …", "Reg. 15A…", "Reg. 16 …", "Reg. 18 …", "Sch. ren…", "Sch. 1 i…"]⟩,
  ⟨"115", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"116", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"117", "Pensions…", true, ["- rev. 198…"]⟩,
  ⟨"118", "Local", true, []⟩,
  ⟨"119", "Local", true, []⟩,
  ⟨"12", "Poisons …", false, []⟩,
  ⟨"120", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"121", "Occupati…", false, []⟩,
  ⟨"122", "Weight a…", true, ["- rev. 198…"]⟩,
  ⟨"123", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"124", "Local", true, []⟩,
  ⟨"125", "Local", true, []⟩,
  ⟨"126", "Weights …", true, ["- rev. 199…"]⟩,
  ⟨"127", "Local", true, []⟩,
  ⟨"128", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"129", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"13", "Local", true, []⟩,
  ⟨"130", "Forestry…", false, []⟩,
  ⟨"131", "Industri…", false, ["Am. - SI…", "Appl. wi…", "Reg. 4 s…", "Sch. 1 a…"]⟩,
  ⟨"132", "Industri…", false, []⟩,
  ⟨"133", "Agricult…", false, []⟩,
  ⟨"134", "Property…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .local, .local, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

