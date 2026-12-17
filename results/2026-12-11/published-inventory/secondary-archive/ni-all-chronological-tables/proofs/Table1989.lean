import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"10", "Dental C…", true, ["- rev. 198…"]⟩,
  ⟨"100", "Personal…", false, []⟩,
  ⟨"101", "Workmens…", true, ["- rev. 199…"]⟩,
  ⟨"102", "Child Be…", false, []⟩,
  ⟨"103", "Social S…", false, ["Reg. 4 r…"]⟩,
  ⟨"104", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"105", "Personal…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…"]⟩,
  ⟨"106", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"107", "Medicine…", false, ["- rev. wit…"]⟩,
  ⟨"108", "Roads (S…", false, ["Sch. 1 r…", "Sch. 2 r…"]⟩,
  ⟨"109", "Roads (S…", false, ["Sch. 1 r…", "Sch. 2 r…"]⟩,
  ⟨"11", "General …", true, ["- rev. 199…"]⟩,
  ⟨"110", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"111", "Dental C…", false, ["Saved. -…", "Reg. 1 a…", "Reg. 2 s…", "Reg. 3 s…", "Reg. 3 a…", "Reg. 4 s…", "Reg. 4 a…", "Reg. 4 m…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8A …", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 r…", "Sch. 4 a…"]⟩,
  ⟨"112", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"113", "General …", false, []⟩,
  ⟨"114", "Optical …", true, ["- rev. 199…"]⟩,
  ⟨"115", "Transfro…", false, []⟩,
  ⟨"116", "Judicial…", false, []⟩,
  ⟨"117", "Social S…", false, []⟩,
  ⟨"118", "Social S…", false, []⟩,
  ⟨"119", "Diseases…", true, ["- rev. 198…"]⟩,
  ⟨"12", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"120", "Diseases…", false, ["- rev. wit…"]⟩,
  ⟨"121", "Pensions…", false, []⟩,
  ⟨"122", "Pensions…", false, []⟩,
  ⟨"123", "Personal…", false, []⟩,
  ⟨"124", "Personal…", false, []⟩,
  ⟨"125", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"126", "Business…", false, []⟩,
  ⟨"127", "Beef Spe…", false, ["- rev. wit…"]⟩,
  ⟨"128", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"129", "Planning…", false, ["Sch. am.…"]⟩,
  ⟨"13", "Brannish…", false, []⟩,
  ⟨"130", "Judicial…", false, []⟩,
  ⟨"131", "Social S…", false, []⟩,
  ⟨"132", "Agricult…", false, []⟩,
  ⟨"133", "Former B…", false, []⟩,
  ⟨"134", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"135", "Ninth St…", false, []⟩,
  ⟨"136", "Former R…", false, []⟩,
  ⟨"137", "Social S…", false, []⟩,
  ⟨"138", "Lagansid…", false, []⟩,
  ⟨"139", "Income S…", false, ["Reg. 2 r…", "Reg. 4 r…", "Reg. 5 r…", "Sch. 1 r…"]⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "102", "103", "104", "105", "106", "108", "109", "11", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "12", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "130", "131", "132", "134", "137", "138", "139"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
