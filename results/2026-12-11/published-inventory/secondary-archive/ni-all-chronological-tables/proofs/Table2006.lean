import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Control …", false, ["Reg. 7 a…"]⟩,
  ⟨"10", "Rules of…", false, []⟩,
  ⟨"100", "Employme…", false, []⟩,
  ⟨"101", "Employme…", false, []⟩,
  ⟨"102", "Castlewa…", false, []⟩,
  ⟨"103", "Health a…", false, []⟩,
  ⟨"104", "Social S…", false, []⟩,
  ⟨"105", "Animals …", true, ["- rev. 200…"]⟩,
  ⟨"106", "Optical …", false, []⟩,
  ⟨"107", "Potatoes…", true, ["- rev. 200…"]⟩,
  ⟨"108", "Guarante…", false, []⟩,
  ⟨"109", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"11", "Criminal…", false, []⟩,
  ⟨"110", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"111", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"112", "Local Go…", true, ["- rev. 200…"]⟩,
  ⟨"113", "Social S…", false, []⟩,
  ⟨"114", "Game Pre…", false, []⟩,
  ⟨"115", "Lord Cha…", false, []⟩,
  ⟨"116", "Food Lab…", true, ["- rev. 201…"]⟩,
  ⟨"117", "Legal Ad…", true, ["- rev. 200…"]⟩,
  ⟨"118", "Legal Ad…", false, []⟩,
  ⟨"119", "Legal Ai…", true, ["- rev. 200…"]⟩,
  ⟨"12", "Criminal…", false, []⟩,
  ⟨"120", "Occupati…", false, ["Reg. 2 a…"]⟩,
  ⟨"121", "Road Rac…", true, []⟩,
  ⟨"122", "Police S…", false, []⟩,
  ⟨"123", "Police S…", false, ["Sch. 1 r…"]⟩,
  ⟨"124", "Justice …", false, []⟩,
  ⟨"125", "Judicial…", false, []⟩,
  ⟨"126", "Judicial…", false, []⟩,
  ⟨"127", "Pensions…", false, []⟩,
  ⟨"128", "Social S…", false, ["Reg. 5 r…"]⟩,
  ⟨"129", "Road Rac…", true, []⟩,
  ⟨"13", "Loading …", false, []⟩,
  ⟨"130", "Road Rac…", true, []⟩,
  ⟨"131", "Workmen'…", true, ["- rev. 200…"]⟩,
  ⟨"132", "Occupati…", true, ["- rev. 200…"]⟩,
  ⟨"133", "Social S…", false, []⟩,
  ⟨"134", "Ardnoe A…", false, []⟩,
  ⟨"135", "Working …", false, ["- rev. wit…"]⟩,
  ⟨"136", "Travelli…", false, []⟩,
  ⟨"137", "Companie…", false, []⟩,
  ⟨"138", "Companie…", false, []⟩,
  ⟨"139", "Companie…", false, []⟩,
  ⟨"14", "Loading …", false, []⟩,
  ⟨"140", "Pensions…", false, []⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "103", "104", "105", "106", "107", "108", "109", "11", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "12", "120", "122", "123", "124", "125", "126", "127", "128", "131", "132", "133", "135", "136", "137", "138", "139", "140"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
