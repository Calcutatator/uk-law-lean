import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"46", "Disabili…", true, ["- rev. 200…"]⟩,
  ⟨"460", "Pensions…", false, []⟩,
  ⟨"461", "Insolven…", false, []⟩,
  ⟨"462", "Housing …", false, ["Reg. 2 r…"]⟩,
  ⟨"463", "Housing …", false, []⟩,
  ⟨"464", "Rates (A…", false, []⟩,
  ⟨"465", "Killylis…", false, []⟩,
  ⟨"466", "Equality…", false, []⟩,
  ⟨"467", "Occupati…", false, []⟩,
  ⟨"468", "Rates (T…", false, []⟩,
  ⟨"469", "Justice …", false, []⟩,
  ⟨"47", "Insolven…", false, []⟩,
  ⟨"470", "Disabili…", false, []⟩,
  ⟨"471", "Feed (Sp…", true, ["- rev. 201…"]⟩,
  ⟨"472", "One-Way …", false, []⟩,
  ⟨"473", "Loading …", false, []⟩,
  ⟨"474", "Westland…", false, []⟩,
  ⟨"475", "Westland…", false, []⟩,
  ⟨"476", "Teemore …", false, []⟩,
  ⟨"477", "Welfare …", false, []⟩,
  ⟨"478", "Healthy …", false, ["Pt. 5 re…", "Reg. 2A …", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 12A…", "Reg. 13 …", "Reg. 22 …", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 r…", "Sch. 4 r…", "Sch. 5 a…", "Sch. 5 r…"]⟩,
  ⟨"479", "Immobili…", false, []⟩,
  ⟨"48", "Occupati…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 5 s…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 18 …", "Reg. 18A…", "Sch. am.…"]⟩,
  ⟨"480", "Children…", false, []⟩,
  ⟨"481", "Food for…", true, ["- rev. 200…"]⟩,
  ⟨"482", "Water Ab…", false, ["Reg. 9A …", "Regs. 10…", "Sch. 4 a…"]⟩,
  ⟨"483", "Water Re…", false, ["- rev. wit…"]⟩,
  ⟨"484", "Recovery…", false, []⟩,
  ⟨"485", "Fishery …", true, ["- rev. 200…"]⟩,
  ⟨"486", "Rules of…", false, []⟩,
  ⟨"487", "Criminal…", false, []⟩,
  ⟨"488", "Phosphor…", true, ["- rev. 201…"]⟩,
  ⟨"489", "Nitrates…", true, ["- rev. 201…"]⟩,
  ⟨"49", "Occupati…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 2A …", "Reg. 2B …", "Reg. 2C …", "Reg. 2D …", "Reg. 4 a…"]⟩,
  ⟨"490", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"491", "Struell …", false, []⟩,
  ⟨"492", "Salmonel…", false, []⟩,
  ⟨"493", "Curd Che…", true, ["- rev. 200…"]⟩,
  ⟨"494", "Motor Ve…", false, []⟩,
  ⟨"495", "Goods Ve…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "459" "46" = .lt := by decide +kernel

