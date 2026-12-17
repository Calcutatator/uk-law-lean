import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"25", "Motor Ve…", false, []⟩,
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
  ⟨"60", "Social S…", true, ["- rev. 201…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "242" "25" = .lt := by decide +kernel

