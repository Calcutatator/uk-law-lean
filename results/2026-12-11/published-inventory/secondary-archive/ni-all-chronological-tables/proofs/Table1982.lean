import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Smoke Co…", true, ["- rev.1983…"]⟩,
  ⟨"10", "Local", true, []⟩,
  ⟨"100", "Kiers (M…", false, []⟩,
  ⟨"101", "Ulster S…", false, []⟩,
  ⟨"102", "Ulster S…", false, []⟩,
  ⟨"103", "Ulster S…", false, []⟩,
  ⟨"104", "Traffic …", true, ["- spent"]⟩,
  ⟨"105", "Jam and …", true, ["- rev. 200…"]⟩,
  ⟨"106", "Local", true, []⟩,
  ⟨"107", "Local", true, []⟩,
  ⟨"108", "State Sc…", true, ["- rev. 198…"]⟩,
  ⟨"109", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"11", "Readymad…", false, ["Sch. 1 -…", "Sch. 2 -…", "Sch. rev…"]⟩,
  ⟨"110", "Boot and…", true, ["- rev. w.e…"]⟩,
  ⟨"111", "Catering…", true, ["- rev. w.e…"]⟩,
  ⟨"112", "Local", true, []⟩,
  ⟨"113", "Industri…", false, []⟩,
  ⟨"114", "Child Be…", false, []⟩,
  ⟨"115", "Rainbow …", true, ["- rev. 198…"]⟩,
  ⟨"116", "Not prin…", true, []⟩,
  ⟨"117", "Not prin…", true, []⟩,
  ⟨"118", "Not prin…", true, []⟩,
  ⟨"119", "Not prin…", true, []⟩,
  ⟨"12", "Teachers…", false, []⟩,
  ⟨"120", "County C…", false, []⟩,
  ⟨"121", "Judgment…", false, []⟩,
  ⟨"122", "County C…", true, ["- rev. 199…"]⟩,
  ⟨"123", "Local", true, []⟩,
  ⟨"124", "Building…", false, ["- rev. wit…"]⟩,
  ⟨"125", "Gasholde…", true, ["- rev. 201…"]⟩,
  ⟨"126", "Local", true, []⟩,
  ⟨"127", "Diseases…", false, []⟩,
  ⟨"128", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"129", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"13", "Institut…", true, ["- rev. 198…"]⟩,
  ⟨"130", "Heavy Go…", true, ["- rev. 199…"]⟩,
  ⟨"131", "Roads (S…", false, ["Sch. rev…"]⟩,
  ⟨"132", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"133", "Not prin…", true, []⟩,
  ⟨"134", "Roads (S…", false, ["Sch. am.…", "Sch. rev…"]⟩,
  ⟨"135", "Local", true, []⟩,
  ⟨"136", "Local", true, []⟩,
  ⟨"137", "Not prin…", true, []⟩,
  ⟨"138", "Rules of…", false, []⟩,
  ⟨"139", "Vegetabl…", false, []⟩,
  ⟨"14", "Health S…", false, []⟩,
  ⟨"140", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"141", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"142", "Social S…", false, []⟩,
  ⟨"143", "Homes In…", true, ["- rev. 198…"]⟩,
  ⟨"144", "Material…", true, ["- rev. 198…"]⟩,
  ⟨"145", "Not prin…", true, []⟩,
  ⟨"146", "Wages Co…", true, ["- rev. 198…"]⟩,
  ⟨"147", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"148", "Not prin…", true, []⟩,
  ⟨"149", "Seed Pot…", false, ["- rev. wit…"]⟩
]
private def catalogueNumbers : List String := ["1", "100", "101", "102", "103", "104", "105", "108", "109", "11", "110", "111", "113", "114", "115", "12", "120", "121", "122", "124", "125", "127", "128", "129", "13", "130", "131", "132", "134", "138", "139", "14", "140", "141", "142", "143", "144", "146", "147", "149"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
