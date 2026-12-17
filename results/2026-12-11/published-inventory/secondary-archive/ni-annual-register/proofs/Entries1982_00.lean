import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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
  ⟨"134", "Roads (S…", false, ["Sch. am.…", "Sch. rev…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.italicWithoutClassifiedEnding, .local, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding] := by decide +kernel

