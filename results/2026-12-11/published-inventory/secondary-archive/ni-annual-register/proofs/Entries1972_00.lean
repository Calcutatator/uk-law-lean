import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"10", "Teachers…", false, []⟩,
  ⟨"100", "Industri…", false, []⟩,
  ⟨"101", "Petty Se…", false, []⟩,
  ⟨"102", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"103", "Royal Ul…", false, ["Reg. 8 a…"]⟩,
  ⟨"104", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"105", "Suppleme…", false, []⟩,
  ⟨"106", "Local", true, []⟩,
  ⟨"107", "Housing …", false, []⟩,
  ⟨"108", "Housing …", false, []⟩,
  ⟨"109", "National…", true, ["- spent"]⟩,
  ⟨"11", "Local", true, []⟩,
  ⟨"110", "National…", true, ["- rev. 197…"]⟩,
  ⟨"111", "Ministri…", false, []⟩,
  ⟨"112", "Local", true, []⟩,
  ⟨"113", "Landing …", true, ["- rev. 198…"]⟩,
  ⟨"114", "Local", true, []⟩,
  ⟨"115", "Housing …", false, []⟩,
  ⟨"116", "No Detai…", true, []⟩,
  ⟨"117", "College …", true, ["- rev. 197…"]⟩,
  ⟨"118", "Explosiv…", true, ["- rev. 201…"]⟩,
  ⟨"119", "Local", true, []⟩,
  ⟨"12", "Local", true, []⟩,
  ⟨"120", "Local", true, []⟩,
  ⟨"121", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"122", "Public H…", true, ["- rev. 197…"]⟩,
  ⟨"123", "Roads (S…", false, []⟩,
  ⟨"124", "Agricult…", false, []⟩,
  ⟨"125", "Teachers…", false, []⟩,
  ⟨"126", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"127", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"128", "Housing …", false, []⟩,
  ⟨"129", "Local", true, []⟩,
  ⟨"13", "Health S…", false, []⟩,
  ⟨"130", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"131", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"132", "Institut…", true, ["- rev. 197…"]⟩,
  ⟨"133", "Police C…", true, ["- rev. 198…"]⟩,
  ⟨"134", "Road Fre…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .local, .noClassifiedEnding, .noClassifiedEnding, .spent, .local, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .local, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .local, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

