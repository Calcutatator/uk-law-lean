import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Misuse o…", false, ["Regs. ap…", "Reg. 2 a…", "Reg. 4 a…", "Reg. 4A …", "Reg. 4B …", "Reg. 4C …", "Reg. 6 a…", "Reg. 6A …", "Reg. 6B …", "Reg. 6C …", "Reg. 6D …", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 10A…", "Reg. 11 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 16A…", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 22 …", "Reg. 23 …", "Reg. 24A…", "Reg. 24 …", "Reg. 26 …", "Reg. 27 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 3 r…", "Sch. 4 a…", "Sch. 4 r…", "Sch. 5 r…", "Sch. 5 a…", "Sch. 6 r…", "Sch. 6 a…", "Sch. 8 a…", "Sch. 8 i…"]⟩,
  ⟨"10", "Street W…", false, []⟩,
  ⟨"100", "Police S…", false, []⟩,
  ⟨"101", "Police S…", false, []⟩,
  ⟨"102", "Pensions…", false, []⟩,
  ⟨"103", "Bus Lane…", true, ["- rev. 201…"]⟩,
  ⟨"104", "Cycle Tr…", false, []⟩,
  ⟨"105", "Social S…", false, []⟩,
  ⟨"106", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"107", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"108", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"109", "Occupati…", false, ["Reg. 2 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6 r…"]⟩,
  ⟨"11", "Fisherie…", true, ["- rev. 200…"]⟩,
  ⟨"110", "Maternit…", true, ["- rev. 200…"]⟩,
  ⟨"111", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"112", "Students…", false, []⟩,
  ⟨"113", "Health a…", false, []⟩,
  ⟨"114", "Workmen'…", true, ["- rev. 200…"]⟩,
  ⟨"115", "Local Go…", false, []⟩,
  ⟨"116", "Road Ser…", true, ["- rev. 201…"]⟩,
  ⟨"117", "Nurses, …", false, []⟩,
  ⟨"118", "Child Su…", false, []⟩,
  ⟨"119", "Declarat…", false, ["Art. 2 r…", "Art. 3 a…", "Art. 5A …", "Schs. 1,…"]⟩,
  ⟨"12", "Magistra…", false, ["Rule 3 a…", "Rule 11 …", "Sch. am.…"]⟩,
  ⟨"120", "Labour R…", false, ["- rev. wit…"]⟩,
  ⟨"121", "Child Su…", false, []⟩,
  ⟨"122", "Road Rac…", true, []⟩,
  ⟨"123", "Road Rac…", true, []⟩,
  ⟨"124", "Road Rac…", true, []⟩,
  ⟨"125", "Plant Pr…", true, ["- rev. 200…"]⟩,
  ⟨"126", "Welfare …", false, []⟩,
  ⟨"127", "Occupati…", false, ["Regs. 1,…", "Reg. 2 r…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…"]⟩,
  ⟨"128", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…"]⟩,
  ⟨"129", "Health a…", false, []⟩,
  ⟨"13", "Roads (S…", false, ["Sch. 2. …", "Sch. 3 r…", "Sch. 4 r…"]⟩,
  ⟨"130", "Game Pre…", false, []⟩,
  ⟨"131", "Personal…", false, []⟩,
  ⟨"132", "Social S…", false, ["Reg. 3 r…", "Regs. 4,…", "Sch. rev…"]⟩,
  ⟨"133", "Pneumoco…", false, ["Reg. 2 a…"]⟩,
  ⟨"134", "Industri…", false, []⟩,
  ⟨"135", "Maternit…", false, []⟩,
  ⟨"136", "Personal…", false, []⟩,
  ⟨"137", "Family P…", false, []⟩,
  ⟨"138", "Family L…", false, []⟩,
  ⟨"139", "Cycle Tr…", false, []⟩,
  ⟨"14", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"140", "Food (Fi…", true, ["- rev. 200…"]⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "102", "105", "106", "107", "108", "109", "11", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "12", "120", "121", "125", "126", "127", "128", "129", "130", "131", "132", "133", "134", "135", "136", "137", "138", "14", "140"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
