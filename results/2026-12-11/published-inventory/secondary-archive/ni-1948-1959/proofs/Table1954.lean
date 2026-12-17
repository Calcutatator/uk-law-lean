import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Foyle Ar…", true, ["- rev. 196…"]⟩,
  ⟨"100", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"101", "Road Tra…", false, ["- rev. wit…"]⟩,
  ⟨"102", "Slaughte…", true, ["- rev. 196…"]⟩,
  ⟨"103", "Wholesal…", true, ["- rev. 195…"]⟩,
  ⟨"104", "Shirtmak…", true, ["- rev. 195…"]⟩,
  ⟨"105", "Londonde…", true, ["- spent"]⟩,
  ⟨"106", "Local", true, []⟩,
  ⟨"107", "Road Hau…", true, ["- rev. 197…"]⟩,
  ⟨"108", "General …", true, ["- rev. 195…"]⟩,
  ⟨"109", "Training…", true, ["- expired"]⟩,
  ⟨"11", "Aerated …", true, ["- rev. 195…"]⟩,
  ⟨"110", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"111", "Readymad…", true, ["- rev. 195…"]⟩,
  ⟨"112", "Rope, Tw…", true, ["- rev. 196…"]⟩,
  ⟨"113", "Wild Bir…", true, ["- expired"]⟩,
  ⟨"114", "National…", true, ["- rev. 197…"]⟩,
  ⟨"115", "National…", true, ["- rev. 197…"]⟩,
  ⟨"116", "Poisons …", false, ["- rev. 195…"]⟩,
  ⟨"117", "Flax (Ge…", false, ["- rev. 195…"]⟩,
  ⟨"118", "Royal Ul…", false, []⟩,
  ⟨"119", "Ulster S…", false, []⟩,
  ⟨"12", "Road Veh…", true, ["- rev. 197…"]⟩,
  ⟨"120", "Teachers…", true, ["- rev. 196…"]⟩,
  ⟨"121", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"122", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"123", "Wild Bir…", true, ["- expired."]⟩,
  ⟨"124", "Dressmak…", true, ["- rev. 195…"]⟩,
  ⟨"125", "Dressmak…", true, ["- rev. 196…"]⟩,
  ⟨"126", "Local", true, []⟩,
  ⟨"127", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"128", "Summary …", true, ["- spent"]⟩,
  ⟨"129", "Game Pre…", false, []⟩,
  ⟨"13", "Land Law…", true, ["- rev. 195…"]⟩,
  ⟨"130", "Electora…", true, ["- rev. 195…"]⟩,
  ⟨"131", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"132", "Electora…", true, ["- rev. 196…"]⟩,
  ⟨"133", "Local", true, []⟩,
  ⟨"134", "Marriage…", false, ["Regs. 1,…", "Sch. 1 s…"]⟩,
  ⟨"135", "Mid-Antr…", true, ["- spent"]⟩,
  ⟨"136", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"137", "Marketin…", true, ["- expired"]⟩,
  ⟨"138", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"139", "Prison (…", true, ["- rev. 195…"]⟩,
  ⟨"14", "Health S…", true, ["- rev. 196…"]⟩
]
private def catalogueNumbers : List String := ["10", "100", "101", "102", "103", "104", "105", "107", "108", "11", "110", "111", "112", "113", "114", "115", "116", "118", "119", "12", "120", "121", "122", "123", "124", "125", "127", "128", "129", "13", "130", "131", "132", "134", "135", "136", "137", "138", "139", "14"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
