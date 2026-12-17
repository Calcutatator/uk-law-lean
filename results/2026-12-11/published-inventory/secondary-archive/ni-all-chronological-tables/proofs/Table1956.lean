import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Poor Per…", false, ["- rev. wit…"]⟩,
  ⟨"10", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"100", "Local", true, []⟩,
  ⟨"101", "Local", true, []⟩,
  ⟨"102", "Rope, Tw…", true, ["- rev. 195…"]⟩,
  ⟨"103", "Housing …", true, ["- expired"]⟩,
  ⟨"104", "Headage …", true, ["- expired"]⟩,
  ⟨"105", "Births, …", false, []⟩,
  ⟨"106", "Local Go…", true, ["- rev. 197…"]⟩,
  ⟨"107", "Local", true, []⟩,
  ⟨"108", "Housing …", true, ["- spent"]⟩,
  ⟨"109", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"11", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"110", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"111", "Local", true, []⟩,
  ⟨"112", "Local", true, []⟩,
  ⟨"113", "Summary …", true, ["- rev. 196…"]⟩,
  ⟨"114", "Voluntar…", true, ["- rev. 196…"]⟩,
  ⟨"115", "Pharmace…", true, ["- spent"]⟩,
  ⟨"116", "Process …", true, ["- rev. 196…"]⟩,
  ⟨"117", "Poisons …", true, ["- rev. 196…"]⟩,
  ⟨"118", "Poisons …", true, ["- spent"]⟩,
  ⟨"119", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"12", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"120", "Paper Bo…", true, ["- rev. 195…"]⟩,
  ⟨"121", "Workmen'…", true, ["- spent"]⟩,
  ⟨"122", "Family A…", true, ["- spent"]⟩,
  ⟨"123", "Malone T…", true, ["- expired"]⟩,
  ⟨"124", "Roads (S…", false, ["Am.- 195…", "Sch. 1 a…", "Sch. I r…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 r…"]⟩,
  ⟨"125", "Road Tra…", true, ["- spent"]⟩,
  ⟨"126", "National…", true, ["- rev. 196…"]⟩,
  ⟨"127", "Workmen'…", true, ["- rev. 196…"]⟩,
  ⟨"128", "Marketin…", true, ["- spent"]⟩,
  ⟨"129", "Belfast …", false, []⟩,
  ⟨"13", "National…", true, ["- rev. 195…"]⟩,
  ⟨"130", "Importat…", true, ["- rev. 195…"]⟩,
  ⟨"131", "Silage P…", true, ["- expired"]⟩,
  ⟨"132", "Weights …", true, ["- rev. 196…"]⟩,
  ⟨"133", "Marketin…", true, ["- expired"]⟩,
  ⟨"134", "Motor Ve…", true, ["- rev. 196…"]⟩,
  ⟨"135", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"136", "National…", true, ["- rev. 196…"]⟩,
  ⟨"137", "Local", true, []⟩,
  ⟨"138", "National…", true, ["- spent"]⟩,
  ⟨"139", "National…", true, ["- spent"]⟩,
  ⟨"14", "Dressmak…", true, ["- rev. 195…"]⟩,
  ⟨"140", "The Swin…", true, ["- rev. 195…"]⟩,
  ⟨"141", "Poor Per…", true, ["- rev. 196…"]⟩,
  ⟨"142", "Motor Ve…", false, ["- rev. wit…"]⟩,
  ⟨"143", "The Driv…", false, []⟩
]
private def catalogueNumbers : List String := ["1", "10", "102", "103", "105", "106", "108", "109", "11", "110", "113", "114", "115", "116", "117", "118", "119", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "130", "132", "133", "134", "135", "136", "138", "139", "14", "140", "141", "142", "143"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .expired, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
