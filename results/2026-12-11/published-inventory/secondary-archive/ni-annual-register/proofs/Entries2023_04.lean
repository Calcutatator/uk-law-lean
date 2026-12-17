import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"42", "Benefit …", true, ["- rev. 202…"]⟩,
  ⟨"43", "Social S…", false, []⟩,
  ⟨"44", "Mesothel…", true, ["- rev. 202…"]⟩,
  ⟨"45", "Social S…", true, ["- rev. 202…"]⟩,
  ⟨"46", "Coronavi…", false, []⟩,
  ⟨"47", "Road Rac…", true, []⟩,
  ⟨"48", "Coronavi…", false, []⟩,
  ⟨"49", "Coronavi…", false, []⟩,
  ⟨"5", "Edible C…", false, []⟩,
  ⟨"50", "Coronavi…", false, []⟩,
  ⟨"51", "Coronavi…", false, []⟩,
  ⟨"52", "Occupati…", true, ["- rev. 202…"]⟩,
  ⟨"53", "Governme…", false, []⟩,
  ⟨"54", "Public S…", false, []⟩,
  ⟨"55", "Parental…", true, ["- rev. 202…"]⟩,
  ⟨"56", "Parental…", true, ["- rev. 202…"]⟩,
  ⟨"57", "Statutor…", true, ["- rev. 202…"]⟩,
  ⟨"58", "Pensions…", false, []⟩,
  ⟨"59", "Occupati…", true, ["- rev. 202…"]⟩,
  ⟨"6", "Packagin…", true, ["- rev. 202…"]⟩,
  ⟨"60", "Road Rac…", true, []⟩,
  ⟨"61", "Road Rac…", true, []⟩,
  ⟨"62", "Occupati…", true, ["- rev. 202…"]⟩,
  ⟨"63", "Judicial…", false, []⟩,
  ⟨"64", "Police S…", false, []⟩,
  ⟨"65", "Road Rac…", true, []⟩,
  ⟨"66", "Parking …", false, []⟩,
  ⟨"67", "Social S…", false, []⟩,
  ⟨"68", "Crown Co…", false, []⟩,
  ⟨"69", "Road Rac…", true, []⟩,
  ⟨"7", "Occupati…", true, ["- rev. 202…"]⟩,
  ⟨"70", "Road Tra…", false, []⟩,
  ⟨"71", "Road Tra…", false, []⟩,
  ⟨"72", "Licensin…", false, []⟩,
  ⟨"73", "Road Rac…", true, []⟩,
  ⟨"74", "(C.5)", false, ["Betting,…"]⟩,
  ⟨"75", "Road Rac…", true, []⟩,
  ⟨"76", "Roads (S…", false, []⟩,
  ⟨"77", "Roads (S…", false, []⟩,
  ⟨"78", "Local Go…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "41" "42" = .lt := by decide +kernel

