import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Primary …", true, ["- rev. 196…"]⟩,
  ⟨"100", "Diseases…", true, ["- spent"]⟩,
  ⟨"101", "Packing …", true, ["- rev. 199…"]⟩,
  ⟨"102", "Conveyan…", true, ["- rev. 200…"]⟩,
  ⟨"103", "Welfare …", true, ["- rev. 195…"]⟩,
  ⟨"104", "General …", true, ["- rev. 195…"]⟩,
  ⟨"105", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"106", "Flax (Te…", true, ["- rev. 195…"]⟩,
  ⟨"107", "Family A…", true, ["- rev. 196…"]⟩,
  ⟨"108", "National…", true, ["- rev. 197…"]⟩,
  ⟨"109", "Importat…", true, ["- rev. 195…"]⟩,
  ⟨"11", "Importat…", true, ["- rev. 196…"]⟩,
  ⟨"110", "National…", true, ["- spent"]⟩,
  ⟨"111", "Great No…", true, ["- spent"]⟩,
  ⟨"112", "Juries P…", true, ["- rev. 195…"]⟩,
  ⟨"113", "Local", true, []⟩,
  ⟨"114", "Local", true, []⟩,
  ⟨"115", "Agricult…", true, ["- spent"]⟩,
  ⟨"116", "Transpor…", true, ["- spent"]⟩,
  ⟨"117", "Not prin…", true, []⟩,
  ⟨"118", "Transpor…", true, ["- spent"]⟩,
  ⟨"119", "Bacon In…", true, ["- expired"]⟩,
  ⟨"12", "Nursery …", true, ["- rev. 197…"]⟩,
  ⟨"120", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"121", "National…", true, ["- spent"]⟩,
  ⟨"122", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"123", "National…", true, ["- spent"]⟩,
  ⟨"124", "Tobacco …", true, ["- spent"]⟩,
  ⟨"125", "Cinemato…", true, ["- rev. 196…"]⟩,
  ⟨"126", "Electora…", true, ["- rev. 196…"]⟩,
  ⟨"127", "Aid to I…", false, ["- rev. wit…"]⟩,
  ⟨"128", "Agricult…", true, ["- expired"]⟩,
  ⟨"129", "Magazine…", true, ["- rev. 200…"]⟩,
  ⟨"13", "Handicap…", true, ["- rev. 195…"]⟩,
  ⟨"130", "Stores f…", true, ["- rev. 200…"]⟩,
  ⟨"131", "National…", true, ["- spent"]⟩,
  ⟨"132", "National…", true, ["- spent"]⟩,
  ⟨"133", "Agricult…", true, ["- spent"]⟩,
  ⟨"134", "Rate of …", true, ["- rev. 195…"]⟩,
  ⟨"135", "National…", true, ["- spent"]⟩,
  ⟨"136", "Belfast …", true, ["- spent"]⟩,
  ⟨"137", "Local", true, []⟩,
  ⟨"138", "Local", true, []⟩,
  ⟨"139", "Petroleu…", true, ["- rev. 197…"]⟩,
  ⟨"14", "National…", true, ["- rev. 195…"]⟩,
  ⟨"140", "Fishery …", true, ["- rev. 196…"]⟩,
  ⟨"141", "Public H…", true, ["- spent"]⟩,
  ⟨"142", "Retail B…", true, ["- rev. 195…"]⟩,
  ⟨"143", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"144", "Public H…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["10", "100", "101", "102", "103", "104", "105", "106", "108", "109", "11", "110", "111", "112", "116", "118", "119", "12", "120", "121", "122", "123", "124", "125", "126", "127", "129", "13", "130", "131", "132", "134", "135", "136", "139", "140", "141", "142", "143", "144"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .spent, .expired, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
