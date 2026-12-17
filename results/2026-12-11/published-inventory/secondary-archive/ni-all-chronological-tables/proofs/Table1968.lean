import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Labellin…", true, ["- rev. 197…"]⟩,
  ⟨"10", "Land Dev…", false, []⟩,
  ⟨"100", "Lough Ne…", true, ["- rev. 196…"]⟩,
  ⟨"101", "Lough Ne…", true, ["- rev. 196…"]⟩,
  ⟨"102", "Lough Ne…", true, ["- rev. 196…"]⟩,
  ⟨"103", "Fish and…", true, ["- rev. 198…"]⟩,
  ⟨"104", "Motor Ve…", true, ["- rev. 197…"]⟩,
  ⟨"105", "Local", true, []⟩,
  ⟨"106", "Diseases…", false, []⟩,
  ⟨"108", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"109", "National…", true, ["- spent"]⟩,
  ⟨"11", "Transpor…", false, []⟩,
  ⟨"110", "Registra…", true, ["- spent"]⟩,
  ⟨"111", "National…", true, ["- spent"]⟩,
  ⟨"112", "Readymad…", true, ["- rev. 197…"]⟩,
  ⟨"113", "Road Hau…", true, ["- rev. 196…"]⟩,
  ⟨"114", "Motor Ve…", true, ["- rev. 197…"]⟩,
  ⟨"115", "Road Ser…", true, ["- rev. 197…"]⟩,
  ⟨"116", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"117", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"118", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"119", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"12", "Coroners…", true, ["- rev. 197…"]⟩,
  ⟨"120", "Silage P…", true, ["- rev. 196…"]⟩,
  ⟨"121", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"122", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"123", "Local", true, []⟩,
  ⟨"124", "Superann…", false, []⟩,
  ⟨"125", "Roads (S…", true, ["- rev. 196…"]⟩,
  ⟨"126", "Roads (S…", false, ["Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"127", "Health S…", true, ["- spent"]⟩,
  ⟨"128", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"129", "Intoxica…", true, ["- expired"]⟩,
  ⟨"13", "Ice-Crea…", true, ["- rev. 200…"]⟩,
  ⟨"130", "Building…", false, []⟩,
  ⟨"131", "Building…", false, ["Am.- 197…", "Reg. 3 a…", "Sch. 2 s…"]⟩,
  ⟨"132", "Building…", true, ["- rev. 197…"]⟩,
  ⟨"133", "Building…", true, ["- rev. 197…"]⟩,
  ⟨"134", "Building…", true, ["- rev. 197…"]⟩,
  ⟨"135", "Pigs Mar…", false, []⟩,
  ⟨"136", "Registra…", true, ["- rev. 197…"]⟩,
  ⟨"137", "Local", true, []⟩,
  ⟨"138", "Health S…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "102", "103", "104", "106", "107", "108", "109", "11", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "12", "121", "122", "124", "125", "126", "127", "128", "129", "13", "130", "131", "132", "133", "134", "135", "136", "138"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .unmatchedNumber, .revocationRecorded, .spent, .noClassifiedEnding, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .spent, .expired, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
