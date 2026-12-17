import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Roads (S…", false, []⟩,
  ⟨"10", "Jobseeke…", true, ["- rev. 199…"]⟩,
  ⟨"100", "Road Rac…", true, []⟩,
  ⟨"101", "Road Rac…", true, []⟩,
  ⟨"102", "Road Rac…", true, []⟩,
  ⟨"103", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"104", "Race Rel…", true, ["- rev. 201…"]⟩,
  ⟨"105", "Equal Pa…", true, ["- rev. 201…"]⟩,
  ⟨"106", "Sex Disc…", true, ["- rev. 201…"]⟩,
  ⟨"107", "Potatoes…", true, ["- rev. 200…"]⟩,
  ⟨"108", "Animal B…", true, ["- rev. 200…"]⟩,
  ⟨"109", "Control …", false, ["Art. 2 r…", "Arts. 3,…"]⟩,
  ⟨"11", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"110", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"111", "Bus Lane…", true, ["- rev. 200…"]⟩,
  ⟨"112", "Social S…", false, ["Reg. 1 a…"]⟩,
  ⟨"113", "Measurin…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 5 s…", "Reg. 5A …", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8A …", "Reg. 9 r…", "Reg. 10 …", "Reg. 15 …", "Reg. 15A…", "Reg. 16 …", "Reg. 17 …", "Reg. 24 …"]⟩,
  ⟨"114", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"115", "School A…", false, []⟩,
  ⟨"116", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"117", "Educatio…", false, []⟩,
  ⟨"118", "Curricul…", false, []⟩,
  ⟨"119", "Educatio…", false, []⟩,
  ⟨"12", "Educatio…", false, ["- rev. wit…"]⟩,
  ⟨"120", "Roads (S…", false, []⟩,
  ⟨"121", "Ulster C…", true, ["- rev. 200…"]⟩,
  ⟨"122", "Ulster, …", false, []⟩,
  ⟨"123", "North Do…", false, []⟩,
  ⟨"124", "Feeding …", true, ["- rev. 200…"]⟩,
  ⟨"125", "Health a…", false, ["- rev. wit…"]⟩,
  ⟨"126", "Thornlei…", false, []⟩,
  ⟨"127", "New Deal…", false, ["Art. 1 a…", "Art. 2 s…", "Sch. am.…"]⟩,
  ⟨"128", "Misuse o…", true, ["- rev. 200…"]⟩,
  ⟨"129", "Misuse o…", true, ["- rev. 200…"]⟩,
  ⟨"13", "Medical …", false, []⟩,
  ⟨"130", "Employme…", false, ["- rev. wit…"]⟩,
  ⟨"131", "Carriage…", false, ["Reg. 1 a…", "Reg. 1 r…", "Regs. 1,…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 5 r…", "Reg. 5 a…", "Regs. 6,…", "Reg. 7 a…", "Reg. 8 a…", "Regs. 8,…", "Reg. 9 a…", "Regs. 10…", "Reg. 11 …", "Reg. 12 …", "Regs. 12…", "Reg. 18 …", "Regs. 19…", "Reg. 24A…", "Reg. 25 …", "Regs. 26…", "Reg. 27 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…", "Sch. 3 r…", "Sch. 3A …", "Sch. 4 r…", "Sch. 5 a…", "Sch. 5 r…", "Sch. 6 T…", "Sch. 6 r…", "Sch. 7 s…", "Sch. 7 r…"]⟩,
  ⟨"132", "Packagin…", true, ["- rev. 200…"]⟩,
  ⟨"133", "Local Go…", false, ["- rev. wit…"]⟩,
  ⟨"134", "Roads (S…", false, ["Regs. 2,…"]⟩,
  ⟨"135", "Charges …", false, ["Reg. 1 r…", "Reg. 2 r…", "Regs. 3 …"]⟩,
  ⟨"136", "Social S…", false, []⟩,
  ⟨"137", "Social S…", false, []⟩,
  ⟨"138", "Health a…", false, []⟩,
  ⟨"139", "Resident…", true, ["- rev. 200…"]⟩,
  ⟨"14", "Lakeside…", false, []⟩,
  ⟨"140", "Nursing …", true, ["- rev. 200…"]⟩,
  ⟨"141", "Level Cr…", false, []⟩,
  ⟨"142", "Level Cr…", false, []⟩,
  ⟨"143", "Level Cr…", false, []⟩,
  ⟨"144", "Level Cr…", false, []⟩
]
private def catalogueNumbers : List String := ["10", "103", "104", "105", "106", "107", "108", "11", "112", "113", "114", "115", "116", "117", "118", "119", "12", "121", "122", "123", "124", "125", "127", "128", "129", "13", "130", "131", "132", "133", "135", "136", "137", "138", "139", "140", "141", "142", "143", "144"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
