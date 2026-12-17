import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Cheese (…", true, ["- rev. 197…"]⟩,
  ⟨"10", "Local", true, []⟩,
  ⟨"100", "Roads (S…", true, ["- spent"]⟩,
  ⟨"101", "Road Tra…", false, ["- rev. wit…"]⟩,
  ⟨"102", "Superann…", false, []⟩,
  ⟨"103", "Superann…", false, []⟩,
  ⟨"104", "Roads (S…", false, ["Am. - 19…", "Sch. 2 r…"]⟩,
  ⟨"105", "Coroners…", false, []⟩,
  ⟨"106", "Coroners…", true, ["- rev. 196…"]⟩,
  ⟨"107", "National…", true, ["- rev. 197…"]⟩,
  ⟨"108", "National…", true, ["- spent"]⟩,
  ⟨"109", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"11", "Game Pre…", true, ["- expired"]⟩,
  ⟨"110", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"111", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"112", "Local", true, []⟩,
  ⟨"113", "Local", true, []⟩,
  ⟨"114", "Local", true, []⟩,
  ⟨"115", "Drift Ne…", true, ["- spent"]⟩,
  ⟨"116", "Fishing …", true, ["- rev. 196…"]⟩,
  ⟨"117", "Fishing …", true, ["- rev. 196…"]⟩,
  ⟨"118", "Prohibit…", true, ["- rev. 196…"]⟩,
  ⟨"119", "Lead Pai…", true, ["- rev. 198…"]⟩,
  ⟨"12", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"120", "Accredit…", true, ["- rev. 197…"]⟩,
  ⟨"121", "Agricult…", false, []⟩,
  ⟨"122", "Physical…", true, ["- spent"]⟩,
  ⟨"123", "National…", true, ["- rev. 196…"]⟩,
  ⟨"124", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"125", "Factorie…", true, ["- rev. 199…"]⟩,
  ⟨"126", "Office a…", false, []⟩,
  ⟨"127", "Offices …", true, ["- rev. 198…"]⟩,
  ⟨"128", "Lough Br…", true, ["- spent"]⟩,
  ⟨"129", "National…", true, ["- rev. 197…"]⟩,
  ⟨"13", "Local", true, []⟩,
  ⟨"130", "National…", true, ["- spent"]⟩,
  ⟨"131", "National…", true, ["- spent"]⟩,
  ⟨"132", "Construc…", false, ["- rev. wit…"]⟩,
  ⟨"133", "Women an…", false, []⟩,
  ⟨"134", "Use of L…", false, []⟩,
  ⟨"135", "Ulster T…", true, ["- rev. 198…"]⟩,
  ⟨"136", "Housing …", true, ["- spent"]⟩,
  ⟨"137", "Factorie…", true, ["- rev. 198…"]⟩,
  ⟨"138", "Docks Ce…", false, ["- rev with…"]⟩,
  ⟨"139", "Seed Pot…", false, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["1", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "11", "110", "111", "115", "116", "117", "118", "119", "12", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "130", "131", "132", "133", "134", "135", "136", "137", "138", "139"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
