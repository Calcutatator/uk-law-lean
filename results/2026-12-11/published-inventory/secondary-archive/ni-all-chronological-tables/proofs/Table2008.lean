import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Moneymor…", false, []⟩,
  ⟨"10", "Parking …", false, ["Art. 1 r…", "Arts. 2-…", "Sch. 1 a…", "Sch. 1 r…"]⟩,
  ⟨"100", "Housing …", false, ["Reg. 2 a…", "Reg. 3 a…", "Sch. rev…", "Sch. am.…"]⟩,
  ⟨"101", "Housing …", false, []⟩,
  ⟨"102", "Housing …", false, []⟩,
  ⟨"103", "Housing …", false, []⟩,
  ⟨"104", "Pensions…", false, []⟩,
  ⟨"105", "Social S…", false, []⟩,
  ⟨"106", "Legal ad…", true, ["- rev. 200…"]⟩,
  ⟨"107", "Legal ad…", true, ["- rev. 200…"]⟩,
  ⟨"108", "Legal ai…", true, ["- rev. 200…"]⟩,
  ⟨"109", "Motor Ve…", false, []⟩,
  ⟨"11", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"110", "Medicine…", false, []⟩,
  ⟨"111", "Discreti…", false, []⟩,
  ⟨"112", "Social S…", false, ["Reg. 2 r…", "Reg. 4 r…"]⟩,
  ⟨"113", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"114", "Seeds (M…", false, ["- rev. wit…"]⟩,
  ⟨"115", "Workmen'…", false, []⟩,
  ⟨"116", "Occupati…", false, ["Reg. 2 a…", "Reg. 6 r…"]⟩,
  ⟨"117", "Occupati…", false, []⟩,
  ⟨"118", "Insolven…", false, []⟩,
  ⟨"119", "Child Su…", false, ["Reg. 2 r…"]⟩,
  ⟨"12", "Roshure …", false, []⟩,
  ⟨"120", "Social S…", false, []⟩,
  ⟨"121", "Social S…", false, []⟩,
  ⟨"122", "Medicine…", true, ["- rev. 200…"]⟩,
  ⟨"123", "Pensions…", false, []⟩,
  ⟨"124", "Rate Rel…", false, ["Sch. am.…"]⟩,
  ⟨"125", "Potatoes…", true, ["- rev. 200…"]⟩,
  ⟨"126", "Honey (A…", true, ["- rev. 201…"]⟩,
  ⟨"127", "Safeguar…", false, []⟩,
  ⟨"128", "Optical …", false, []⟩,
  ⟨"129", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"13", "Airports…", false, []⟩,
  ⟨"130", "Health a…", false, []⟩,
  ⟨"131", "Health S…", false, []⟩,
  ⟨"132", "Occupati…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 12 …", "Reg. 19 …"]⟩,
  ⟨"133", "Companie…", false, []⟩,
  ⟨"134", "Limited …", false, []⟩,
  ⟨"135", "Motorway…", false, ["Reg. 1 a…", "Reg. 9 s…", "Reg. 14 …", "Sch. 1 s…", "Sch. 2 s…"]⟩,
  ⟨"136", "Ballybol…", false, []⟩,
  ⟨"137", "Extinqui…", false, ["Sch. 2 a…"]⟩,
  ⟨"138", "Waste an…", false, []⟩,
  ⟨"139", "Health a…", false, []⟩,
  ⟨"14", "M2/A26 (…", false, []⟩,
  ⟨"140", "Disabili…", false, []⟩,
  ⟨"141", "Disabili…", false, []⟩
]
private def catalogueNumbers : List String := ["100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "111", "112", "113", "114", "115", "116", "117", "118", "119", "120", "121", "123", "124", "125", "126", "127", "128", "129", "13", "130", "131", "132", "133", "134", "135", "138", "139", "14", "140", "141"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
