import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Direct P…", false, []⟩,
  ⟨"10", "Health (…", false, []⟩,
  ⟨"100", "Recovery…", false, []⟩,
  ⟨"101", "Employer…", false, []⟩,
  ⟨"102", "Health a…", false, []⟩,
  ⟨"103", "Health a…", false, []⟩,
  ⟨"104", "Health a…", false, []⟩,
  ⟨"105", "The Supe…", false, []⟩,
  ⟨"106", "Regulati…", false, []⟩,
  ⟨"107", "Financia…", false, []⟩,
  ⟨"108", "Coronavi…", false, []⟩,
  ⟨"109", "Health a…", false, []⟩,
  ⟨"11", "Health P…", false, []⟩,
  ⟨"110", "Pension …", false, []⟩,
  ⟨"111", "Guarante…", false, []⟩,
  ⟨"112", "Schools …", false, []⟩,
  ⟨"113", "A6 Castl…", false, []⟩,
  ⟨"114", "Road Rac…", true, []⟩,
  ⟨"115", "Occupati…", false, []⟩,
  ⟨"116", "Pharmace…", false, []⟩,
  ⟨"117", "B3 Main …", false, []⟩,
  ⟨"118", "Road Rac…", true, []⟩,
  ⟨"119", "Road Rac…", true, []⟩,
  ⟨"12", "Health P…", false, []⟩,
  ⟨"120", "Social S…", false, []⟩,
  ⟨"121", "Occupati…", true, ["- rev. 202…"]⟩,
  ⟨"122", "Health P…", false, []⟩,
  ⟨"123", "Magistra…", false, []⟩,
  ⟨"124", "Valuatio…", false, []⟩,
  ⟨"125", "Rates (S…", false, []⟩,
  ⟨"126", "Public S…", false, []⟩,
  ⟨"127", "Waste (F…", false, []⟩,
  ⟨"128", "Allocati…", false, []⟩,
  ⟨"129", "Police S…", false, []⟩,
  ⟨"13", "Rates (A…", false, []⟩,
  ⟨"130", "Coronavi…", true, ["- rev. 202…"]⟩,
  ⟨"131", "Withdraw…", false, []⟩,
  ⟨"132", "Welfare …", false, []⟩,
  ⟨"133", "Licensin…", false, []⟩,
  ⟨"134", "Teachers…", false, []⟩,
  ⟨"135", "Employme…", true, ["- rev. 202…"]⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "11", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "12", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "13", "130", "132", "133", "134", "135"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
