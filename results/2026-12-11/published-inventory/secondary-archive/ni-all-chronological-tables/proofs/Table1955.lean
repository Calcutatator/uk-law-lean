import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Licensin…", true, ["- spent"]⟩,
  ⟨"100", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"101", "National…", true, ["- rev. 196…"]⟩,
  ⟨"102", "Training…", true, ["- spent"]⟩,
  ⟨"103", "Acreage …", true, ["- spent"]⟩,
  ⟨"104", "Superann…", true, ["- spent"]⟩,
  ⟨"105", "Housing …", true, ["- expired"]⟩,
  ⟨"106", "Housing …", true, ["- spent"]⟩,
  ⟨"107", "Prison (…", true, ["- spent"]⟩,
  ⟨"108", "Compulso…", true, ["- rev. 195…"]⟩,
  ⟨"109", "Public H…", true, ["- spent"]⟩,
  ⟨"11", "Club Dut…", false, []⟩,
  ⟨"110", "Local", true, []⟩,
  ⟨"111", "Public S…", true, ["- rev. 196…"]⟩,
  ⟨"112", "Rate of …", true, ["- rev. 195…"]⟩,
  ⟨"113", "Motor Ve…", true, ["- rev. SI …"]⟩,
  ⟨"114", "Motor Ve…", true, ["- rev. 195…"]⟩,
  ⟨"115", "Royal Ul…", false, []⟩,
  ⟨"116", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"117", "National…", true, ["- rev. 197…"]⟩,
  ⟨"118", "Headage …", true, ["- expired"]⟩,
  ⟨"119", "Scorage …", true, ["- expired"]⟩,
  ⟨"12", "Foyle Ar…", true, ["- rev. 195…"]⟩,
  ⟨"120", "Silage P…", true, ["- expired"]⟩,
  ⟨"121", "Potato R…", true, ["- rev. 196…"]⟩,
  ⟨"122", "National…", true, ["- rev. 200…"]⟩,
  ⟨"123", "Scorage …", true, ["- expired"]⟩,
  ⟨"124", "Goods Ve…", true, ["- rev. 196…"]⟩,
  ⟨"125", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"126", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"127", "Transpor…", true, ["- rev. 199…"]⟩,
  ⟨"128", "Road Veh…", false, []⟩,
  ⟨"129", "Road Hau…", true, ["- rev. 195…"]⟩,
  ⟨"13", "National…", true, ["- rev. 195…"]⟩,
  ⟨"130", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"131", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"132", "Road Veh…", true, ["- rev. 195…"]⟩,
  ⟨"133", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"134", "Local", true, []⟩,
  ⟨"135", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"136", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"137", "Rope, Tw…", true, ["- rev. 195…"]⟩,
  ⟨"138", "Game (He…", true, ["- rev. 195…"]⟩,
  ⟨"139", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"14", "National…", true, ["- spent"]⟩,
  ⟨"140", "Rate of …", true, ["- rev. 195…"]⟩,
  ⟨"141", "Bacon In…", true, ["- expired"]⟩,
  ⟨"142", "Herbage …", true, ["- spent"]⟩,
  ⟨"143", "Marketin…", true, ["- expired"]⟩,
  ⟨"144", "Ryegrass…", true, ["- spent"]⟩,
  ⟨"145", "Rate of …", true, ["- rev. 195…"]⟩
]
private def catalogueNumbers : List String := ["10", "100", "101", "103", "104", "105", "106", "107", "109", "11", "111", "113", "114", "115", "116", "117", "118", "119", "12", "120", "121", "122", "124", "125", "126", "127", "128", "129", "13", "132", "133", "135", "137", "138", "139", "14", "141", "142", "144", "145"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .expired, .spent, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .expired, .expired, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .spent, .spent, .revocationRecorded] := by decide +kernel
