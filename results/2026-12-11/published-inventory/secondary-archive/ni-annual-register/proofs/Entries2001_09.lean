import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"423", "New Deal…", false, []⟩,
  ⟨"424", "Foot-and…", true, ["- rev. 200…"]⟩,
  ⟨"425", "Off-Stre…", false, []⟩,
  ⟨"426", "Legal Ai…", false, []⟩,
  ⟨"427", "One-Way …", false, []⟩,
  ⟨"428", "Feeding …", false, ["- rev. wit…"]⟩,
  ⟨"429", "Poultry …", true, ["- rev. 201…"]⟩,
  ⟨"43", "Countrys…", false, ["- rev. wit…"]⟩,
  ⟨"430", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"431", "Misuse o…", false, ["Sch. 1 a…"]⟩,
  ⟨"432", "Magistra…", false, []⟩,
  ⟨"433", "Fisherie…", true, ["- rev. 200…"]⟩,
  ⟨"434", "Road Tra…", true, ["- rev. 200…"]⟩,
  ⟨"435", "Environm…", true, ["- rev. 200…"]⟩,
  ⟨"436", "Radiatio…", true, ["- rev. 201…"]⟩,
  ⟨"437", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"438", "Welfare …", false, ["Art. 2 r…"]⟩,
  ⟨"439", "Disabili…", false, []⟩,
  ⟨"44", "Control …", false, ["Reg. 1 r…", "Reg. 2 r…", "Reg. 4 s…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 8 r…", "Schs. re…"]⟩,
  ⟨"440", "Addition…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 5A …"]⟩,
  ⟨"441", "Social S…", false, ["Reg. 1 a…", "Reg. 2 a…", "Sch. am.…", "Sch. 2 a…"]⟩,
  ⟨"442", "Medicine…", false, []⟩,
  ⟨"443", "Medicine…", false, []⟩,
  ⟨"444", "Prescrip…", false, []⟩,
  ⟨"445", "Medicine…", false, []⟩,
  ⟨"446", "Medicine…", false, []⟩,
  ⟨"45", "Coffee E…", false, ["Reg. 2 a…", "Reg. 5 a…", "Reg. 6 r…", "Reg. 7 a…", "Reg. 8 r…", "Reg. 11 …"]⟩,
  ⟨"46", "Misc. Fo…", true, ["- rev. 200…"]⟩,
  ⟨"47", "Feeding …", false, ["- rev. wit…"]⟩,
  ⟨"48", "Specifie…", true, ["- rev. 200…"]⟩,
  ⟨"49", "Addition…", false, []⟩,
  ⟨"5", "Organic …", true, ["- rev. 200…"]⟩,
  ⟨"50", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"51", "One-Way …", false, []⟩,
  ⟨"52", "Social F…", false, []⟩,
  ⟨"53", "Route B7…", false, []⟩,
  ⟨"54", "Employme…", true, ["- rev. 200…"]⟩,
  ⟨"55", "Rates (R…", true, ["- rev. 200…"]⟩,
  ⟨"56", "Jobseeke…", false, []⟩,
  ⟨"57", "Register…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "422" "423" = .lt := by decide +kernel

