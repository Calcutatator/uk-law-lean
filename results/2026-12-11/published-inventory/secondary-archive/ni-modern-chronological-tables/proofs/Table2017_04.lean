import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"26", "Police P…", false, []⟩,
  ⟨"27", "Costs Pr…", false, []⟩,
  ⟨"28", "Welfare …", false, []⟩,
  ⟨"29", "Public S…", false, []⟩,
  ⟨"3", "Producer…", false, []⟩,
  ⟨"30", "Public S…", false, []⟩,
  ⟨"31", "Trunk Ro…", false, []⟩,
  ⟨"32", "Renewabl…", false, ["Reg. 1 e…"]⟩,
  ⟨"33", "Grants t…", false, []⟩,
  ⟨"34", "Roads (M…", false, []⟩,
  ⟨"35", "Housing …", false, ["Reg. 2 a…", "Reg. 7 a…"]⟩,
  ⟨"36", "Police S…", false, []⟩,
  ⟨"37", "Pensions…", false, []⟩,
  ⟨"38", "Occupati…", false, []⟩,
  ⟨"39", "Pension …", true, ["- rev. 201…"]⟩,
  ⟨"4", "Insolven…", false, []⟩,
  ⟨"40", "Pension …", true, ["- rev. 201…"]⟩,
  ⟨"41", "Parking …", false, []⟩,
  ⟨"42", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"43", "Educatio…", true, []⟩,
  ⟨"44", "Pensions…", false, []⟩,
  ⟨"45", "Social S…", false, []⟩,
  ⟨"46", "Welfare …", false, []⟩,
  ⟨"47", "Guarante…", false, []⟩,
  ⟨"48", "Road Rac…", true, []⟩,
  ⟨"49", "Social S…", false, []⟩,
  ⟨"5", "Criminal…", false, []⟩,
  ⟨"50", "Employme…", false, []⟩,
  ⟨"51", "Employme…", false, ["Sch. 2 a…"]⟩,
  ⟨"52", "Employer…", false, []⟩,
  ⟨"53", "Social S…", false, []⟩,
  ⟨"54", "Automati…", true, ["- rev. 201…"]⟩,
  ⟨"55", "Social F…", false, []⟩,
  ⟨"56", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"57", "Occupati…", false, []⟩,
  ⟨"58", "Pensions…", false, []⟩,
  ⟨"59", "Pension …", false, []⟩,
  ⟨"6", "Justice …", false, []⟩,
  ⟨"60", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"61", "State Pe…", false, []⟩
]
private def catalogueNumbers : List String := ["26", "27", "28", "29", "3", "30", "31", "32", "33", "34", "35", "36", "37", "38", "39", "4", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "5", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "6", "60", "61"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
