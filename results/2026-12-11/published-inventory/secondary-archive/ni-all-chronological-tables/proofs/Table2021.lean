import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Covid-19…", false, ["Sch. am.…"]⟩,
  ⟨"10", "Health P…", false, ["Reg. 1 r…", "Reg. 2 r…", "Reg. 5 a…", "Pt. 1 re…", "Pt. 2 re…"]⟩,
  ⟨"100", "Withdraw…", true, []⟩,
  ⟨"101", "Mental H…", false, []⟩,
  ⟨"102", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"103", "Employme…", false, []⟩,
  ⟨"104", "Corporat…", false, []⟩,
  ⟨"105", "Social S…", false, []⟩,
  ⟨"106", "Corporat…", false, []⟩,
  ⟨"107", "Addressi…", false, []⟩,
  ⟨"108", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"109", "Health P…", false, []⟩,
  ⟨"11", "Alexandr…", false, []⟩,
  ⟨"110", "Rates (R…", false, []⟩,
  ⟨"111", "Rates (S…", false, []⟩,
  ⟨"112", "Employme…", false, []⟩,
  ⟨"113", "Public S…", false, []⟩,
  ⟨"114", "Departme…", false, []⟩,
  ⟨"115", "Damages …", false, []⟩,
  ⟨"116", "Rates (C…", false, []⟩,
  ⟨"117", "Health P…", false, []⟩,
  ⟨"118", "Housing …", false, []⟩,
  ⟨"119", "Rates (E…", true, ["- rev. 202…"]⟩,
  ⟨"12", "Prohibit…", false, ["Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"120", "Whole of…", false, []⟩,
  ⟨"121", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"122", "On-Stree…", false, []⟩,
  ⟨"123", "Road Rac…", true, []⟩,
  ⟨"124", "Lake Str…", false, []⟩,
  ⟨"125", "Common, …", false, []⟩,
  ⟨"126", "Dunbar L…", false, []⟩,
  ⟨"127", "Official…", false, []⟩,
  ⟨"128", "Parking …", false, ["Sch. 2 a…"]⟩,
  ⟨"129", "Rules of…", false, []⟩,
  ⟨"13", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"130", "Health P…", false, []⟩,
  ⟨"131", "Health P…", false, []⟩,
  ⟨"132", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"133", "Agricult…", true, ["- rev. 202…"]⟩,
  ⟨"134", "Rates (S…", true, ["- rev. 202…"]⟩,
  ⟨"135", "Crime an…", false, []⟩
]
private def catalogueNumbers : List String := ["1", "10", "101", "102", "103", "104", "105", "106", "107", "108", "109", "11", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "12", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "13", "130", "131", "132", "133", "134", "135"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
