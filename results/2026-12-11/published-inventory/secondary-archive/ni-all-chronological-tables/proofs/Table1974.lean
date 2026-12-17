import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Electric…", true, ["- rev. 197…"]⟩,
  ⟨"10", "Family I…", true, ["- expired"]⟩,
  ⟨"100", "Medicine…", false, ["- rev with…"]⟩,
  ⟨"101", "Seed Pot…", true, ["- spent"]⟩,
  ⟨"102", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"103", "Road Tra…", true, ["- spent"]⟩,
  ⟨"104", "Nursery …", true, ["- rev. 198…"]⟩,
  ⟨"105", "Primary …", true, ["- rev. 198…"]⟩,
  ⟨"106", "Independ…", false, []⟩,
  ⟨"107", "Secondar…", true, ["- rev. 198…"]⟩,
  ⟨"108", "Further …", true, ["- rev. 199…"]⟩,
  ⟨"109", "Motor Ca…", true, ["- rev. 199…"]⟩,
  ⟨"11", "Payment …", true, ["- rev. 198…"]⟩,
  ⟨"110", "County C…", false, []⟩,
  ⟨"111", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"112", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"113", "Legal Ad…", false, []⟩,
  ⟨"114", "Roads (T…", true, ["- spent"]⟩,
  ⟨"115", "Coroners…", false, ["Am.- 197…"]⟩,
  ⟨"116", "National…", true, ["- spent"]⟩,
  ⟨"117", "Shirtmak…", true, ["- rev. 197…"]⟩,
  ⟨"118", "Readymad…", true, ["- rev. 197…"]⟩,
  ⟨"119", "Health a…", true, ["- rev. 197…"]⟩,
  ⟨"12", "Waste Fo…", true, ["- rev. 200…"]⟩,
  ⟨"120", "Industri…", false, []⟩,
  ⟨"121", "Industri…", false, []⟩,
  ⟨"122", "Industri…", false, []⟩,
  ⟨"123", "Industri…", false, []⟩,
  ⟨"124", "Industri…", false, []⟩,
  ⟨"125", "Industri…", false, []⟩,
  ⟨"126", "Legal Ai…", false, []⟩,
  ⟨"127", "Legal Ai…", false, []⟩,
  ⟨"128", "Milk (Am…", true, ["- rev. 198…"]⟩,
  ⟨"129", "Housing …", false, []⟩,
  ⟨"13", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"130", "Housing …", false, []⟩,
  ⟨"131", "Housing …", false, []⟩,
  ⟨"132", "Housing …", false, []⟩,
  ⟨"133", "Housing …", false, []⟩,
  ⟨"134", "Institut…", true, ["- rev. 197…"]⟩,
  ⟨"135", "Local", true, []⟩,
  ⟨"136", "Workmen'…", true, ["- rev. 197…"]⟩,
  ⟨"137", "Teachers…", true, ["- spent"]⟩,
  ⟨"138", "National…", true, ["- spent"]⟩,
  ⟨"139", "Institut…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["101", "102", "103", "104", "105", "106", "107", "108", "109", "11", "110", "111", "112", "113", "115", "116", "117", "118", "119", "12", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "13", "130", "131", "132", "133", "134", "136", "137", "138", "139"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent] := by decide +kernel
