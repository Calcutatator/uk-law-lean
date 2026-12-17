import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"10", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"100", "Local", true, []⟩,
  ⟨"101", "Intoxica…", true, ["- expired"]⟩,
  ⟨"102", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"103", "Electric…", true, ["- spent"]⟩,
  ⟨"104", "Miscella…", true, ["- rev. 201…"]⟩,
  ⟨"105", "Miscella…", true, ["- rev. 199…"]⟩,
  ⟨"106", "Miscella…", true, ["- rev. 201…"]⟩,
  ⟨"107", "Linen an…", true, ["- rev. 198…"]⟩,
  ⟨"108", "Grammar …", true, ["- rev. 197…"]⟩,
  ⟨"109", "Diseases…", true, ["- rev. 197…"]⟩,
  ⟨"11", "Game Pre…", true, ["- expired"]⟩,
  ⟨"110", "Explosiv…", false, ["Regs. co…", "Am.- 197…", "Reg. 1 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 r…", "Reg. 10 …", "Reg. 11 …", "Sch. rev…", "Sch. am.…"]⟩,
  ⟨"111", "Royal Ul…", false, ["Am.- 197…"]⟩,
  ⟨"112", "Superann…", true, ["- spent"]⟩,
  ⟨"113", "Fire Ser…", true, ["- rev. 197…"]⟩,
  ⟨"114", "Local", true, []⟩,
  ⟨"115", "Local", true, []⟩,
  ⟨"116", "Local", true, []⟩,
  ⟨"117", "Local", true, []⟩,
  ⟨"118", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"119", "Brush an…", true, ["- rev. 197…"]⟩,
  ⟨"12", "Carcase …", true, ["- rev. 197…"]⟩,
  ⟨"120", "Brush an…", true, ["- spent"]⟩,
  ⟨"121", "Mines (N…", true, ["- rev. 198…"]⟩,
  ⟨"122", "Mines (M…", true, ["- rev. 201…"]⟩,
  ⟨"123", "Mines (M…", true, ["- rev. 201…"]⟩,
  ⟨"124", "Mines (R…", true, ["- rev. 201…"]⟩,
  ⟨"125", "Coal and…", true, ["- rev. 201…"]⟩,
  ⟨"126", "Coal and…", true, ["- rev. 199…"]⟩,
  ⟨"127", "Coal and…", true, ["- rev. 201…"]⟩,
  ⟨"128", "Coal and…", true, ["- rev. 201…"]⟩,
  ⟨"129", "Coal and…", true, ["- rev. 201…"]⟩,
  ⟨"13", "Colleges…", true, ["- rev. 199…"]⟩,
  ⟨"130", "Coal and…", false, ["- rev. 199…"]⟩,
  ⟨"131", "Coal and…", true, ["- rev. 201…"]⟩,
  ⟨"132", "Coal and…", true, ["- rev. 201…"]⟩,
  ⟨"133", "Coal and…", true, ["- rev. 201…"]⟩,
  ⟨"134", "Coal and…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .local, .expired, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .local, .local, .local, .local, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

