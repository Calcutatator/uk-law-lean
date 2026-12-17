import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Tubercul…", true, ["- rev. 199…"]⟩,
  ⟨"10", "Social S…", false, []⟩,
  ⟨"100", "Sex Disc…", false, []⟩,
  ⟨"101", "Social S…", false, []⟩,
  ⟨"102", "Local", true, []⟩,
  ⟨"103", "Supreme …", true, ["- supersed…"]⟩,
  ⟨"104", "Land Reg…", false, []⟩,
  ⟨"105", "Medicine…", false, []⟩,
  ⟨"106", "Medicine…", false, ["Art. 2 s…", "Art. 2 r…"]⟩,
  ⟨"107", "Compensa…", false, []⟩,
  ⟨"108", "Escallop…", true, ["- rev. 197…"]⟩,
  ⟨"109", "Foyle Ar…", true, ["- rev. 199…"]⟩,
  ⟨"11", "Rabies (…", false, ["- saved 19…"]⟩,
  ⟨"110", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"111", "No Detai…", true, []⟩,
  ⟨"112", "Northern…", true, ["- spent"]⟩,
  ⟨"113", "Rabies (…", false, ["Am. - 19…", "Art. 3 a…", "Art. 4 i…", "Art. 4C …", "Arts. 4B…", "Art. 5 a…", "Art. 6 a…", "Art. 7 a…", "Art. 8 a…", "Art. 12 …", "Art. 13 …", "Art. 14 …", "Sch. 2 a…", "Order ex…"]⟩,
  ⟨"114", "Fermanag…", false, []⟩,
  ⟨"115", "Londonde…", false, []⟩,
  ⟨"116", "Medicine…", false, []⟩,
  ⟨"117", "Interest…", true, ["- rev. 197…"]⟩,
  ⟨"118", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"119", "Social S…", false, []⟩,
  ⟨"12", "Child Be…", false, ["Sch. 1 a…"]⟩,
  ⟨"120", "Medicine…", false, []⟩,
  ⟨"121", "Industri…", false, []⟩,
  ⟨"122", "Northern…", true, ["- rev. 198…"]⟩,
  ⟨"123", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"124", "Cattle (…", false, []⟩,
  ⟨"125", "Fire Ser…", false, ["- rev. wit…"]⟩,
  ⟨"126", "Training…", false, ["Art. 2 a…", "Art. 4 s…", "Sch. sub…"]⟩,
  ⟨"127", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"128", "Explosiv…", false, ["Regs. Co…", "Regs. 3,…", "Sch. 1 a…", "Sch. 2, …"]⟩,
  ⟨"129", "Local", true, []⟩,
  ⟨"13", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"130", "Local", true, []⟩,
  ⟨"131", "Weights …", true, ["- rev. 199…"]⟩,
  ⟨"132", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"133", "House-Bu…", false, []⟩,
  ⟨"134", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .local, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .local, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local] := by decide +kernel

