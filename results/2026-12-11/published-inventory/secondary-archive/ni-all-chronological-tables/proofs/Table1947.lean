import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "National…", true, ["- spent"]⟩,
  ⟨"100", "Furnitur…", true, ["- rev. 194…"]⟩,
  ⟨"101", "North Do…", true, ["- spent"]⟩,
  ⟨"102", "Governme…", true, ["- rev. 195…"]⟩,
  ⟨"103", "Training…", true, ["- rev. 194…"]⟩,
  ⟨"104", "Order de…", true, ["- spent"]⟩,
  ⟨"105", "Intoxica…", true, ["- expired"]⟩,
  ⟨"106", "Local", true, []⟩,
  ⟨"107", "Local", true, []⟩,
  ⟨"108", "Local", true, []⟩,
  ⟨"109", "Local", true, []⟩,
  ⟨"11", "Utility …", true, ["- rev. 194…"]⟩,
  ⟨"110", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"111", "Local", true, []⟩,
  ⟨"112", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"113", "Factorie…", true, ["- rev. 196…"]⟩,
  ⟨"114", "Teachers…", true, ["- spent"]⟩,
  ⟨"115", "Teachers…", true, ["- spent"]⟩,
  ⟨"116", "Teachers…", true, ["- spent"]⟩,
  ⟨"117", "Public E…", true, ["- spent"]⟩,
  ⟨"118", "Dangerou…", true, ["- rev. 198…"]⟩,
  ⟨"119", "Housing …", true, ["- spent"]⟩,
  ⟨"12", "Factorie…", false, []⟩,
  ⟨"120", "Local", true, []⟩,
  ⟨"121", "Factorie…", false, ["Regs. 1,…"]⟩,
  ⟨"122", "Boot and…", true, ["- rev. 194…"]⟩,
  ⟨"123", "Housing …", true, ["- spent"]⟩,
  ⟨"124", "Superann…", true, ["- rev. 196…"]⟩,
  ⟨"125", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"126", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"127", "National…", true, ["- spent"]⟩,
  ⟨"128", "Lough Br…", true, ["- spent"]⟩,
  ⟨"129", "Illegiti…", true, ["- rev. 196…"]⟩,
  ⟨"13", "Family A…", true, ["- spent"]⟩,
  ⟨"130", "Nursery …", true, ["- rev. 194…"]⟩,
  ⟨"131", "Public H…", true, ["- spent"]⟩,
  ⟨"132", "Local", true, []⟩,
  ⟨"133", "Local", true, []⟩,
  ⟨"134", "Local", true, []⟩,
  ⟨"135", "Local", true, []⟩,
  ⟨"136", "Local", true, []⟩,
  ⟨"137", "National…", true, ["- spent"]⟩,
  ⟨"138", "The Stan…", true, ["- spent"]⟩,
  ⟨"139", "Public S…", true, ["- rev. 195…"]⟩,
  ⟨"14", "Malone T…", true, ["- expired"]⟩,
  ⟨"140", "Brush an…", true, ["- spent"]⟩,
  ⟨"141", "Colorado…", true, ["- rev. 198…"]⟩,
  ⟨"142", "Public H…", true, ["- rev. 195…"]⟩,
  ⟨"143", "Governme…", true, ["- expired"]⟩,
  ⟨"144", "Governme…", true, ["- rev. 196…"]⟩,
  ⟨"145", "Local", true, []⟩,
  ⟨"146", "Public H…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["10", "100", "101", "102", "103", "104", "105", "11", "110", "112", "113", "114", "115", "116", "117", "118", "119", "12", "121", "122", "123", "124", "125", "126", "127", "128", "129", "13", "130", "131", "137", "138", "139", "14", "140", "141", "142", "143", "144", "146"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent, .expired, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .spent] := by decide +kernel
