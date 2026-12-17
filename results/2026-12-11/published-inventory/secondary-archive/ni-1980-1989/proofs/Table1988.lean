import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Registra…", false, []⟩,
  ⟨"10", "Royal Ul…", false, ["Pt. II r…", "Pt. III …", "Pt. IV r…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 5 a…", "Reg. 6 s…", "Reg. 7 a…", "Reg. 10 …", "Reg. 14 …", "Reg. 15 …", "Reg. 17 …", "Reg. 23 …", "Reg. 25 …", "Reg. 29 …", "Regs. 30…", "Reg. 37 …", "Regs. 50…", "Reg. 62 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 1A …", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 r…", "Sch. 4 a…", "Sch. 4 r…", "Sch. 5 r…"]⟩,
  ⟨"100", "County C…", false, []⟩,
  ⟨"101", "County C…", false, []⟩,
  ⟨"102", "Industri…", false, []⟩,
  ⟨"103", "Rodent S…", false, []⟩,
  ⟨"104", "Workmen'…", true, ["- rev. 198…"]⟩,
  ⟨"105", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"106", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"107", "Personal…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 6 r…", "Reg. 8 r…", "Reg. 9 r…"]⟩,
  ⟨"108", "Contract…", true, ["- rev. 199…"]⟩,
  ⟨"109", "Occupati…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 8 r…"]⟩,
  ⟨"11", "Royal Ul…", false, ["Regs. 4,…"]⟩,
  ⟨"110", "General …", true, ["- rev. 200…"]⟩,
  ⟨"111", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"112", "County C…", false, []⟩,
  ⟨"113", "Magistra…", false, ["Rules 2,…"]⟩,
  ⟨"114", "Copeland…", false, []⟩,
  ⟨"115", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"116", "Social S…", false, []⟩,
  ⟨"117", "Housing …", false, []⟩,
  ⟨"118", "Housing …", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…"]⟩,
  ⟨"119", "Social S…", false, ["Am. - 19…", "Mod. - 2…"]⟩,
  ⟨"12", "Arctic F…", false, []⟩,
  ⟨"120", "Social S…", false, ["Sch. am.…", "Sch. rev…"]⟩,
  ⟨"121", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"122", "Social S…", false, []⟩,
  ⟨"123", "Social S…", false, []⟩,
  ⟨"124", "State Sc…", true, ["- rev. 199…"]⟩,
  ⟨"125", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"126", "Social S…", false, []⟩,
  ⟨"127", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"128", "Statutor…", false, ["Reg. 3 r…"]⟩,
  ⟨"129", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"13", "Mount Ve…", false, []⟩,
  ⟨"130", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"131", "Family C…", false, ["Reg. 5 r…", "Reg. 14 …"]⟩,
  ⟨"132", "Income S…", false, ["Reg. 12 …"]⟩,
  ⟨"133", "Road Rac…", true, []⟩,
  ⟨"134", "Road Rac…", true, []⟩,
  ⟨"135", "Road Rac…", true, []⟩,
  ⟨"136", "Magistra…", false, ["Rule 4 a…", "Rule 5 a…", "Sch. 1 r…", "Sch. 2 s…", "Sch. 2 r…"]⟩,
  ⟨"137", "Welfare …", true, ["- rev. 200…"]⟩,
  ⟨"138", "Social S…", false, []⟩,
  ⟨"139", "Social S…", false, []⟩,
  ⟨"14", "Medway S…", false, []⟩,
  ⟨"140", "M1 Motor…", false, []⟩,
  ⟨"141", "Social S…", false, ["Reg. 2 r…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 8 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 16 …"]⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "102", "104", "105", "106", "107", "108", "109", "11", "110", "111", "112", "113", "115", "116", "117", "118", "119", "12", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "130", "131", "132", "136", "137", "138", "139", "141"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
