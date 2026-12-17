import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Jurors (…", false, ["- rev. 199…"]⟩,
  ⟨"10", "National…", false, ["- rev. 196…"]⟩,
  ⟨"100", "Intermed…", true, ["- rev. 196…"]⟩,
  ⟨"101", "National…", false, ["Appl. wi…", "Mod. - 1…"]⟩,
  ⟨"102", "Marketin…", true, ["- expired"]⟩,
  ⟨"103", "Agricult…", true, ["- expired"]⟩,
  ⟨"104", "Local", true, []⟩,
  ⟨"105", "Coal (Re…", true, ["- spent"]⟩,
  ⟨"106", "Dressmak…", true, ["- rev. 196…"]⟩,
  ⟨"107", "Dressmak…", true, ["- rev. 196…"]⟩,
  ⟨"108", "National…", true, ["- spent"]⟩,
  ⟨"109", "National…", true, ["- rev. 197…"]⟩,
  ⟨"11", "National…", false, ["- rev. 197…"]⟩,
  ⟨"110", "Primary …", true, ["- rev. 195…"]⟩,
  ⟨"111", "Intermed…", true, ["- rev. 196…"]⟩,
  ⟨"112", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"113", "Admissio…", true, ["- rev. 196…"]⟩,
  ⟨"114", "National…", true, ["- spent"]⟩,
  ⟨"115", "Local", true, []⟩,
  ⟨"116", "Aerated …", true, ["- rev. 196…"]⟩,
  ⟨"117", "Local", true, []⟩,
  ⟨"118", "National…", true, ["- rev. 199…"]⟩,
  ⟨"119", "Local", true, []⟩,
  ⟨"12", "Welfare …", false, ["- rev. 195…"]⟩,
  ⟨"120", "National…", true, ["- rev. 196…"]⟩,
  ⟨"121", "Educatio…", true, ["- rev. 197…"]⟩,
  ⟨"122", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"123", "Importat…", true, ["- rev. 196…"]⟩,
  ⟨"124", "Further …", true, ["- rev. 196…"]⟩,
  ⟨"125", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"126", "Health S…", false, ["- rev. wit…"]⟩,
  ⟨"127", "Control …", true, ["- rev. 196…"]⟩,
  ⟨"128", "Institut…", true, ["- rev. 195…"]⟩,
  ⟨"129", "Coal (Re…", true, ["- spent"]⟩,
  ⟨"13", "Summary …", false, ["- rev. 198…"]⟩,
  ⟨"130", "National…", false, ["Appl. wi…", "Mod. - 1…"]⟩,
  ⟨"131", "National…", true, ["- spent"]⟩,
  ⟨"132", "National…", true, ["- rev. 196…"]⟩,
  ⟨"133", "National…", true, ["- spent"]⟩,
  ⟨"134", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"135", "Local", true, []⟩,
  ⟨"136", "Local", true, []⟩,
  ⟨"137", "Local Ed…", true, ["- spent"]⟩,
  ⟨"138", "Compulso…", true, ["- rev. 196…"]⟩,
  ⟨"139", "Tubercul…", true, ["- rev. 195…"]⟩,
  ⟨"14", "Betting …", false, ["Am. -195…"]⟩,
  ⟨"140", "O. conta…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "102", "103", "105", "106", "107", "108", "109", "11", "110", "111", "112", "113", "114", "116", "118", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "13", "130", "131", "132", "133", "134", "137", "138", "139", "14", "140"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .expired, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent] := by decide +kernel
