import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Buses (S…", false, []⟩,
  ⟨"10", "Temporar…", true, []⟩,
  ⟨"100", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"101", "Health a…", false, ["Reg. 4 a…"]⟩,
  ⟨"102", "Register…", true, ["- rev. 200…"]⟩,
  ⟨"103", "Back Str…", false, []⟩,
  ⟨"104", "Planning…", true, ["- rev. 200…"]⟩,
  ⟨"105", "Guarante…", false, []⟩,
  ⟨"106", "Railways…", true, ["- rev. 200…"]⟩,
  ⟨"107", "Rates (T…", true, ["- rev. 200…"]⟩,
  ⟨"108", "Eggs (Ma…", true, ["- rev. 200…"]⟩,
  ⟨"109", "Motor Ve…", false, []⟩,
  ⟨"11", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"110", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"111", "Dental C…", true, ["- rev. 199…"]⟩,
  ⟨"112", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"113", "Social S…", false, ["Regs. 3 …", "Reg. 21 …", "Regs. 22…"]⟩,
  ⟨"114", "Social S…", false, []⟩,
  ⟨"115", "Rates (R…", false, []⟩,
  ⟨"116", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"117", "Health a…", false, []⟩,
  ⟨"118", "Valuatio…", true, ["- rev. 200…"]⟩,
  ⟨"119", "Rates (R…", false, []⟩,
  ⟨"12", "Ports (L…", false, ["Art. 36 …"]⟩,
  ⟨"120", "Statutor…", true, ["- rev. 199…"]⟩,
  ⟨"121", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"122", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"123", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"124", "Pensions…", false, []⟩,
  ⟨"125", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"126", "Child Ma…", true, ["- rev. 200…"]⟩,
  ⟨"127", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"128", "Road Rac…", true, []⟩,
  ⟨"129", "Criminal…", false, []⟩,
  ⟨"13", "Hill Liv…", false, ["- rev. wit…"]⟩,
  ⟨"130", "Social S…", false, ["Reg. 8 r…"]⟩,
  ⟨"131", "Personal…", false, ["Reg. 2 r…"]⟩,
  ⟨"132", "Health a…", false, []⟩,
  ⟨"133", "Personal…", false, []⟩,
  ⟨"134", "Route U1…", false, []⟩,
  ⟨"135", "Route C5…", false, []⟩,
  ⟨"136", "Pensions…", false, []⟩,
  ⟨"137", "Local Go…", false, ["Regs. 1,…"]⟩,
  ⟨"138", "Social S…", false, []⟩,
  ⟨"139", "Personal…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 2 s…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6A …", "Reg. 6 a…", "Reg. 6 r…", "Reg. 7 r…", "Reg. 8 a…", "Reg. 8 r…", "Reg. 9 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 14 …", "Reg. 15 …", "Reg. 18 …", "Sch. 1 P…", "Sch. 1 r…", "Sch. 2 r…"]⟩
]
private def catalogueNumbers : List String := ["1", "100", "101", "102", "104", "105", "106", "107", "108", "109", "11", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "12", "120", "121", "122", "123", "124", "125", "126", "127", "129", "13", "130", "131", "132", "133", "136", "137", "138", "139"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
