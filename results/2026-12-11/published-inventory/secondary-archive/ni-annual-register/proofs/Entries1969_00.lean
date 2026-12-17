import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"10", "Measurin…", true, ["- rev. 198…"]⟩,
  ⟨"100", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"101", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"102", "Local", true, []⟩,
  ⟨"103", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"104", "Metallif…", true, ["- spent"]⟩,
  ⟨"105", "Local", true, []⟩,
  ⟨"106", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"107", "Forestry…", false, []⟩,
  ⟨"108", "Postgrad…", true, ["- rev. 198…"]⟩,
  ⟨"109", "Brush an…", true, ["- rev. 197…"]⟩,
  ⟨"11", "Weights …", false, ["Reg. 2 a…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"110", "Brush an…", true, ["- rev. 197…"]⟩,
  ⟨"111", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"112", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"113", "Hotel Gr…", true, ["- rev. 201…"]⟩,
  ⟨"114", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"115", "Local", true, []⟩,
  ⟨"116", "Electric…", true, ["- spent"]⟩,
  ⟨"117", "Intoxica…", true, ["- expired"]⟩,
  ⟨"118", "Seed Pot…", true, ["- rev. 197…"]⟩,
  ⟨"119", "National…", true, ["- rev. 197…"]⟩,
  ⟨"12", "Local", true, []⟩,
  ⟨"120", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"121", "Importat…", true, ["- rev. 197…"]⟩,
  ⟨"122", "Local", true, []⟩,
  ⟨"123", "Local", true, []⟩,
  ⟨"124", "Local", true, []⟩,
  ⟨"125", "Local", true, []⟩,
  ⟨"126", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"127", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"128", "Goods Ve…", true, ["- rev. 198…"]⟩,
  ⟨"129", "Motor Ve…", false, ["Am.- 197…"]⟩,
  ⟨"13", "Accredit…", true, ["- rev. 196…"]⟩,
  ⟨"130", "Local", true, []⟩,
  ⟨"131", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"132", "Legal Ai…", false, []⟩,
  ⟨"133", "Local", true, []⟩,
  ⟨"134", "Welfare …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .spent, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .spent, .expired, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .local, .local, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .local, .noClassifiedEnding] := by decide +kernel

