import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Police (…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"10", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"100", "Eel Fish…", true, ["- rev. 200…"]⟩,
  ⟨"101", "Workmen'…", true, ["- rev. 200…"]⟩,
  ⟨"102", "Planning…", true, ["- rev. 200…"]⟩,
  ⟨"103", "Health a…", false, []⟩,
  ⟨"104", "Health a…", false, []⟩,
  ⟨"105", "Food for…", true, ["- rev. 200…"]⟩,
  ⟨"106", "Producer…", true, ["- rev. 200…"]⟩,
  ⟨"107", "Health a…", false, []⟩,
  ⟨"108", "Rules of…", false, []⟩,
  ⟨"109", "Fisherie…", false, ["- rev. wit…"]⟩,
  ⟨"11", "On-Stree…", false, []⟩,
  ⟨"110", "State Pe…", false, []⟩,
  ⟨"111", "Statutor…", false, []⟩,
  ⟨"112", "Lake Str…", false, []⟩,
  ⟨"113", "Optical …", false, ["Reg. 3 r…"]⟩,
  ⟨"114", "Police (…", false, []⟩,
  ⟨"115", "Natural …", true, ["- rev. 200…"]⟩,
  ⟨"116", "Paternit…", false, []⟩,
  ⟨"117", "Castle V…", false, []⟩,
  ⟨"118", "Pensions…", false, []⟩,
  ⟨"119", "Carers a…", false, []⟩,
  ⟨"12", "Off-Stre…", false, []⟩,
  ⟨"120", "Personal…", false, ["Reg. 2 a…"]⟩,
  ⟨"121", "Health a…", false, []⟩,
  ⟨"122", "Police S…", false, ["Reg. 4 i…"]⟩,
  ⟨"123", "Primary …", false, []⟩,
  ⟨"124", "Pneumoco…", false, []⟩,
  ⟨"125", "Marketin…", true, ["- rev. 200…"]⟩,
  ⟨"126", "Plant Pr…", true, ["- rev. 200…"]⟩,
  ⟨"127", "Road Rac…", true, []⟩,
  ⟨"128", "Road Rac…", true, []⟩,
  ⟨"129", "Road Rac…", true, []⟩,
  ⟨"13", "Meat Pro…", true, ["- rev. 201…"]⟩,
  ⟨"130", "Road Rac…", true, []⟩,
  ⟨"131", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"132", "Statutor…", false, []⟩,
  ⟨"133", "Health S…", false, []⟩,
  ⟨"134", "Route B5…", false, []⟩,
  ⟨"135", "Back Str…", false, []⟩,
  ⟨"136", "Prohibit…", false, []⟩,
  ⟨"137", "Aghalun …", false, []⟩,
  ⟨"138", "The Drum…", false, []⟩,
  ⟨"139", "Local Go…", true, ["- rev. 200…"]⟩,
  ⟨"14", "Route A2…", false, []⟩,
  ⟨"140", "Health a…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 14 …", "Reg. 15 …", "Reg. 17 …", "Reg. 18 …", "Reg. 21 …", "Reg. 22 …", "Regs. 24…", "Reg. 29 …", "Reg. 47 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 4 a…", "Sch. 5 m…", "Sch. 5 a…", "Sch. 5 r…", "Sch. 6 m…", "Sch. 7 a…", "Sch. 8 a…"]⟩,
  ⟨"141", "General …", false, []⟩,
  ⟨"142", "Health a…", false, ["Sch. 2 a…", "Sch. 2 s…"]⟩,
  ⟨"143", "Social S…", false, ["Reg. 1 a…", "Reg. 3 r…", "Reg. 5 r…", "Reg. 8 r…", "Reg. 9 r…"]⟩,
  ⟨"144", "Housing …", false, ["Reg. 1 a…", "Regs. 2 …", "Reg. 31 …", "Sch. 16 …"]⟩,
  ⟨"145", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"146", "Breeding…", true, ["- rev. 200…"]⟩,
  ⟨"147", "Rates (A…", false, []⟩,
  ⟨"148", "Taxis (B…", true, ["- rev. 201…"]⟩,
  ⟨"149", "Health a…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Regs. 6A…", "Reg. 6C …", "Reg. 7 a…", "Reg. 7A …", "Reg. 8 i…", "Reg. 8A …", "Reg. 9 i…", "Reg. 10A…", "Reg. 10 …", "Reg. 12 …", "Reg. 12A…", "Reg. 12B…", "Reg. 13 …", "Reg. 14 …", "Sch. 1 a…"]⟩
]
private def catalogueNumbers : List String := ["1", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "110", "111", "113", "114", "115", "116", "118", "119", "120", "121", "122", "123", "124", "125", "126", "13", "132", "133", "139", "140", "141", "142", "143", "144", "145", "146", "147", "148", "149"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
