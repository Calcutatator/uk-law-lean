import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Potatoes…", true, ["- rev. 200…"]⟩,
  ⟨"10", "Educatio…", false, []⟩,
  ⟨"100", "Health S…", false, ["Reg. 1 r…", "Regs. 2 …", "Reg. 6 r…", "Reg. 8 r…", "Regs. 9 …", "Reg. 11 …", "Reg. 15 …"]⟩,
  ⟨"101", "Road Hum…", false, ["Reg. 3 a…"]⟩,
  ⟨"102", "Social S…", false, []⟩,
  ⟨"103", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"104", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"105", "Dental C…", false, ["Reg. 2 r…"]⟩,
  ⟨"106", "Occupati…", false, ["- rev. wit…"]⟩,
  ⟨"107", "Social S…", false, []⟩,
  ⟨"108", "Superann…", false, []⟩,
  ⟨"109", "Pensions…", false, []⟩,
  ⟨"11", "Health a…", false, []⟩,
  ⟨"110", "Specifie…", false, []⟩,
  ⟨"111", "Optical …", false, []⟩,
  ⟨"112", "General …", true, ["- rev. 200…"]⟩,
  ⟨"113", "Workmen'…", true, ["- rev. 200…"]⟩,
  ⟨"114", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"115", "Producer…", true, ["- rev. 200…"]⟩,
  ⟨"116", "Horse Pa…", true, ["- rev. 200…"]⟩,
  ⟨"117", "Social S…", false, ["Regs. 2 …"]⟩,
  ⟨"118", "Social S…", false, ["Reg. 2 r…", "Regs. 3 …", "Reg. 14 …", "Regs. 15…"]⟩,
  ⟨"119", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"12", "Fisherie…", true, ["- rev. 200…"]⟩,
  ⟨"120", "Arable A…", false, ["- rev. wit…"]⟩,
  ⟨"121", "Traffic …", false, []⟩,
  ⟨"122", "Traffic …", false, []⟩,
  ⟨"123", "Construc…", true, ["- rev. 201…"]⟩,
  ⟨"124", "Electric…", true, ["- rev. 200…"]⟩,
  ⟨"125", "Equipmen…", true, ["- rev. 201…"]⟩,
  ⟨"126", "Pressure…", false, []⟩,
  ⟨"127", "Export o…", false, []⟩,
  ⟨"128", "Gas Cyli…", false, []⟩,
  ⟨"129", "County C…", false, []⟩,
  ⟨"13", "Confined…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 6 a…", "Sch.1 am…", "Sch. 1 r…"]⟩,
  ⟨"130", "Legal Ad…", true, ["- rev. 200…"]⟩,
  ⟨"131", "Legal Ad…", true, ["- rev. 200…"]⟩,
  ⟨"132", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"133", "Working …", false, ["- rev. wit…"]⟩,
  ⟨"134", "Crown Co…", false, []⟩,
  ⟨"135", "Supreme …", false, []⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "11", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "12", "120", "121", "123", "124", "125", "126", "127", "128", "129", "13", "130", "131", "132", "133", "134", "135"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
