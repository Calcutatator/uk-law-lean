import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"423", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"424", "Court of…", false, []⟩,
  ⟨"425", "Employme…", false, []⟩,
  ⟨"426", "Social S…", false, []⟩,
  ⟨"427", "Official…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 10 …", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 16 …", "Reg. 18 …", "Reg. 19 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Reg. 24 …", "Reg. 26 …", "Reg. 27 …", "Reg. 28 …", "Reg. 29 …", "Reg. 30 …", "Reg. 31 …", "Reg. 34 …", "Reg. 36 …", "Reg. 39 …", "Reg. 41 …", "Reg. 42 …", "Reg. 46 …", "Sch. 1 a…", "Sch. 1 s…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…", "Sch. 4 s…", "Sch. 4 a…", "Sch. 5 s…", "Sch. 5 a…", "Sch. 6 s…", "Sch. 6 a…", "Sch. 7 r…"]⟩,
  ⟨"428", "Disabili…", false, []⟩,
  ⟨"429", "Prisons …", false, []⟩,
  ⟨"43", "Trunk Ro…", false, []⟩,
  ⟨"430", "Medicine…", false, []⟩,
  ⟨"431", "Medicine…", false, []⟩,
  ⟨"432", "Medicine…", false, []⟩,
  ⟨"433", "Medicine…", false, []⟩,
  ⟨"44", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"45", "Employme…", true, ["- rev. 201…"]⟩,
  ⟨"46", "Landfill…", false, []⟩,
  ⟨"47", "Magistra…", false, []⟩,
  ⟨"48", "Loading …", false, []⟩,
  ⟨"49", "One-Way …", false, ["Sch. 1 a…", "Sch. 1 r…"]⟩,
  ⟨"5", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"50", "Ballyham…", false, []⟩,
  ⟨"51", "Iveagh S…", false, []⟩,
  ⟨"52", "Travelli…", false, []⟩,
  ⟨"53", "Road Rac…", true, []⟩,
  ⟨"54", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"55", "Thornhil…", false, []⟩,
  ⟨"56", "Plastic …", true, ["- rev. 201…"]⟩,
  ⟨"57", "Roads (S…", false, ["Sch. 2 r…", "Sch. 2 a…", "Sch. 3 r…"]⟩,
  ⟨"58", "Rates (A…", false, []⟩,
  ⟨"59", "Seed Pot…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 2 s…", "Reg. 3 a…", "Reg. 3 r…", "Sch. am.…", "Sch. sub…"]⟩,
  ⟨"6", "Disabled…", false, []⟩,
  ⟨"60", "Agricult…", false, []⟩,
  ⟨"61", "Surface …", false, ["- rev. wit…"]⟩,
  ⟨"62", "Pensions…", false, []⟩,
  ⟨"63", "Bank Adm…", false, ["Rules ap…", "Rules am…", "Rule 4 a…", "Rule 5 a…", "Rule 12 …", "Rule 24 …", "Rule 44 …"]⟩,
  ⟨"64", "Bank Ins…", true, ["- rev. 200…"]⟩,
  ⟨"65", "Health a…", false, []⟩,
  ⟨"66", "Weights …", false, []⟩,
  ⟨"67", "Measurin…", false, []⟩,
  ⟨"68", "Social S…", false, []⟩,
  ⟨"69", "Public U…", true, ["- rev. 201…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "422" "423" = .lt := by decide +kernel

