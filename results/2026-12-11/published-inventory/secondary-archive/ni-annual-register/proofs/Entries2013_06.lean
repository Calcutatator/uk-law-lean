import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"38", "Policing…", false, []⟩,
  ⟨"39", "Food (Mi…", true, ["- rev. 201…"]⟩,
  ⟨"4", "Single U…", false, ["Reg. 2 a…", "Reg. 6 a…", "Reg. 9 a…", "Sch. 1 a…"]⟩,
  ⟨"40", "Health a…", false, []⟩,
  ⟨"41", "Curran S…", false, []⟩,
  ⟨"42", "Companie…", false, []⟩,
  ⟨"43", "Welfare …", false, []⟩,
  ⟨"44", "Dogs (Gu…", false, []⟩,
  ⟨"45", "New NAV …", false, []⟩,
  ⟨"46", "Rates (S…", false, []⟩,
  ⟨"47", "Rates (U…", true, ["- rev. 201…"]⟩,
  ⟨"48", "Identifi…", false, ["Reg. 2 a…", "Regs. 4 …", "Reg. 5 a…", "Reg. 7 a…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"49", "Fair Emp…", true, ["- rev. 201…"]⟩,
  ⟨"5", "Road Tra…", false, []⟩,
  ⟨"50", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"51", "Road Rac…", true, []⟩,
  ⟨"52", "Waiting …", false, ["Art. 3 a…"]⟩,
  ⟨"53", "Cycle Ro…", false, []⟩,
  ⟨"54", "Teachers…", true, ["- rev. 201…"]⟩,
  ⟨"55", "Road Rac…", true, []⟩,
  ⟨"56", "Pneumoco…", false, []⟩,
  ⟨"57", "Mesothel…", false, []⟩,
  ⟨"58", "Social F…", false, []⟩,
  ⟨"59", "Health a…", false, []⟩,
  ⟨"6", "Road Tra…", false, []⟩,
  ⟨"60", "Building…", false, []⟩,
  ⟨"61", "Social S…", false, []⟩,
  ⟨"62", "Social S…", false, []⟩,
  ⟨"63", "Social S…", false, []⟩,
  ⟨"64", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"65", "Guarante…", false, []⟩,
  ⟨"66", "Food Saf…", false, ["Sch. 1 a…", "Sch. 1 r…", "Sch. 2 a…"]⟩,
  ⟨"67", "Social S…", false, []⟩,
  ⟨"68", "Educatio…", false, []⟩,
  ⟨"69", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"7", "Plant He…", false, []⟩,
  ⟨"70", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"71", "Local Go…", false, ["Regs. re…"]⟩,
  ⟨"72", "Occupati…", false, ["Reg. 3 r…"]⟩,
  ⟨"73", "Health a…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "37" "38" = .lt := by decide +kernel

