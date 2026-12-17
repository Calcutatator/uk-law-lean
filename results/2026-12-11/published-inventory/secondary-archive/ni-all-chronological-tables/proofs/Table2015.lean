import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Gas and …", false, []⟩,
  ⟨"10", "New Fire…", false, []⟩,
  ⟨"100", "Employme…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"101", "Paternit…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 7A …", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 13A…", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 16A…", "Reg. 17 …", "Reg. 17A…", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Reg. 24 …", "Reg. 25 …", "Reg. 26 …", "Reg. 27 …", "Reg. 28 …", "Reg. 29 …", "Reg. 30 …", "Reg. 31 …", "Reg. 32 …", "Reg. 33 …"]⟩,
  ⟨"102", "Statutor…", false, []⟩,
  ⟨"103", "Statutor…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 5 a…", "Reg. 7 a…", "Sch. 2 a…"]⟩,
  ⟨"104", "Maternit…", false, []⟩,
  ⟨"105", "Flexible…", false, []⟩,
  ⟨"106", "Local Go…", false, ["Reg. 8 a…", "Reg. 10 …"]⟩,
  ⟨"107", "Planning…", false, []⟩,
  ⟨"108", "Planning…", false, ["Reg. 6 a…", "Reg. 11 …", "Sch. 2 a…"]⟩,
  ⟨"109", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"11", "Firefigh…", false, []⟩,
  ⟨"110", "Waiting …", false, ["Art. 3 a…"]⟩,
  ⟨"111", "Social S…", false, []⟩,
  ⟨"112", "Social S…", false, []⟩,
  ⟨"113", "Police P…", false, ["Reg. 2 a…", "Reg. 9 a…", "Reg. 59 …", "Reg. 73 …", "Reg. 74 …", "Reg. 80 …", "Reg. 134…", "Reg. 150…", "Reg. 155…", "Reg. 169…", "Reg. 171…", "Reg. 173…", "Reg. 188…", "Reg. 203…", "Reg. 209…", "Reg. 219…", "Sch. 1 a…", "Sch. 3 a…", "Sch. 4 a…"]⟩,
  ⟨"114", "Social S…", false, []⟩,
  ⟨"115", "Occupati…", false, []⟩,
  ⟨"116", "Child Su…", false, []⟩,
  ⟨"117", "Guarante…", false, []⟩,
  ⟨"118", "Pensions…", false, []⟩,
  ⟨"119", "Automati…", true, ["- rev. 201…"]⟩,
  ⟨"12", "Public S…", false, ["Reg. 3 a…"]⟩,
  ⟨"120", "Health a…", false, ["Regs. mo…", "Reg. 19 …", "Reg. 21 …", "Reg. 22 …", "Reg. 28 …", "Reg. 30 …", "Reg. 31 …", "Reg. 32 …", "Reg. 37 …", "Reg. 38 …", "Reg. 67 …", "Reg. 83 …", "Reg. 85 …", "Reg. 100…", "Reg. 104…", "Reg. 111…", "Reg. 112…", "Reg. 113…", "Reg. 121…", "Reg. 134…", "Reg. 149…", "Reg. 150…", "Sch. 3 a…", "Sch. 4 a…", "Sch. 5 a…", "Sch. 7 a…", "Sch. 8 a…", "Sch. 9 a…", "Sch. 10 …", "Sch. 12 …", "Sch. 13 …"]⟩,
  ⟨"121", "Health a…", false, []⟩,
  ⟨"122", "Health a…", false, ["Reg. 11 …", "Reg. 12 …", "Reg. 18 …", "Reg. 23 …", "Reg. 25 …", "Reg. 27 …", "Reg. 28 …", "Reg. 35 …", "Reg. 37 …", "Reg. 38 …", "Sch. 1 a…"]⟩,
  ⟨"123", "Rates (S…", false, []⟩,
  ⟨"124", "Social S…", true, ["- rev. 202…"]⟩,
  ⟨"125", "Local Go…", false, []⟩,
  ⟨"126", "Teachers…", false, []⟩,
  ⟨"127", "Educatio…", false, []⟩,
  ⟨"128", "Plant He…", false, []⟩,
  ⟨"129", "Reg. 109…", false, ["Plant He…", "- rev. 201…"]⟩,
  ⟨"13", "Level Cr…", true, ["- rev. 202…"]⟩,
  ⟨"130", "Health S…", false, ["- rev. wit…"]⟩,
  ⟨"131", "Compulso…", false, []⟩,
  ⟨"132", "Road Rac…", true, []⟩,
  ⟨"133", "Road Rac…", true, []⟩,
  ⟨"134", "A54 Ball…", false, []⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "11", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "12", "120", "121", "122", "123", "124", "125", "126", "127", "128", "129", "13", "130", "131", "132", "133", "134"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding] := by decide +kernel
