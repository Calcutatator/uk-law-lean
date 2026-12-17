import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Student …", true, ["- rev. 201…"]⟩,
  ⟨"10", "Water Fr…", true, ["- rev. 201…"]⟩,
  ⟨"100", "County C…", false, []⟩,
  ⟨"101", "Landfill…", false, []⟩,
  ⟨"102", "Loading …", false, []⟩,
  ⟨"103", "Recovery…", false, []⟩,
  ⟨"104", "Categori…", false, []⟩,
  ⟨"105", "Statutor…", false, []⟩,
  ⟨"106", "Tourism …", false, []⟩,
  ⟨"107", "National…", false, []⟩,
  ⟨"108", "Pensions…", false, []⟩,
  ⟨"109", "Social S…", false, []⟩,
  ⟨"11", "Charitie…", false, []⟩,
  ⟨"110", "Insolven…", false, []⟩,
  ⟨"111", "Debt Rel…", false, []⟩,
  ⟨"112", "Guarante…", false, []⟩,
  ⟨"113", "Pension …", false, ["Pt. 8A i…", "Reg. 1 a…", "Reg. 14 …", "Reg. 20 …", "Reg. 26 …", "Sch. am.…"]⟩,
  ⟨"114", "Pension …", false, []⟩,
  ⟨"115", "Supervis…", false, []⟩,
  ⟨"116", "Superann…", false, []⟩,
  ⟨"117", "Local Go…", false, ["- rev. wit…"]⟩,
  ⟨"118", "Aquatic …", false, []⟩,
  ⟨"119", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"12", "Charitie…", true, ["- rev. wit…"]⟩,
  ⟨"120", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"121", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"122", "Occupati…", true, ["- rev. 201…"]⟩,
  ⟨"123", "Pension …", true, ["- rev. 201…"]⟩,
  ⟨"124", "Animal B…", true, ["- rev. 201…"]⟩,
  ⟨"125", "Off-Stre…", true, ["- rev. 201…"]⟩,
  ⟨"126", "On-Stree…", false, []⟩,
  ⟨"127", "Waste Re…", false, ["Reg. 1 r…", "Reg. 9 a…", "Regs. 9A…", "Reg. 9B …", "Reg. 9C …", "Reg. 9D …", "Reg. 9E …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 18 …", "Reg. 19 …", "Reg. 21 …", "Reg. 26 …", "Reg. 28 …", "Reg. 30 …", "Reg. 66 …", "Sch. add…"]⟩,
  ⟨"128", "Pensions…", false, []⟩,
  ⟨"129", "Pensions…", false, []⟩,
  ⟨"13", "Debt Rel…", false, []⟩,
  ⟨"130", "Social F…", false, ["Reg. 2 r…"]⟩,
  ⟨"131", "Control …", false, ["Art. 1 a…", "Art. 6 a…", "Arts. 9-…", "Art. 11 …", "Sch. 1 s…", "Sch. 2 s…", "Sch. 3 a…", "Sch. 4 r…"]⟩,
  ⟨"132", "Parking …", false, ["Art. 4 a…", "Art. 10 …", "Art. 12 …", "Art. 18 …"]⟩,
  ⟨"133", "One-Way …", false, []⟩,
  ⟨"134", "Rail Pas…", false, ["Regs. 2 …"]⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "11", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "12", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "13", "130", "131", "132", "133", "134"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
