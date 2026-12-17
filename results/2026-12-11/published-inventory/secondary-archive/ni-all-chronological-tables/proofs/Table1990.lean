import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Trunk Ro…", false, []⟩,
  ⟨"10", "Food Pro…", true, ["- rev. 199…"]⟩,
  ⟨"100", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"101", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"102", "Construc…", true, ["- rev. 201…"]⟩,
  ⟨"103", "Milk and…", true, ["- rev. 200…"]⟩,
  ⟨"104", "Legal Ad…", false, ["Reg. 4 r…"]⟩,
  ⟨"105", "Legal Ai…", false, []⟩,
  ⟨"106", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"107", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"108", "County C…", true, ["- rev. 199…"]⟩,
  ⟨"109", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"11", "Level Cr…", true, ["- rev. 201…"]⟩,
  ⟨"110", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"111", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"112", "Statutor…", false, ["Reg. 4 r…", "Reg. 5 r…"]⟩,
  ⟨"113", "Social S…", false, []⟩,
  ⟨"114", "Workmen'…", true, ["- rev. 199…"]⟩,
  ⟨"115", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"116", "Colleges…", false, ["Reg. 5 a…", "Reg. 6 a…", "Reg. 8 r…", "Schs. 1,…"]⟩,
  ⟨"117", "Beef Spe…", false, ["- rev with…"]⟩,
  ⟨"118", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"119", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"12", "Export o…", true, ["- rev. 199…"]⟩,
  ⟨"120", "Classifi…", false, ["- rev. wit…"]⟩,
  ⟨"121", "Health a…", false, []⟩,
  ⟨"122", "Traffic …", false, []⟩,
  ⟨"123", "Social S…", false, []⟩,
  ⟨"124", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"125", "Educatio…", false, []⟩,
  ⟨"126", "Schools …", false, ["- rev. wit…"]⟩,
  ⟨"127", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"128", "Firearms…", true, ["- rev. 200…"]⟩,
  ⟨"129", "Road Rac…", true, []⟩,
  ⟨"13", "Milk (Am…", true, ["- rev. 199…"]⟩,
  ⟨"130", "Local Go…", false, []⟩,
  ⟨"131", "Income S…", false, ["Reg. 9 r…", "Reg. 11 …", "Reg. 12 …", "Regs. 13…", "Reg. 19 …", "Reg. 20 …"]⟩,
  ⟨"132", "Social F…", false, ["Reg. 3 r…", "Reg. 4 r…", "Regs. 4,…"]⟩,
  ⟨"133", "Prohibit…", false, ["Art. 1A …", "Art. 2 s…", "Art. 2A …", "Art. 3 s…", "Sch. rev…"]⟩,
  ⟨"134", "Welfare …", true, ["- rev. 199…"]⟩,
  ⟨"135", "Diseases…", false, ["Reg. 2 r…"]⟩,
  ⟨"136", "Housing …", false, ["Reg. 2 r…", "Reg. 7 r…"]⟩
]
private def catalogueNumbers : List String := ["10", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "11", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "12", "120", "121", "122", "123", "124", "125", "126", "127", "128", "13", "130", "131", "132", "133", "134", "135", "136"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
