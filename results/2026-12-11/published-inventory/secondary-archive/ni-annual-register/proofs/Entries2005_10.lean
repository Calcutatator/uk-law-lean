import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"46", "Social S…", false, ["Reg. 4 r…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 7 r…", "Reg. 8 r…"]⟩,
  ⟨"460", "Potatoes…", true, ["- rev. 200…"]⟩,
  ⟨"461", "Hazardou…", false, []⟩,
  ⟨"462", "List of …", false, []⟩,
  ⟨"463", "Chemical…", true, ["- rev. 200…"]⟩,
  ⟨"464", "Traffic …", false, []⟩,
  ⟨"465", "Local Go…", false, []⟩,
  ⟨"466", "Student …", false, ["Reg. 5 r…", "Regs. 6,…", "Reg. 12 …", "Reg. 15 …", "Sch. 1 r…"]⟩,
  ⟨"467", "Protecte…", false, []⟩,
  ⟨"468", "Agricult…", false, ["Arts. 6,…"]⟩,
  ⟨"469", "Taxis (D…", false, []⟩,
  ⟨"47", "Informat…", false, ["Reg. 2 a…", "Reg. 3A …", "Reg. 8A …", "Reg. 16 …", "Reg. 17A…", "Reg. 20 …", "Reg. 29 …", "Reg. 29A…", "Reg. 38 …", "Reg. 40 …"]⟩,
  ⟨"470", "Bell's H…", false, []⟩,
  ⟨"471", "Civil Pa…", false, []⟩,
  ⟨"472", "Measurin…", false, []⟩,
  ⟨"473", "Legal Ai…", false, []⟩,
  ⟨"474", "Legal Ai…", false, []⟩,
  ⟨"475", "Food Lab…", true, ["- rev. 200…"]⟩,
  ⟨"476", "Traffic …", false, []⟩,
  ⟨"477", "Loading …", false, []⟩,
  ⟨"478", "Births, …", true, ["- rev. 200…"]⟩,
  ⟨"479", "Civil Pa…", false, []⟩,
  ⟨"48", "Pensions…", false, []⟩,
  ⟨"480", "Bus Lane…", false, []⟩,
  ⟨"481", "Courses …", false, []⟩,
  ⟨"482", "Civil Pa…", false, ["Reg. 3 a…", "Reg. 6 a…", "Reg. 19 …", "Reg. 32 …", "Reg. 33 …", "Sch. 1 a…", "Sch. 1 s…", "Sch. 2 a…", "Sch. 2 s…", "Schs. 2A…", "Sch. 5 a…", "Sch. 8 a…", "Sch. 8 s…", "Sch. 8A,…", "Sch. 9 a…", "Sch. 9 s…", "Schs. 9A…", "Sch. 10 …", "Schs. 10…"]⟩,
  ⟨"483", "Loading …", false, []⟩,
  ⟨"484", "Dissolut…", false, ["Reg. 3 a…", "Regs. 7,…"]⟩,
  ⟨"485", "Avian In…", true, ["- rev. 200…"]⟩,
  ⟨"486", "Avian In…", true, ["- rev. 200…"]⟩,
  ⟨"487", "Traffic …", false, []⟩,
  ⟨"488", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"489", "Salaries…", true, ["- rev. 200…"]⟩,
  ⟨"49", "Plastic …", true, ["- rev. 200…"]⟩,
  ⟨"490", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"491", "New Row …", false, []⟩,
  ⟨"492", "Ashcroft…", false, []⟩,
  ⟨"493", "Housing …", false, ["Reg. 1 a…", "Reg. 2 r…"]⟩,
  ⟨"494", "Law Refo…", false, []⟩,
  ⟨"495", "Teachers…", false, ["Regs. 5 …", "Reg. 48 …"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "459" "46" = .lt := by decide +kernel

