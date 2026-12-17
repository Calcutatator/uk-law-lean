import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Local", true, []⟩,
  ⟨"100", "Foyle Ar…", true, ["- rev. 196…"]⟩,
  ⟨"101", "Health S…", true, ["- spent"]⟩,
  ⟨"102", "Local", true, []⟩,
  ⟨"103", "National…", true, ["- spent"]⟩,
  ⟨"104", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"105", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"106", "Institut…", true, ["- rev. 195…"]⟩,
  ⟨"107", "Primary …", true, ["- rev. 195…"]⟩,
  ⟨"108", "Wholesal…", true, ["- rev. 196…"]⟩,
  ⟨"109", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"11", "Local", true, []⟩,
  ⟨"110", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"111", "National…", false, []⟩,
  ⟨"112", "National…", true, ["- rev. 196…"]⟩,
  ⟨"113", "Local Go…", true, ["- rev. 196…"]⟩,
  ⟨"114", "Foot-and…", true, ["- rev. 195…"]⟩,
  ⟨"115", "Pharmace…", true, ["- spent"]⟩,
  ⟨"116", "Resident…", true, ["- rev. 195…"]⟩,
  ⟨"117", "National…", true, ["- rev. 196…"]⟩,
  ⟨"118", "National…", true, ["- rev. 196…"]⟩,
  ⟨"119", "House to…", false, ["Am.- 195…"]⟩,
  ⟨"12", "Electora…", true, ["- rev. 195…"]⟩,
  ⟨"120", "Local", true, []⟩,
  ⟨"121", "Foyle Ar…", true, ["- rev. 196…"]⟩,
  ⟨"122", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"123", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"124", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"125", "Health a…", true, ["- spent"]⟩,
  ⟨"126", "Rural Di…", true, ["- spent"]⟩,
  ⟨"127", "Borough …", true, ["- spent"]⟩,
  ⟨"128", "Local", true, []⟩,
  ⟨"129", "Primary …", true, ["- rev. 196…"]⟩,
  ⟨"13", "Artifici…", true, ["- rev. 195…"]⟩,
  ⟨"130", "Children…", true, ["- rev. 197…"]⟩,
  ⟨"131", "Children…", true, ["- rev. 197…"]⟩,
  ⟨"132", "Training…", true, ["- rev. 199…"]⟩,
  ⟨"133", "National…", true, ["- spent"]⟩,
  ⟨"134", "National…", true, ["- rev. 197…"]⟩,
  ⟨"135", "Training…", true, ["- expired"]⟩,
  ⟨"136", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"137", "National…", true, ["- spent"]⟩,
  ⟨"138", "Trade Sc…", true, ["- rev. 195…"]⟩,
  ⟨"139", "National…", true, ["- rev. 196…"]⟩,
  ⟨"14", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"140", "National…", true, ["- spent"]⟩,
  ⟨"141", "National…", true, ["- rev. 196…"]⟩,
  ⟨"142", "Housing …", true, ["- rev. 195…"]⟩
]
private def catalogueNumbers : List String := ["100", "101", "103", "104", "105", "106", "107", "108", "109", "110", "112", "113", "115", "116", "117", "118", "119", "12", "121", "122", "123", "125", "126", "127", "129", "13", "130", "131", "132", "133", "134", "135", "136", "137", "138", "139", "14", "140", "141", "142"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .expired, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded] := by decide +kernel
