import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Industri…", false, ["- rev. wit…"]⟩,
  ⟨"10", "Controll…", false, []⟩,
  ⟨"100", "North Co…", true, ["- rev. 198…"]⟩,
  ⟨"101", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"102", "Local Go…", false, []⟩,
  ⟨"103", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"104", "Registra…", true, ["- rev. 198…"]⟩,
  ⟨"105", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"106", "Sea-Fish…", true, ["- rev. 198…"]⟩,
  ⟨"107", "Animals …", true, ["- rev. 198…"]⟩,
  ⟨"108", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"109", "Local", true, []⟩,
  ⟨"11", "Controll…", false, []⟩,
  ⟨"110", "Retail B…", true, ["- spent"]⟩,
  ⟨"111", "Secondar…", true, ["- rev. 198…"]⟩,
  ⟨"112", "Primary …", true, ["- rev. 198…"]⟩,
  ⟨"113", "Handicap…", true, ["- rev. 198…"]⟩,
  ⟨"114", "Local Go…", false, ["- rev. wit…"]⟩,
  ⟨"115", "Not prin…", true, []⟩,
  ⟨"116", "Local", true, []⟩,
  ⟨"117", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"118", "Not prin…", true, []⟩,
  ⟨"119", "Milk Mar…", false, []⟩,
  ⟨"12", "One-Way …", false, []⟩,
  ⟨"120", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"121", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"122", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"123", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"124", "Administ…", false, []⟩,
  ⟨"125", "Not prin…", true, []⟩,
  ⟨"126", "Not prin…", true, []⟩,
  ⟨"127", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"128", "Social S…", false, []⟩,
  ⟨"129", "Local", true, []⟩,
  ⟨"13", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"130", "Prohibit…", false, []⟩,
  ⟨"131", "Boot and…", true, ["- rev. w.e…"]⟩,
  ⟨"132", "Firearms…", true, ["- rev. 199…"]⟩,
  ⟨"133", "Not prin…", true, []⟩,
  ⟨"134", "Not prin…", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .local, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .local, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding] := by decide +kernel

