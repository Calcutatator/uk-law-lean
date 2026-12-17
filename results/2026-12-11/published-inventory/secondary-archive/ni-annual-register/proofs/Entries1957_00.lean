import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Compulso…", true, ["- spent"]⟩,
  ⟨"100", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"101", "Aid to I…", true, ["- rev. 195…"]⟩,
  ⟨"102", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"103", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"104", "Supreme …", true, ["- rev. 198…"]⟩,
  ⟨"105", "Supreme …", true, ["- rev. 198…"]⟩,
  ⟨"106", "Laundry …", true, ["- rev. 195…"]⟩,
  ⟨"107", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"108", "National…", true, ["- rev. 196…"]⟩,
  ⟨"109", "Training…", true, ["- rev. 196…"]⟩,
  ⟨"11", "National…", true, ["- rev. 199…"]⟩,
  ⟨"110", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"111", "Supreme …", true, ["- rev. 195…"]⟩,
  ⟨"112", "Supreme …", true, ["- rev. 198…"]⟩,
  ⟨"113", "Motor Ve…", true, ["- rev. 197…"]⟩,
  ⟨"114", "Swine Fe…", true, ["- rev. 195…"]⟩,
  ⟨"115", "Superann…", true, ["- spent"]⟩,
  ⟨"116", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"117", "Local", true, []⟩,
  ⟨"118", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"119", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"12", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"120", "Further …", true, ["- rev. 195…"]⟩,
  ⟨"121", "Primary …", true, ["- rev. 196…"]⟩,
  ⟨"122", "Primary …", true, ["- rev. 195…"]⟩,
  ⟨"123", "Teachers…", true, ["- rev. 195…"]⟩,
  ⟨"124", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"125", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"126", "Handicap…", true, ["- rev. 195…"]⟩,
  ⟨"127", "Special …", true, ["- rev. 195…"]⟩,
  ⟨"128", "Blackfac…", true, ["- rev. 195…"]⟩,
  ⟨"129", "National…", true, ["- spent"]⟩,
  ⟨"13", "Family A…", false, ["Mod. - 1…"]⟩,
  ⟨"130", "Housing …", true, ["- spent"]⟩,
  ⟨"131", "National…", false, ["- rev. wit…"]⟩,
  ⟨"132", "Civil Au…", true, ["- spent"]⟩,
  ⟨"133", "Agricult…", false, []⟩,
  ⟨"134", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .local] := by decide +kernel

