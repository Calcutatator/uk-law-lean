import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Employme…", false, []⟩,
  ⟨"10", "Judicial…", false, []⟩,
  ⟨"100", "Footpath…", false, []⟩,
  ⟨"101", "Kernan R…", false, []⟩,
  ⟨"102", "Craigs R…", false, []⟩,
  ⟨"103", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"104", "Misuse o…", false, []⟩,
  ⟨"105", "Direct P…", false, []⟩,
  ⟨"106", "Mental C…", false, []⟩,
  ⟨"107", "Universa…", false, []⟩,
  ⟨"108", "Social S…", false, []⟩,
  ⟨"109", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"11", "County C…", false, []⟩,
  ⟨"110", "Rates (E…", false, []⟩,
  ⟨"111", "Business…", true, ["- rev. 202…"]⟩,
  ⟨"112", "Waste (F…", false, []⟩,
  ⟨"113", "Attorney…", false, []⟩,
  ⟨"114", "Taxis (P…", false, []⟩,
  ⟨"115", "Taxis (C…", false, []⟩,
  ⟨"116", "Census R…", false, []⟩,
  ⟨"117", "Northern…", false, []⟩,
  ⟨"118", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"119", "Universa…", false, ["Reg. 7 a…"]⟩,
  ⟨"12", "Seafarer…", false, []⟩,
  ⟨"120", "Local Go…", false, []⟩,
  ⟨"121", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"122", "Withdraw…", true, []⟩,
  ⟨"123", "Withdraw…", true, []⟩,
  ⟨"124", "Withdraw…", true, []⟩,
  ⟨"125", "Loans fo…", false, []⟩,
  ⟨"126", "Withdraw…", true, []⟩,
  ⟨"127", "Withdraw…", true, []⟩,
  ⟨"128", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"129", "Universa…", false, []⟩,
  ⟨"13", "Police S…", false, []⟩,
  ⟨"130", "Universa…", false, []⟩,
  ⟨"131", "Drought …", false, []⟩,
  ⟨"132", "Drought …", false, []⟩,
  ⟨"133", "Drought …", false, []⟩,
  ⟨"134", "Statutor…", false, []⟩,
  ⟨"135", "Salaries…", false, []⟩,
  ⟨"136", "Industri…", false, []⟩,
  ⟨"137", "Road Rac…", true, []⟩,
  ⟨"138", "Health P…", false, []⟩,
  ⟨"139", "Health P…", true, ["- rev. 202…"]⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "11", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "12", "120", "121", "125", "128", "129", "13", "130", "131", "132", "133", "134", "135", "136", "137", "138", "139"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
