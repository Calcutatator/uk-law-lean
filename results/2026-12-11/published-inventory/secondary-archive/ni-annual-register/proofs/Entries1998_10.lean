import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"460", "Educatio…", false, []⟩,
  ⟨"461", "Proceeds…", false, []⟩,
  ⟨"462", "Proceeds…", false, []⟩,
  ⟨"463", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"47", "Offshore…", false, ["Reg. 2 r…"]⟩,
  ⟨"48", "Measurin…", false, ["Reg. 3 r…", "Reg. 13 …", "Reg. 16 …", "Sch. 2 a…"]⟩,
  ⟨"49", "Route U7…", false, []⟩,
  ⟨"5", "Roads (S…", false, ["Sch. rev…"]⟩,
  ⟨"50", "Students…", true, ["- rev. 199…"]⟩,
  ⟨"51", "Educatio…", false, []⟩,
  ⟨"52", "Guarante…", false, []⟩,
  ⟨"53", "Industri…", false, []⟩,
  ⟨"54", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"55", "Spreadab…", true, ["- rev. 199…"]⟩,
  ⟨"56", "Gaming (…", false, ["Art. 2 r…", "Art. 3 r…"]⟩,
  ⟨"57", "Gaming M…", false, []⟩,
  ⟨"58", "Educatio…", false, ["Reg. 3 r…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"59", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"6", "Criminal…", false, []⟩,
  ⟨"60", "Rates (R…", false, []⟩,
  ⟨"61", "Social S…", false, []⟩,
  ⟨"62", "Statutor…", true, ["- rev. 199…"]⟩,
  ⟨"63", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"64", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"65", "Museums …", false, []⟩,
  ⟨"66", "Pensions…", false, []⟩,
  ⟨"67", "Mines (S…", true, ["- rev. 201…"]⟩,
  ⟨"68", "Courses …", false, []⟩,
  ⟨"69", "Meat (St…", true, ["- rev. 199…"]⟩,
  ⟨"7", "Children…", false, []⟩,
  ⟨"70", "Route A2…", false, []⟩,
  ⟨"71", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"72", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"73", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"74", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"75", "Goods Ve…", true, ["- rev. 200…"]⟩,
  ⟨"76", "Public S…", false, []⟩,
  ⟨"77", "Electric…", false, []⟩,
  ⟨"78", "Employer…", true, ["- rev. 199…"]⟩,
  ⟨"79", "Royal Ul…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "46" "460" = .lt := by decide +kernel

