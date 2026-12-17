import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"100", "Children…", true, ["- spent"]⟩,
  ⟨"101", "Feeding …", true, ["- spent"]⟩,
  ⟨"102", "Local", true, []⟩,
  ⟨"103", "Local Go…", true, ["- rev. 196…"]⟩,
  ⟨"104", "Further …", true, ["- rev. 195…"]⟩,
  ⟨"105", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"106", "Primary …", true, ["- rev. 196…"]⟩,
  ⟨"107", "Local", true, []⟩,
  ⟨"108", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"109", "Joint Nu…", true, ["- rev. 195…"]⟩,
  ⟨"11", "National…", true, ["- rev. 197…"]⟩,
  ⟨"110", "Local", true, []⟩,
  ⟨"111", "National…", true, ["- rev. 197…"]⟩,
  ⟨"112", "Lough an…", true, ["- spent"]⟩,
  ⟨"113", "Transfer…", true, ["- spent"]⟩,
  ⟨"114", "Transfer…", true, ["- spent"]⟩,
  ⟨"115", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"116", "Local", true, []⟩,
  ⟨"117", "Dry Clea…", true, ["- rev. 200…"]⟩,
  ⟨"118", "Local", true, []⟩,
  ⟨"119", "Local", true, []⟩,
  ⟨"12", "Local", true, []⟩,
  ⟨"120", "Retail B…", true, ["- rev. 195…"]⟩,
  ⟨"121", "Local", true, []⟩,
  ⟨"122", "Local", true, []⟩,
  ⟨"123", "Adoption…", true, ["- rev. 195…"]⟩,
  ⟨"124", "National…", true, ["- rev. 197…"]⟩,
  ⟨"125", "Motor Ca…", true, ["- rev. 195…"]⟩,
  ⟨"126", "Grammar …", true, ["- spent"]⟩,
  ⟨"127", "Utility …", true, ["- rev. 195…"]⟩,
  ⟨"128", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"129", "Petty Se…", true, ["- rev. 195…"]⟩,
  ⟨"13", "Local", true, []⟩,
  ⟨"130", "Children…", true, ["- rev. 197…"]⟩,
  ⟨"131", "National…", true, ["- rev. 195…"]⟩,
  ⟨"132", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"133", "Amdt. of…", true, ["- spent"]⟩,
  ⟨"134", "Livestoc…", true, ["- rev. 196…"]⟩,
  ⟨"135", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"136", "Governme…", true, ["- spent"]⟩,
  ⟨"137", "Northern…", true, ["- spent"]⟩,
  ⟨"138", "Petty Se…", true, ["- rev. 195…"]⟩,
  ⟨"139", "National…", true, ["- spent"]⟩,
  ⟨"14", "Health S…", true, ["- spent"]⟩,
  ⟨"140", "Training…", true, ["- expired"]⟩,
  ⟨"141", "Local", true, []⟩,
  ⟨"142", "Poisons …", true, ["- rev. 195…"]⟩,
  ⟨"143", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"144", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"145", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"146", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"147", "Mental H…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["10", "100", "101", "104", "105", "106", "108", "109", "11", "111", "112", "113", "114", "115", "117", "120", "123", "124", "125", "126", "128", "129", "130", "131", "132", "133", "134", "135", "136", "137", "138", "139", "14", "140", "142", "143", "144", "145", "146", "147"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .expired, .spent, .spent, .revocationRecorded, .spent, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent] := by decide +kernel
