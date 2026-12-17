import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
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
  ⟨"134", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"135", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"136", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"137", "Game Pre…", true, ["- expired"]⟩,
  ⟨"138", "Game Pre…", true, ["- expired"]⟩,
  ⟨"139", "Local", true, []⟩,
  ⟨"14", "Local", true, []⟩,
  ⟨"140", "Landing …", true, ["- rev. 197…"]⟩,
  ⟨"141", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"142", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"143", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"144", "Intoxica…", true, ["- expired"]⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "11", "110", "112", "113", "114", "115", "116", "117", "118", "119", "12", "120", "121", "122", "123", "125", "126", "13", "132", "133", "134", "135", "136", "140", "141", "142", "143", "144"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired] := by decide +kernel
