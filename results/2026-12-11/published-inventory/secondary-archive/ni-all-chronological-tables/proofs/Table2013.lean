import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Mussels …", false, ["Reg. 2 a…"]⟩,
  ⟨"10", "Roads (C…", false, ["Sch. 1 r…"]⟩,
  ⟨"100", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"101", "Road Rac…", true, []⟩,
  ⟨"102", "Attorney…", false, []⟩,
  ⟨"103", "Plant He…", false, []⟩,
  ⟨"104", "Transpor…", false, []⟩,
  ⟨"105", "Road Rac…", true, []⟩,
  ⟨"106", "Road Rac…", true, []⟩,
  ⟨"107", "Agricult…", true, ["- rev. 202…"]⟩,
  ⟨"108", "Health a…", false, []⟩,
  ⟨"109", "Whole of…", false, []⟩,
  ⟨"11", "Waiting …", false, []⟩,
  ⟨"110", "Road Rac…", true, []⟩,
  ⟨"111", "Waiting …", true, ["- rev. 202…"]⟩,
  ⟨"112", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"113", "Road Rac…", true, []⟩,
  ⟨"114", "Appointm…", false, []⟩,
  ⟨"115", "Goods Ve…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 s…", "Reg. 7 a…", "Reg. 8 s…", "Reg. 9 r…", "Reg. 11 …", "Reg. 12 …"]⟩,
  ⟨"116", "Renewabl…", false, []⟩,
  ⟨"117", "NI Poult…", false, []⟩,
  ⟨"118", "Scrapie …", false, []⟩,
  ⟨"119", "Prohibit…", false, []⟩,
  ⟨"12", "Energy P…", false, []⟩,
  ⟨"120", "Student …", true, ["- rev. 201…"]⟩,
  ⟨"121", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"122", "Animals …", true, ["- rev. 201…"]⟩,
  ⟨"123", "Loading …", false, []⟩,
  ⟨"124", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"125", "Justice …", false, []⟩,
  ⟨"126", "Criminal…", false, []⟩,
  ⟨"127", "Disposal…", false, []⟩,
  ⟨"128", "Educatio…", false, []⟩,
  ⟨"129", "Cycle Ro…", false, []⟩,
  ⟨"13", "Waiting …", false, []⟩,
  ⟨"130", "Roads (S…", false, ["Sch. 3 r…"]⟩,
  ⟨"131", "County C…", false, []⟩,
  ⟨"132", "County C…", true, ["- rev. 201…"]⟩,
  ⟨"133", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"134", "Road Rac…", true, []⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "11", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "12", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "13", "130", "131", "132", "133", "134"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding] := by decide +kernel
