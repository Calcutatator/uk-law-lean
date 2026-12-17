import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Intercha…", true, ["- rev. 196…"]⟩,
  ⟨"100", "Health S…", true, ["- spent"]⟩,
  ⟨"101", "National…", true, ["- rev. 196…"]⟩,
  ⟨"102", "National…", true, ["- spent"]⟩,
  ⟨"103", "Health S…", true, ["- spent"]⟩,
  ⟨"104", "Public H…", true, ["- spent"]⟩,
  ⟨"105", "Land Law…", true, ["- rev. 195…"]⟩,
  ⟨"106", "Teachers…", true, ["- rev. 195…"]⟩,
  ⟨"107", "National…", true, ["- spent"]⟩,
  ⟨"108", "Dressmak…", true, ["- rev. 195…"]⟩,
  ⟨"109", "Utility …", true, ["- rev. 195…"]⟩,
  ⟨"11", "Housing …", true, ["- expired"]⟩,
  ⟨"110", "National…", true, ["- spent"]⟩,
  ⟨"111", "Housing …", true, ["- rev. 195…"]⟩,
  ⟨"112", "Control …", true, ["- rev. 195…"]⟩,
  ⟨"113", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"114", "Local", true, []⟩,
  ⟨"115", "Housing …", true, ["- expired"]⟩,
  ⟨"116", "Housing …", true, ["- expired"]⟩,
  ⟨"117", "National…", true, ["- rev. 197…"]⟩,
  ⟨"118", "Potatoes…", true, ["- rev. 196…"]⟩,
  ⟨"119", "Fertilis…", true, ["- rev. 195…"]⟩,
  ⟨"12", "Motor Ca…", true, ["- rev. 195…"]⟩,
  ⟨"120", "Dressmak…", true, ["- rev. 195…"]⟩,
  ⟨"121", "Local", true, []⟩,
  ⟨"122", "Newtowna…", true, ["- spent"]⟩,
  ⟨"123", "Ulster S…", false, ["Am.- 196…"]⟩,
  ⟨"124", "Teachers…", true, ["- rev. 195…"]⟩,
  ⟨"125", "Factorie…", false, []⟩,
  ⟨"126", "Maintena…", false, ["Am.- 198…"]⟩,
  ⟨"127", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"128", "Local", true, []⟩,
  ⟨"129", "National…", true, ["- rev. 197…"]⟩,
  ⟨"13", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"130", "Utility …", true, ["- rev. 195…"]⟩,
  ⟨"131", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"132", "Ulster T…", true, ["- spent"]⟩,
  ⟨"133", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"134", "Training…", true, ["- rev. 195…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .expired, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded] := by decide +kernel

