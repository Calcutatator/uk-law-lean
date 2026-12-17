import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "The Belf…", true, ["- expired"]⟩,
  ⟨"10", "Rate of …", true, ["- rev. 195…"]⟩,
  ⟨"100", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"101", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"102", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"103", "Training…", true, ["- rev. 195…"]⟩,
  ⟨"104", "Ryegrass…", true, ["- expired"]⟩,
  ⟨"105", "Ryegrass…", true, ["- expired"]⟩,
  ⟨"106", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"107", "Shirtmak…", true, ["- rev. 198…"]⟩,
  ⟨"108", "Wholesal…", true, ["- rev. 197…"]⟩,
  ⟨"109", "Sugar Co…", false, []⟩,
  ⟨"11", "Local", true, []⟩,
  ⟨"110", "Boot and…", false, []⟩,
  ⟨"111", "Local", true, []⟩,
  ⟨"112", "Advisory…", true, ["- spent"]⟩,
  ⟨"113", "Control …", true, ["- rev. 194…"]⟩,
  ⟨"114", "Utility …", true, ["- rev. 194…"]⟩,
  ⟨"115", "Health S…", true, ["- spent"]⟩,
  ⟨"116", "Health S…", true, ["- spent"]⟩,
  ⟨"117", "Health S…", true, ["- spent"]⟩,
  ⟨"118", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"119", "Probatio…", true, ["- spent"]⟩,
  ⟨"12", "Local", true, []⟩,
  ⟨"120", "Agricult…", true, ["- rev. 196…"]⟩,
  ⟨"121", "Bee Pest…", true, ["- rev. 194…"]⟩,
  ⟨"122", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"123", "County C…", true, ["- rev. 196…"]⟩,
  ⟨"124", "Local", true, []⟩,
  ⟨"125", "Local", true, []⟩,
  ⟨"126", "Local", true, []⟩,
  ⟨"127", "Local", true, []⟩,
  ⟨"128", "Housing …", true, ["- rev. 195…"]⟩,
  ⟨"129", "National…", false, ["Am.-1949…", "Saved - …"]⟩,
  ⟨"13", "Safeguar…", true, ["- spent"]⟩,
  ⟨"130", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"131", "State Ex…", true, ["- rev. 195…"]⟩,
  ⟨"132", "Certific…", true, ["- rev. 196…"]⟩,
  ⟨"133", "Bessbroo…", true, ["- spent"]⟩,
  ⟨"134", "Parliame…", true, ["- spent"]⟩,
  ⟨"135", "Motor Ve…", true, ["- expired"]⟩,
  ⟨"136", "Baking W…", false, []⟩,
  ⟨"137", "Laundry …", false, []⟩,
  ⟨"138", "Physical…", true, ["- rev. 196…"]⟩,
  ⟨"139", "Local", true, []⟩,
  ⟨"14", "Local", true, []⟩,
  ⟨"140", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"141", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"142", "Health S…", true, ["- spent"]⟩,
  ⟨"143", "Health S…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "102", "103", "104", "105", "107", "108", "109", "11", "110", "112", "113", "114", "115", "116", "117", "118", "119", "120", "121", "122", "123", "128", "129", "13", "130", "131", "132", "133", "134", "136", "137", "138", "140", "141", "142", "143"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .expired, .expired, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent] := by decide +kernel
