import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Horse Br…", true, ["- rev. 196…"]⟩,
  ⟨"10", "National…", true, ["- rev. 199…"]⟩,
  ⟨"100", "Movement…", true, ["- rev. 198…"]⟩,
  ⟨"101", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"102", "Public S…", true, ["- rev. 197…"]⟩,
  ⟨"103", "Agricult…", true, ["- rev. 196…"]⟩,
  ⟨"104", "Local", true, []⟩,
  ⟨"105", "Motorway…", false, ["- re-enact…"]⟩,
  ⟨"106", "Motor Ve…", false, []⟩,
  ⟨"107", "Voluntar…", true, ["- rev. 196…"]⟩,
  ⟨"108", "Heating,…", true, ["- rev. 197…"]⟩,
  ⟨"109", "External…", true, ["- rev. 196…"]⟩,
  ⟨"11", "Ulster M…", false, []⟩,
  ⟨"110", "Local", true, []⟩,
  ⟨"111", "Subsidy …", false, ["Am. - 19…"]⟩,
  ⟨"112", "Sunday B…", true, ["- expired"]⟩,
  ⟨"113", "National…", true, ["- rev. 197…"]⟩,
  ⟨"114", "Agricult…", true, ["- rev. 197…"]⟩,
  ⟨"115", "Local", true, []⟩,
  ⟨"116", "Parliame…", true, ["- spent"]⟩,
  ⟨"117", "Local", true, []⟩,
  ⟨"118", "Local", true, []⟩,
  ⟨"119", "Local", true, []⟩,
  ⟨"12", "Primary …", true, ["- rev. 197…"]⟩,
  ⟨"120", "Local", true, []⟩,
  ⟨"121", "Teachers…", true, ["- rev. 196…"]⟩,
  ⟨"122", "Electora…", true, ["- spent"]⟩,
  ⟨"123", "Local", true, []⟩,
  ⟨"124", "Ionising…", true, ["- rev. 196…"]⟩,
  ⟨"125", "Laundry …", true, ["- rev. 196…"]⟩,
  ⟨"126", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"127", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"128", "Youth Em…", true, ["- rev. 196…"]⟩,
  ⟨"129", "Youth Em…", true, ["- spent"]⟩,
  ⟨"13", "Local", true, []⟩,
  ⟨"130", "Youth Em…", true, ["- spent"]⟩,
  ⟨"131", "Local", true, []⟩,
  ⟨"132", "Petty Se…", true, ["- spent"]⟩,
  ⟨"133", "Housing …", true, ["- spent"]⟩,
  ⟨"134", "Marketin…", true, ["- spent"]⟩,
  ⟨"135", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"136", "Agricult…", true, ["- rev. 196…"]⟩,
  ⟨"137", "Compulso…", true, ["- rev. 196…"]⟩,
  ⟨"138", "Institut…", true, ["- rev. 196…"]⟩,
  ⟨"139", "National…", true, ["- rev. 196…"]⟩,
  ⟨"14", "Local", true, []⟩,
  ⟨"140", "National…", true, ["- spent"]⟩,
  ⟨"141", "Voluntar…", true, ["- rev. 197…"]⟩,
  ⟨"142", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"143", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"144", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"145", "Baking W…", true, ["- rev. 196…"]⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "102", "103", "105", "106", "107", "108", "109", "11", "111", "113", "114", "116", "12", "121", "122", "124", "125", "126", "127", "128", "129", "130", "132", "133", "134", "135", "136", "137", "138", "139", "140", "141", "142", "143", "144", "145"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
