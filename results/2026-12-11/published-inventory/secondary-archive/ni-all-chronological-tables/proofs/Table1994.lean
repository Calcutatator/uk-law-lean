import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Health a…", false, ["Regs. ap…"]⟩,
  ⟨"10", "Fisherie…", true, ["- rev. 199…"]⟩,
  ⟨"100", "Optical …", true, ["- rev. 199…"]⟩,
  ⟨"101", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"102", "Mill Str…", false, []⟩,
  ⟨"103", "Statutor…", false, ["Reg. 2 r…"]⟩,
  ⟨"104", "Alkali, …", false, []⟩,
  ⟨"105", "Medicine…", false, []⟩,
  ⟨"106", "Medicine…", false, ["- rev. wit…"]⟩,
  ⟨"107", "Occupati…", false, ["- rev. wit…"]⟩,
  ⟨"108", "Belfast …", false, []⟩,
  ⟨"109", "Ulster, …", false, []⟩,
  ⟨"11", "Diseases…", false, []⟩,
  ⟨"110", "Down Lis…", false, []⟩,
  ⟨"111", "North Do…", false, []⟩,
  ⟨"112", "North an…", false, []⟩,
  ⟨"113", "South an…", false, []⟩,
  ⟨"114", "Craigavo…", false, []⟩,
  ⟨"115", "Newry an…", false, []⟩,
  ⟨"116", "Mater In…", false, []⟩,
  ⟨"117", "General …", true, ["- rev. 199…"]⟩,
  ⟨"118", "Poultry …", false, ["Sch. rev…"]⟩,
  ⟨"119", "Breeding…", true, ["- rev. 200…"]⟩,
  ⟨"12", "Colleges…", false, []⟩,
  ⟨"120", "Poultry …", false, []⟩,
  ⟨"121", "Temporar…", true, []⟩,
  ⟨"122", "Educatio…", false, []⟩,
  ⟨"123", "Feeding …", true, ["- rev. 199…"]⟩,
  ⟨"124", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"125", "Medicine…", false, []⟩,
  ⟨"126", "Road Rac…", true, []⟩,
  ⟨"127", "Educatio…", false, []⟩,
  ⟨"128", "Seed Pot…", true, ["- rev. 199…"]⟩,
  ⟨"129", "Criminal…", false, []⟩,
  ⟨"13", "Schools …", false, ["Reg. 2 a…", "Sch. 2 a…"]⟩,
  ⟨"130", "Specifie…", true, ["- rev. 199…"]⟩,
  ⟨"131", "Private …", false, ["Reg. 2 a…", "Reg. 4 s…", "Reg. 12 …", "Reg. 15A…", "Regs. 16…", "Reg. 20 …", "Reg. 21 …", "Sch. 1 a…", "Sch. 2 s…", "Schs. 3 …", "Sch. 7 a…", "Sch. 8 a…"]⟩,
  ⟨"132", "Electric…", false, ["Mod. - 2…"]⟩,
  ⟨"133", "Partners…", false, ["- rev. SI …"]⟩,
  ⟨"134", "Off-Stre…", false, ["- rev. 199…"]⟩,
  ⟨"135", "Taxis (D…", false, []⟩,
  ⟨"136", "Road Rac…", true, []⟩,
  ⟨"137", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"138", "Income S…", true, ["- rev. 199…"]⟩,
  ⟨"139", "Control …", false, []⟩,
  ⟨"14", "Temporar…", true, []⟩,
  ⟨"140", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"141", "Genetica…", false, []⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "103", "104", "107", "108", "109", "11", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "12", "120", "122", "123", "124", "127", "128", "129", "13", "130", "131", "132", "133", "134", "135", "137", "138", "139", "140", "141"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
