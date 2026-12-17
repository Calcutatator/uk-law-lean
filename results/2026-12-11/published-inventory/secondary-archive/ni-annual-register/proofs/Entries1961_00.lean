import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Northern…", true, ["- spent"]⟩,
  ⟨"10", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"100", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"101", "National…", true, ["- rev. 197…"]⟩,
  ⟨"102", "Housing …", true, ["- spent"]⟩,
  ⟨"103", "Training…", true, ["- rev. 197…"]⟩,
  ⟨"104", "Primary …", true, ["- rev. 197…"]⟩,
  ⟨"105", "Measurin…", true, ["- rev. 196…"]⟩,
  ⟨"106", "Summary …", true, ["- rev. 196…"]⟩,
  ⟨"107", "Housing …", true, ["- rev. 197…"]⟩,
  ⟨"108", "Housing …", true, ["- rev. 197…"]⟩,
  ⟨"109", "Poultry …", true, ["- rev. 196…"]⟩,
  ⟨"11", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"110", "Fluorine…", true, ["- rev. 198…"]⟩,
  ⟨"111", "Silage P…", true, ["- supersed…"]⟩,
  ⟨"112", "Cattle (…", true, ["- supersed…"]⟩,
  ⟨"113", "Laundry …", true, ["- rev. 196…"]⟩,
  ⟨"114", "Admissio…", true, ["- rev. 196…"]⟩,
  ⟨"115", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"116", "Industri…", false, []⟩,
  ⟨"117", "Road Veh…", true, ["- rev. 197…"]⟩,
  ⟨"118", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"119", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"12", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"120", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"121", "Housing …", true, ["- spent"]⟩,
  ⟨"122", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"123", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"124", "Rate of …", true, ["- rev. 196…"]⟩,
  ⟨"125", "Herbage …", true, ["- spent"]⟩,
  ⟨"126", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"127", "Local", true, []⟩,
  ⟨"128", "Local", true, []⟩,
  ⟨"129", "Local", true, []⟩,
  ⟨"13", "Motor Ve…", true, ["- rev. 196…"]⟩,
  ⟨"130", "Local", true, []⟩,
  ⟨"131", "Health S…", true, ["- spent"]⟩,
  ⟨"132", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"133", "Warble F…", true, ["- rev. 196…"]⟩,
  ⟨"134", "Baking W…", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .local, .local, .local, .revocationRecorded, .local, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

