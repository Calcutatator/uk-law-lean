import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Compensa…", true, ["- spent"]⟩,
  ⟨"10", "Game Pre…", true, ["- expired"]⟩,
  ⟨"100", "Authoris…", true, ["- rev. 198…"]⟩,
  ⟨"101", "Contract…", true, ["- rev. 198…"]⟩,
  ⟨"102", "Authoris…", false, []⟩,
  ⟨"103", "Children…", false, []⟩,
  ⟨"104", "Goods Ve…", true, ["- rev. 198…"]⟩,
  ⟨"105", "Heavy Go…", true, ["- rev. 198…"]⟩,
  ⟨"106", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"107", "Rates (A…", true, ["- rev. 199…"]⟩,
  ⟨"108", "Level Cr…", true, ["- rev. 200…"]⟩,
  ⟨"109", "Risk of …", true, ["- rev. 197…"]⟩,
  ⟨"11", "Meat Ins…", true, ["- rev. 198…"]⟩,
  ⟨"110", "Local Go…", false, []⟩,
  ⟨"111", "Restrict…", true, ["- rev. 199…"]⟩,
  ⟨"112", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"113", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"114", "Medicine…", false, ["- rev. wit…"]⟩,
  ⟨"115", "Credit U…", true, ["- rev. 198…"]⟩,
  ⟨"116", "Welfare …", true, ["- rev. 197…"]⟩,
  ⟨"117", "Linen an…", true, ["- rev. 198…"]⟩,
  ⟨"118", "Local", true, []⟩,
  ⟨"119", "Local", true, []⟩,
  ⟨"12", "Magistra…", false, []⟩,
  ⟨"120", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"121", "Interest…", true, ["- rev. 197…"]⟩,
  ⟨"122", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"123", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"124", "Social S…", false, ["Am. - 19…"]⟩,
  ⟨"125", "Legal Ai…", true, ["- rev. 198…"]⟩,
  ⟨"126", "Friendly…", true, ["- rev. 198…"]⟩,
  ⟨"127", "Industri…", true, ["- spent"]⟩,
  ⟨"128", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"129", "Importat…", true, ["- rev. 198…"]⟩,
  ⟨"13", "Local", true, []⟩,
  ⟨"130", "Educatio…", true, ["- rev. 197…"]⟩,
  ⟨"131", "Insuranc…", true, ["- rev.1980…"]⟩,
  ⟨"132", "College …", true, ["- rev. 197…"]⟩,
  ⟨"133", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"134", "Foyle Ar…", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .expired, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

