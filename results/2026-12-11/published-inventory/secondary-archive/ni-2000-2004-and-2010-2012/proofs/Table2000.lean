import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"10", "Rabies (…", false, []⟩,
  ⟨"100", "Asbestos…", false, ["- rev. wit…"]⟩,
  ⟨"101", "Planning…", false, ["Regs. re…"]⟩,
  ⟨"102", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"103", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"104", "Social S…", false, ["Reg. 1 r…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 s…", "Reg. 6 a…"]⟩,
  ⟨"105", "Social S…", false, []⟩,
  ⟨"106", "Social S…", false, []⟩,
  ⟨"107", "Occupati…", false, ["Reg. 3 r…"]⟩,
  ⟨"108", "Potatoes…", true, ["- rev. 200…"]⟩,
  ⟨"109", "Social S…", false, ["Reg. 4 r…", "Reg. 7 r…", "Reg. 9 r…"]⟩,
  ⟨"11", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"110", "Poultry …", false, []⟩,
  ⟨"111", "Road Rac…", true, []⟩,
  ⟨"112", "Roads (S…", false, ["Sch. 1 r…", "Sch. 2 r…", "Sch. 2 a…"]⟩,
  ⟨"113", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"114", "Personal…", false, []⟩,
  ⟨"115", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"116", "Rates (A…", false, []⟩,
  ⟨"117", "Roads (R…", false, []⟩,
  ⟨"118", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"119", "Transpor…", true, ["- rev. 200…"]⟩,
  ⟨"12", "Loading …", true, ["- rev. 200…"]⟩,
  ⟨"120", "Arable A…", false, ["- rev. wit…"]⟩,
  ⟨"121", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"122", "Employme…", false, []⟩,
  ⟨"123", "Off - St…", true, ["- rev. 200…"]⟩,
  ⟨"124", "Road Rac…", true, []⟩,
  ⟨"125", "Income -…", true, ["- rev. 200…"]⟩,
  ⟨"126", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"127", "Medicine…", false, []⟩,
  ⟨"128", "Cereal S…", true, ["- rev. 200…"]⟩,
  ⟨"129", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"13", "Off - St…", true, ["- rev. 200…"]⟩,
  ⟨"130", "Road Rac…", true, []⟩,
  ⟨"131", "Motor Ve…", false, []⟩,
  ⟨"132", "Medicine…", false, []⟩,
  ⟨"133", "Welfare …", false, ["Sch. Pt.…"]⟩,
  ⟨"134", "Pneumoco…", false, []⟩,
  ⟨"135", "Social S…", false, []⟩,
  ⟨"136", "Public S…", true, ["- rev. 200…"]⟩,
  ⟨"137", "Road Rac…", true, []⟩,
  ⟨"138", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"139", "Children…", false, []⟩,
  ⟨"14", "One -Way…", true, ["- rev. 200…"]⟩,
  ⟨"140", "Equality…", false, []⟩,
  ⟨"141", "Road Rac…", true, []⟩,
  ⟨"142", "Pensions…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 r…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …"]⟩,
  ⟨"143", "Pensions…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 6 a…", "Reg. 9 a…"]⟩,
  ⟨"144", "Pension …", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 4 s…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 6 a…"]⟩,
  ⟨"145", "Pension …", false, ["Reg. 1 a…", "Reg. 3 a…", "Reg. 6 a…", "Reg. 6 s…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 13 …", "Reg. 15 …", "Reg. 16 …"]⟩,
  ⟨"146", "Pension …", false, ["Reg. 1 a…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 3 s…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 13 …", "Reg. 15 …", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 20 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Reg. 24 …", "Reg. 26 …", "Reg. 27 …", "Reg. 28 …", "Reg. 29 …", "Reg. 30 …", "Reg. 32 …", "Reg. 35 …", "Sch. add…"]⟩,
  ⟨"147", "Pension …", true, ["- rev. 200…"]⟩,
  ⟨"148", "Motor Ca…", true, ["- rev. 200…"]⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "110", "113", "114", "115", "116", "119", "120", "121", "122", "125", "126", "128", "129", "131", "133", "134", "135", "136", "138", "139", "140", "142", "143", "144", "145", "146", "147", "148"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
