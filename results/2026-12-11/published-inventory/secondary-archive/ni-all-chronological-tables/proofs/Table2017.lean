import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Housing …", false, ["Reg. 5 a…"]⟩,
  ⟨"10", "General …", false, []⟩,
  ⟨"100", "Parking …", false, ["Art. 5 a…", "Art. 6 a…", "Art. 12 …"]⟩,
  ⟨"101", "Loading …", false, []⟩,
  ⟨"102", "Prohibit…", false, []⟩,
  ⟨"103", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"104", "Student …", false, []⟩,
  ⟨"105", "Industri…", false, []⟩,
  ⟨"106", "Roads (S…", false, []⟩,
  ⟨"107", "One-Way …", false, []⟩,
  ⟨"108", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"109", "Parking …", false, ["Art. 12 …", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"11", "Court of…", false, []⟩,
  ⟨"110", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"111", "Contract…", false, []⟩,
  ⟨"112", "Road Rac…", true, []⟩,
  ⟨"113", "Road Rac…", true, []⟩,
  ⟨"114", "Road Rac…", true, []⟩,
  ⟨"115", "Road Rac…", true, []⟩,
  ⟨"116", "Social S…", false, []⟩,
  ⟨"117", "Driving …", false, []⟩,
  ⟨"118", "Welfare …", false, []⟩,
  ⟨"119", "Marketin…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 14A…", "Reg. 15 …", "Reg. 27A…", "Reg. 27 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…", "Sch. 5 a…"]⟩,
  ⟨"12", "Judgment…", false, []⟩,
  ⟨"120", "Control …", false, ["Art. 2 r…", "Art. 3 r…"]⟩,
  ⟨"121", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"122", "Prohibit…", true, ["- rev. 202…"]⟩,
  ⟨"123", "Waiting …", true, ["- rev. 202…"]⟩,
  ⟨"124", "Ormeau R…", false, []⟩,
  ⟨"125", "Loading …", false, []⟩,
  ⟨"126", "Parking …", false, []⟩,
  ⟨"127", "Bus and …", false, []⟩,
  ⟨"128", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"129", "Parking …", false, []⟩,
  ⟨"13", "Single C…", false, ["Reg. 2 a…", "Reg. 12 …"]⟩,
  ⟨"130", "Loading …", false, ["Art. 4 s…", "Art. 5 a…", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…"]⟩,
  ⟨"131", "Roads (S…", false, []⟩,
  ⟨"132", "Parking …", false, []⟩,
  ⟨"133", "Taxis (L…", true, ["- rev. 201…"]⟩,
  ⟨"134", "Waiting …", false, []⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "11", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "12", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "13", "130", "131", "132", "133", "134"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
