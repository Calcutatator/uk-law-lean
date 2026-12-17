import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Road Veh…", false, []⟩,
  ⟨"10", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"100", "Prohibit…", true, ["- rev. 201…"]⟩,
  ⟨"101", "Local Go…", false, ["- rev. wit…"]⟩,
  ⟨"102", "Pensions…", false, []⟩,
  ⟨"103", "Health a…", false, []⟩,
  ⟨"104", "Protecti…", false, []⟩,
  ⟨"105", "Protecti…", false, []⟩,
  ⟨"106", "Less Fav…", false, []⟩,
  ⟨"107", "Travelli…", false, []⟩,
  ⟨"108", "Pensions…", false, []⟩,
  ⟨"109", "Justice …", false, []⟩,
  ⟨"11", "Salaries…", true, ["- rev. 200…"]⟩,
  ⟨"110", "Stakehol…", false, ["Reg. 2 r…"]⟩,
  ⟨"111", "Access t…", false, []⟩,
  ⟨"112", "Legal Ai…", false, ["Rules ap…", "Rules am…", "Rule 2 a…", "Rule 2 r…", "Rule 4 a…", "Rule 4A …", "Rule 7 r…", "Rule 8 r…", "Rule 8 a…", "Rule 10 …", "Rule 11 …", "Rules 11…", "Rule 13 …", "Rule 14 …", "Rule 16 …", "Rule 16A…", "Rule 16B…", "Rule 16C…", "Rules 16…", "Rule 17 …", "Rules 17…", "Rule 19 …", "Rule 20 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 2 r…", "Sch. 2 s…", "Sch. 3 s…", "Sch. 3 a…"]⟩,
  ⟨"113", "Legal Ai…", false, []⟩,
  ⟨"114", "Pensions…", false, ["Reg. 2 a…"]⟩,
  ⟨"115", "Craigmor…", false, []⟩,
  ⟨"116", "Road Rac…", true, []⟩,
  ⟨"117", "Measurin…", true, ["- rev. 200…"]⟩,
  ⟨"118", "Weights …", true, ["- rev. 200…"]⟩,
  ⟨"119", "Misuse o…", false, []⟩,
  ⟨"12", "Employme…", true, ["- rev. 200…"]⟩,
  ⟨"120", "Social S…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 2 s…", "Reg. 3 a…"]⟩,
  ⟨"121", "Social S…", false, ["Reg. 1 a…", "Pt. 2A a…", "Sch. 1 a…", "Sch. 1 m…", "Sch. 2 r…"]⟩,
  ⟨"122", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"123", "Social S…", false, ["Reg. 2 a…", "Reg. 2 r…"]⟩,
  ⟨"124", "Social S…", false, []⟩,
  ⟨"125", "Child Su…", false, ["Regs. 2,…", "Reg. 5 r…", "Reg. 6 r…", "Regs. 6,…"]⟩,
  ⟨"126", "Pensions…", false, ["Appl. wi…", "Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 5 a…", "Reg. 5A …", "Reg. 6 a…", "Reg. 6 r…", "Reg. 7 a…", "Reg. 7 s…", "Reg. 7 r…", "Reg. 7A …", "Reg. 8 a…", "Reg. 8A …", "Reg. 9 a…", "Reg. 10 …", "Reg. 13 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 17A…", "Reg. 18 …", "Reg. 21 …", "Reg. 24 …", "Reg. 25 …", "Sch. am.…"]⟩,
  ⟨"127", "Pension …", false, ["Reg. 3 r…", "Reg. 3 a…", "Sch. am.…", "Sch. rev…"]⟩,
  ⟨"128", "Pension …", false, []⟩,
  ⟨"129", "Pension …", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4A …", "Sch. 1 a…", "Sch. 1A …", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…"]⟩,
  ⟨"13", "Rockstow…", false, []⟩,
  ⟨"130", "Pension …", false, []⟩,
  ⟨"131", "Pension …", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 2A …", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 7A …", "Reg. 9A …", "Reg. 10 …", "Sch. add…", "Sch. am.…"]⟩,
  ⟨"132", "Salmonel…", true, ["- rev. 200…"]⟩,
  ⟨"133", "Educatio…", false, []⟩,
  ⟨"134", "Statutor…", false, []⟩,
  ⟨"135", "Pension …", false, ["Art. 5 a…", "Art. 5 r…"]⟩,
  ⟨"136", "Pension …", true, ["- rev. 200…"]⟩,
  ⟨"137", "Occupati…", false, []⟩,
  ⟨"138", "Pension …", false, ["Reg. 1 a…", "Reg. 3 a…", "Reg. 7 a…", "Reg. 15 …", "Reg. 19 …", "Reg. 20 …", "Reg. 22 …", "Sch. am.…"]⟩,
  ⟨"139", "Social S…", false, ["Reg. 2 r…"]⟩
]
private def catalogueNumbers : List String := ["1", "101", "102", "103", "104", "105", "106", "107", "108", "109", "11", "110", "111", "112", "113", "114", "117", "118", "119", "12", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "130", "131", "132", "133", "134", "135", "136", "137", "138", "139"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
