import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Jurors (…", false, ["- rev. 199…"]⟩,
  ⟨"10", "National…", false, ["- rev. 196…"]⟩,
  ⟨"100", "Intermed…", true, ["- rev. 196…"]⟩,
  ⟨"101", "National…", false, ["Appl. wi…", "Mod. - 1…"]⟩,
  ⟨"102", "Marketin…", true, ["- expired"]⟩,
  ⟨"103", "Agricult…", true, ["- expired"]⟩,
  ⟨"104", "Local", true, []⟩,
  ⟨"105", "Coal (Re…", true, ["- spent"]⟩,
  ⟨"106", "Dressmak…", true, ["- rev. 196…"]⟩,
  ⟨"107", "Dressmak…", true, ["- rev. 196…"]⟩,
  ⟨"108", "National…", true, ["- spent"]⟩,
  ⟨"109", "National…", true, ["- rev. 197…"]⟩,
  ⟨"11", "National…", false, ["- rev. 197…"]⟩,
  ⟨"110", "Primary …", true, ["- rev. 195…"]⟩,
  ⟨"111", "Intermed…", true, ["- rev. 196…"]⟩,
  ⟨"112", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"113", "Admissio…", true, ["- rev. 196…"]⟩,
  ⟨"114", "National…", true, ["- spent"]⟩,
  ⟨"115", "Local", true, []⟩,
  ⟨"116", "Aerated …", true, ["- rev. 196…"]⟩,
  ⟨"117", "Local", true, []⟩,
  ⟨"118", "National…", true, ["- rev. 199…"]⟩,
  ⟨"119", "Local", true, []⟩,
  ⟨"12", "Welfare …", false, ["- rev. 195…"]⟩,
  ⟨"120", "National…", true, ["- rev. 196…"]⟩,
  ⟨"121", "Educatio…", true, ["- rev. 197…"]⟩,
  ⟨"122", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"123", "Importat…", true, ["- rev. 196…"]⟩,
  ⟨"124", "Further …", true, ["- rev. 196…"]⟩,
  ⟨"125", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"126", "Health S…", false, ["- rev. wit…"]⟩,
  ⟨"127", "Control …", true, ["- rev. 196…"]⟩,
  ⟨"128", "Institut…", true, ["- rev. 195…"]⟩,
  ⟨"129", "Coal (Re…", true, ["- spent"]⟩,
  ⟨"13", "Summary …", false, ["- rev. 198…"]⟩,
  ⟨"130", "National…", false, ["Appl. wi…", "Mod. - 1…"]⟩,
  ⟨"131", "National…", true, ["- spent"]⟩,
  ⟨"132", "National…", true, ["- rev. 196…"]⟩,
  ⟨"133", "National…", true, ["- spent"]⟩,
  ⟨"134", "Marketin…", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .expired, .local, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .revocationRecorded, .local, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .revocationRecorded] := by decide +kernel

