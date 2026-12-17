import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"10", "Teachers…", false, []⟩,
  ⟨"100", "Industri…", false, []⟩,
  ⟨"101", "Petty Se…", false, []⟩,
  ⟨"102", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"103", "Royal Ul…", false, ["Reg. 8 a…"]⟩,
  ⟨"104", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"105", "Suppleme…", false, []⟩,
  ⟨"106", "Local", true, []⟩,
  ⟨"107", "Housing …", false, []⟩,
  ⟨"108", "Housing …", false, []⟩,
  ⟨"109", "National…", true, ["- spent"]⟩,
  ⟨"11", "Local", true, []⟩,
  ⟨"110", "National…", true, ["- rev. 197…"]⟩,
  ⟨"111", "Ministri…", false, []⟩,
  ⟨"112", "Local", true, []⟩,
  ⟨"113", "Landing …", true, ["- rev. 198…"]⟩,
  ⟨"114", "Local", true, []⟩,
  ⟨"115", "Housing …", false, []⟩,
  ⟨"116", "No Detai…", true, []⟩,
  ⟨"117", "College …", true, ["- rev. 197…"]⟩,
  ⟨"118", "Explosiv…", true, ["- rev. 201…"]⟩,
  ⟨"119", "Local", true, []⟩,
  ⟨"12", "Local", true, []⟩,
  ⟨"120", "Local", true, []⟩,
  ⟨"121", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"122", "Public H…", true, ["- rev. 197…"]⟩,
  ⟨"123", "Roads (S…", false, []⟩,
  ⟨"124", "Agricult…", false, []⟩,
  ⟨"125", "Teachers…", false, []⟩,
  ⟨"126", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"127", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"128", "Housing …", false, []⟩,
  ⟨"129", "Local", true, []⟩,
  ⟨"13", "Health S…", false, []⟩,
  ⟨"130", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"131", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"132", "Institut…", true, ["- rev. 197…"]⟩,
  ⟨"133", "Police C…", true, ["- rev. 198…"]⟩,
  ⟨"134", "Road Fre…", true, ["- rev. 197…"]⟩,
  ⟨"135", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"136", "Medicine…", false, []⟩,
  ⟨"137", "Roads (S…", false, ["Am. - 19…", "Sch. am.…", "Sch. rev…"]⟩,
  ⟨"138", "Local", true, []⟩,
  ⟨"139", "Industri…", false, []⟩,
  ⟨"14", "Local", true, []⟩,
  ⟨"140", "Industri…", false, []⟩,
  ⟨"141", "College …", true, ["- rev. 197…"]⟩,
  ⟨"142", "Poisons …", true, ["- spent"]⟩,
  ⟨"143", "Local", true, []⟩,
  ⟨"144", "Poisons …", true, ["- rev. 197…"]⟩,
  ⟨"145", "Registra…", true, ["- rev. 197…"]⟩,
  ⟨"146", "Housing …", false, []⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "102", "103", "104", "105", "107", "108", "109", "110", "111", "113", "115", "116", "117", "118", "121", "122", "123", "124", "125", "126", "127", "128", "13", "130", "131", "132", "133", "134", "137", "139", "140", "141", "142", "144", "145", "146"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
