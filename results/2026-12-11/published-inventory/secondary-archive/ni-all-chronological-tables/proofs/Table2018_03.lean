import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"21", "Parking …", false, []⟩,
  ⟨"210", "Child Su…", true, ["- rev. 201…"]⟩,
  ⟨"211", "Optical …", false, []⟩,
  ⟨"212", "Social S…", false, []⟩,
  ⟨"213", "Transmis…", false, ["Reg. 2 a…", "Reg. 5 a…", "Sch. 2 a…", "Sch. 4 a…", "Sch. 7 a…", "Sch. 8 a…"]⟩,
  ⟨"214", "Occupati…", false, []⟩,
  ⟨"215", "Air Qual…", false, []⟩,
  ⟨"216", "Carcase …", false, ["Reg. 2 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 14 …", "Reg. 16 …", "Reg. 23 …", "Reg. 24 …", "Reg. 33 …", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"22", "New Line…", false, []⟩,
  ⟨"23", "Pensions…", false, []⟩,
  ⟨"24", "Crown Co…", false, []⟩,
  ⟨"25", "Magistra…", false, []⟩,
  ⟨"26", "Pension …", false, []⟩,
  ⟨"27", "Annesbor…", false, []⟩,
  ⟨"28", "Pensions…", true, ["- rev. 201…"]⟩,
  ⟨"29", "Private …", false, []⟩,
  ⟨"3", "Misuse o…", false, []⟩,
  ⟨"30", "A1 Dual …", false, []⟩,
  ⟨"31", "Waiting …", false, []⟩,
  ⟨"32", "Prohibit…", false, []⟩,
  ⟨"33", "Pollutio…", false, []⟩,
  ⟨"34", "Policing…", false, []⟩,
  ⟨"35", "Educatio…", false, []⟩,
  ⟨"36", "Universa…", false, []⟩,
  ⟨"37", "Loans fo…", false, []⟩,
  ⟨"38", "Pension …", true, ["- rev. 201…"]⟩,
  ⟨"39", "Social S…", false, []⟩,
  ⟨"4", "Misuse o…", false, []⟩,
  ⟨"40", "Pension …", false, []⟩,
  ⟨"41", "Pensions…", false, []⟩,
  ⟨"42", "Guarante…", false, []⟩,
  ⟨"43", "Pension …", false, []⟩,
  ⟨"44", "Valuatio…", false, []⟩,
  ⟨"45", "Social F…", false, []⟩,
  ⟨"46", "Pension …", true, ["- rev. 201…"]⟩,
  ⟨"47", "Road Rac…", true, []⟩,
  ⟨"48", "Road Rac…", true, []⟩,
  ⟨"49", "Occupati…", false, []⟩,
  ⟨"5", "Offshore…", false, []⟩,
  ⟨"50", "Social S…", true, ["- rev. 201…"]⟩
]
private def catalogueNumbers : List String := ["21", "210", "211", "212", "213", "214", "215", "216", "22", "23", "24", "25", "26", "27", "28", "29", "3", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "4", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "5", "50"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
