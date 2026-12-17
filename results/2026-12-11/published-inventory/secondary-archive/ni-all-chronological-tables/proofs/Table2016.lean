import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"1", "Human Tr…", false, []⟩,
  ⟨"10", "Change o…", false, []⟩,
  ⟨"100", "State Pe…", false, []⟩,
  ⟨"101", "Tobacco …", false, []⟩,
  ⟨"102", "Human Tr…", false, []⟩,
  ⟨"103", "Trunk Ro…", false, []⟩,
  ⟨"104", "Health a…", false, ["Reg. 1 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…"]⟩,
  ⟨"105", "Recovery…", false, []⟩,
  ⟨"106", "Pensions…", false, ["Art. 1 a…", "Art. 2 a…"]⟩,
  ⟨"107", "Occupati…", false, ["Reg. 2 a…", "Reg. 6 a…", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 15 …", "Reg. 17 …", "Reg. 19 …"]⟩,
  ⟨"108", "Debt Rel…", false, []⟩,
  ⟨"109", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"11", "Change o…", false, []⟩,
  ⟨"110", "Social S…", false, []⟩,
  ⟨"111", "Complain…", false, []⟩,
  ⟨"112", "River La…", false, []⟩,
  ⟨"113", "Trunk Ro…", false, []⟩,
  ⟨"114", "River La…", false, []⟩,
  ⟨"115", "Planning…", false, []⟩,
  ⟨"116", "Planning…", false, []⟩,
  ⟨"117", "Planning…", false, []⟩,
  ⟨"118", "Northern…", false, []⟩,
  ⟨"119", "Groundwa…", false, []⟩,
  ⟨"12", "Control …", false, []⟩,
  ⟨"120", "Registra…", false, []⟩,
  ⟨"121", "Footway …", false, []⟩,
  ⟨"122", "Withdraw…", true, []⟩,
  ⟨"123", "Court Fi…", false, ["Rule 2 a…", "Rule 5 a…", "Rule 7 a…"]⟩,
  ⟨"124", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"125", "Licensin…", false, []⟩,
  ⟨"126", "Licensin…", false, []⟩,
  ⟨"127", "Licensin…", false, []⟩,
  ⟨"128", "Local Go…", false, ["Reg. 29 …"]⟩,
  ⟨"129", "Electric…", false, []⟩,
  ⟨"13", "Parking …", false, ["Art. 2 r…"]⟩,
  ⟨"130", "Urban Cl…", false, ["Art. 3 a…", "Sch. 1 r…", "Sch. 1 a…"]⟩,
  ⟨"131", "Parking …", false, ["Art. 3 a…", "Art. 4 a…", "Art. 5 a…", "Sch. 1 a…", "Sch. 1 r…", "Sch. 3 s…", "Sch. 3 a…", "Sch. 4 r…", "Sch. 6 a…", "Sch. 7 a…", "Sch. 8 s…", "Sch. 9 a…", "Sch. 9 r…", "Sch. 10 …", "Sch. 11 …", "Sch. 12A…"]⟩,
  ⟨"132", "Licensin…", false, []⟩,
  ⟨"133", "Statutor…", false, []⟩,
  ⟨"134", "Teachers…", false, []⟩,
  ⟨"135", "Motor Ve…", false, []⟩
]
private def catalogueNumbers : List String := ["1", "10", "100", "101", "102", "103", "104", "105", "106", "107", "108", "109", "11", "110", "111", "112", "113", "114", "115", "116", "117", "118", "119", "12", "120", "121", "123", "124", "125", "126", "127", "128", "129", "13", "130", "131", "132", "133", "134", "135"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
