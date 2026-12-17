import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"27", "Public S…", false, ["Reg. 3 a…", "Reg. 4 a…", "Reg. 6 r…", "Reg. 7 r…", "Reg. 8 r…", "Reg. 9 r…", "Reg. 10 …", "Reg. 12 …", "Sch. 1 a…"]⟩,
  ⟨"28", "Police A…", false, []⟩,
  ⟨"29", "Recovery…", false, []⟩,
  ⟨"3", "Univeral…", false, []⟩,
  ⟨"30", "Automati…", true, ["- rev. 202…"]⟩,
  ⟨"31", "Houses i…", false, []⟩,
  ⟨"32", "Houses i…", false, []⟩,
  ⟨"33", "Houses i…", false, []⟩,
  ⟨"34", "Houses i…", false, []⟩,
  ⟨"35", "Educatio…", false, []⟩,
  ⟨"36", "Houses i…", false, []⟩,
  ⟨"37", "Houses i…", false, []⟩,
  ⟨"38", "Houses i…", false, []⟩,
  ⟨"39", "Houses i…", false, []⟩,
  ⟨"4", "Welfare …", false, ["Art. 2 a…", "Art. 6 a…", "Art. 7 a…", "Art. 8 i…", "Art. 8 a…", "Art. 8 r…"]⟩,
  ⟨"40", "Internat…", false, []⟩,
  ⟨"41", "Plant He…", false, ["Reg. 6 r…", "Reg. 7 r…"]⟩,
  ⟨"42", "Provisio…", true, ["- rev. 202…"]⟩,
  ⟨"43", "Social S…", false, []⟩,
  ⟨"44", "Rates (S…", false, []⟩,
  ⟨"45", "Road Rac…", true, []⟩,
  ⟨"46", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"47", "Mesothel…", false, []⟩,
  ⟨"48", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"49", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"5", "Food (Mi…", false, []⟩,
  ⟨"50", "Forest R…", false, []⟩,
  ⟨"51", "Roads (S…", false, []⟩,
  ⟨"52", "Waiting …", false, ["Sch. 2 a…"]⟩,
  ⟨"53", "Parking …", false, []⟩,
  ⟨"54", "Police P…", false, []⟩,
  ⟨"55", "Pension …", true, ["- rev. 201…"]⟩,
  ⟨"56", "Road Rac…", true, []⟩,
  ⟨"57", "Mesothel…", true, ["- rev. 201…"]⟩,
  ⟨"58", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"59", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"6", "Road Tra…", false, []⟩,
  ⟨"60", "Public S…", false, []⟩,
  ⟨"61", "Sea Fish…", true, ["- rev. 202…"]⟩,
  ⟨"62", "Health a…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "26" "27" = .lt := by decide +kernel

