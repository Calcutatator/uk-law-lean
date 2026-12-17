import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Number n…", true, []⟩,
  ⟨"10", "Local", true, []⟩,
  ⟨"100", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"101", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"102", "Ulster S…", false, []⟩,
  ⟨"103", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"104", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"105", "Local", true, []⟩,
  ⟨"106", "Local", true, []⟩,
  ⟨"107", "Local", true, []⟩,
  ⟨"108", "Not prin…", true, []⟩,
  ⟨"109", "Local", true, []⟩,
  ⟨"11", "Local", true, []⟩,
  ⟨"110", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"111", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"112", "Local", false, []⟩,
  ⟨"113", "Medicine…", false, []⟩,
  ⟨"114", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"115", "Local", true, []⟩,
  ⟨"116", "Petty Se…", true, ["- rev. 199…"]⟩,
  ⟨"117", "Not prin…", true, []⟩,
  ⟨"118", "Industri…", false, []⟩,
  ⟨"119", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"12", "Judgment…", false, []⟩,
  ⟨"120", "Animals …", true, ["- rev. 198…"]⟩,
  ⟨"121", "Riding E…", false, ["Reg. 4 s…"]⟩,
  ⟨"122", "Register…", false, []⟩,
  ⟨"123", "Dressmak…", true, ["- rev. w.e…"]⟩,
  ⟨"124", "Dressmak…", false, ["- rev. by …"]⟩,
  ⟨"125", "Not prin…", true, []⟩,
  ⟨"126", "Local", true, []⟩,
  ⟨"127", "Measurin…", true, ["- rev. 198…"]⟩,
  ⟨"128", "Wild Bir…", false, []⟩,
  ⟨"129", "Local", true, []⟩,
  ⟨"13", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"130", "Local", true, []⟩,
  ⟨"131", "Road Tra…", true, ["- rev. 198…"]⟩,
  ⟨"132", "Paper Bo…", true, ["- rev. 198…"]⟩,
  ⟨"133", "Paper Bo…", true, ["- rev. w.e…"]⟩,
  ⟨"134", "Births, …", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.italicWithoutClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .local, .local, .italicWithoutClassifiedEnding, .local, .local, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .local, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

