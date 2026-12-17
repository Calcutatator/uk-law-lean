import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Fertilis…", false, ["- rev. wit…"]⟩,
  ⟨"10", "Distress…", true, ["- spent"]⟩,
  ⟨"100", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"101", "Cattle (…", true, ["- supersed…"]⟩,
  ⟨"102", "Silage P…", true, ["- supersed…"]⟩,
  ⟨"103", "Local", true, []⟩,
  ⟨"104", "County C…", true, ["- rev. 196…"]⟩,
  ⟨"105", "Cattle H…", true, ["- supersed…"]⟩,
  ⟨"106", "Foyle Ar…", true, ["- rev. 196…"]⟩,
  ⟨"107", "Foyle Ar…", false, []⟩,
  ⟨"108", "Rope, Tw…", true, ["- rev. 196…"]⟩,
  ⟨"109", "Workmen'…", true, ["- supersed…"]⟩,
  ⟨"11", "Local", true, []⟩,
  ⟨"110", "County C…", false, []⟩,
  ⟨"111", "Road Veh…", true, ["- rev. 197…"]⟩,
  ⟨"112", "School H…", true, ["- spent"]⟩,
  ⟨"113", "Health S…", true, ["- spent"]⟩,
  ⟨"114", "County C…", true, ["- rev. 196…"]⟩,
  ⟨"115", "Transpor…", true, ["- spent"]⟩,
  ⟨"116", "Local", true, []⟩,
  ⟨"117", "Local", true, []⟩,
  ⟨"118", "Sugar Co…", true, ["- rev. 196…"]⟩,
  ⟨"119", "Colerain…", true, ["- spent"]⟩,
  ⟨"12", "Importat…", true, ["- expired"]⟩,
  ⟨"120", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"121", "Local", true, []⟩,
  ⟨"122", "Roads (S…", false, ["Am.- 196…"]⟩,
  ⟨"123", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"124", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"125", "Pharmace…", false, ["- rev. wit…"]⟩,
  ⟨"126", "Local", true, []⟩,
  ⟨"127", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"128", "Atrophic…", true, ["- rev. SI …"]⟩,
  ⟨"129", "Construc…", false, []⟩,
  ⟨"13", "Ionising…", false, []⟩,
  ⟨"130", "Construc…", true, ["- rev. 199…"]⟩,
  ⟨"131", "Construc…", false, ["- rev. wit…"]⟩,
  ⟨"132", "Construc…", true, ["- rev. 199…"]⟩,
  ⟨"133", "Brucello…", true, ["- rev. 196…"]⟩,
  ⟨"134", "Supreme …", true, ["- rev. 197…"]⟩,
  ⟨"135", "Supreme …", false, ["- rev. wit…"]⟩,
  ⟨"136", "Soft Dri…", true, ["- rev. 196…"]⟩,
  ⟨"137", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"138", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"139", "Marketin…", true, ["- spent"]⟩,
  ⟨"14", "Ionising…", false, []⟩,
  ⟨"140", "Milk Mar…", false, []⟩,
  ⟨"142", "Baking W…", true, ["- rev. 196…"]⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "104", "105", "106", "107", "108", "109", "110", "111", "112", "113", "114", "115", "118", "119", "120", "122", "123", "124", "125", "127", "128", "129", "13", "130", "131", "132", "133", "134", "135", "136", "137", "138", "139", "14", "140", "141", "142"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .unmatchedNumber, .revocationRecorded] := by decide +kernel
