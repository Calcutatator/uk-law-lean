import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"316", "Roads (S…", false, ["Art. 5 r…"]⟩,
  ⟨"317", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"318", "Health a…", false, []⟩,
  ⟨"319", "General …", false, []⟩,
  ⟨"32", "Former G…", false, []⟩,
  ⟨"320", "Criminal…", false, ["- rev. wit…"]⟩,
  ⟨"321", "Public S…", false, []⟩,
  ⟨"322", "Justice …", false, []⟩,
  ⟨"323", "Human Me…", false, []⟩,
  ⟨"324", "Human Me…", false, []⟩,
  ⟨"33", "Social S…", false, []⟩,
  ⟨"34", "Control …", false, ["Art. 6 r…"]⟩,
  ⟨"35", "Parking …", false, ["Art. 3 r…"]⟩,
  ⟨"36", "M1/Trunk…", false, []⟩,
  ⟨"37", "Teachers…", false, []⟩,
  ⟨"38", "Waiting …", false, []⟩,
  ⟨"39", "Employme…", true, ["- rev. 201…"]⟩,
  ⟨"4", "Waiting …", false, ["Art. 3 a…"]⟩,
  ⟨"40", "Building…", false, ["Rule 4 a…"]⟩,
  ⟨"41", "Building…", false, []⟩,
  ⟨"42", "Parking …", false, []⟩,
  ⟨"43", "Energy P…", false, []⟩,
  ⟨"44", "Building…", false, []⟩,
  ⟨"45", "Rail Veh…", false, []⟩,
  ⟨"46", "Rail Veh…", false, []⟩,
  ⟨"47", "Explosiv…", false, []⟩,
  ⟨"48", "Public I…", true, ["- rev. 202…"]⟩,
  ⟨"49", "Social S…", false, []⟩,
  ⟨"5", "Loading …", true, ["- rev. 201…"]⟩,
  ⟨"50", "Social S…", false, []⟩,
  ⟨"51", "Social S…", false, []⟩,
  ⟨"52", "Domestic…", false, []⟩,
  ⟨"53", "Criminal…", false, []⟩,
  ⟨"54", "Importat…", false, []⟩,
  ⟨"55", "Salaries…", true, ["- rev. 201…"]⟩,
  ⟨"56", "Firefigh…", false, []⟩,
  ⟨"57", "New Fire…", false, []⟩,
  ⟨"58", "Zoonoses…", false, []⟩,
  ⟨"59", "Health a…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

