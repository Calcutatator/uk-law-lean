import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"46", "Departme…", false, []⟩,
  ⟨"460", "Dromore …", false, []⟩,
  ⟨"461", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"462", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"463", "Bus Lane…", false, []⟩,
  ⟨"464", "Cycle Tr…", false, []⟩,
  ⟨"465", "Social S…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 8 r…", "Reg. 11 …"]⟩,
  ⟨"466", "Family P…", false, []⟩,
  ⟨"467", "Cycle Ro…", false, []⟩,
  ⟨"468", "Waiting …", false, []⟩,
  ⟨"469", "Old Belf…", false, []⟩,
  ⟨"47", "Employme…", true, ["- rev. 200…"]⟩,
  ⟨"470", "Old Tull…", false, []⟩,
  ⟨"471", "Criminal…", false, []⟩,
  ⟨"472", "Criminal…", false, []⟩,
  ⟨"473", "Less Fav…", false, ["Regs. 5,…", "Regs. 9-…", "Sch. 2 s…"]⟩,
  ⟨"474", "Christma…", false, []⟩,
  ⟨"475", "Fisherie…", true, ["- rev. 201…"]⟩,
  ⟨"476", "Eel Fish…", true, ["- rev. 201…"]⟩,
  ⟨"477", "Police S…", false, ["Reg. 2 a…", "Reg. 4 a…", "Sch. am.…"]⟩,
  ⟨"478", "Social S…", false, ["Reg. 2 r…", "Reg. 4 r…"]⟩,
  ⟨"479", "Rules of…", false, []⟩,
  ⟨"48", "Rates (R…", false, []⟩,
  ⟨"480", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"481", "Loading …", false, []⟩,
  ⟨"482", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"483", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"484", "Sea Fish…", true, ["- rev. 201…"]⟩,
  ⟨"485", "Occupati…", false, []⟩,
  ⟨"486", "Waiting …", false, []⟩,
  ⟨"487", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"488", "Charges …", true, ["- rev. 201…"]⟩,
  ⟨"489", "Child Ma…", false, []⟩,
  ⟨"49", "Rates (I…", false, []⟩,
  ⟨"490", "Social S…", false, []⟩,
  ⟨"491", "Explosiv…", false, []⟩,
  ⟨"492", "Sea Fish…", false, ["Art. 1 a…", "Art. 2 a…"]⟩,
  ⟨"493", "Plant He…", false, []⟩,
  ⟨"494", "Road Tra…", false, []⟩,
  ⟨"495", "Criminal…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "459" "46" = .lt := by decide +kernel

