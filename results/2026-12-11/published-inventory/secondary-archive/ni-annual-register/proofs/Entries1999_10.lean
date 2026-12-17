import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"46", "Deseason…", false, ["- rev. wit…"]⟩,
  ⟨"460", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"461", "Property…", false, []⟩,
  ⟨"462", "Mountain…", false, []⟩,
  ⟨"463", "Fair Emp…", false, ["Reg. 4 a…"]⟩,
  ⟨"464", "County C…", false, []⟩,
  ⟨"465", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"466", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"467", "Jobseeke…", false, []⟩,
  ⟨"468", "Jobseeke…", false, []⟩,
  ⟨"469", "Occupati…", false, []⟩,
  ⟨"47", "Cycle Tr…", true, ["- rev. 200…"]⟩,
  ⟨"470", "Employme…", false, []⟩,
  ⟨"471", "Maternit…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 4 a…", "Reg. 5 r…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 9 s…", "Reg. 9 a…", "Reg. 11 …", "Reg. 12 …", "Reg. 12A…", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Reg. 17 …", "Reg. 18 …", "Reg. 18A…", "Reg. 19 …", "Reg. 20 …", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"472", "Social S…", false, ["Art. 7 r…", "Art. 8 r…", "Art. 9 r…", "Art. 10 …", "Art. 11 …"]⟩,
  ⟨"473", "Social S…", false, ["Reg. 2 r…", "Reg. 5A …"]⟩,
  ⟨"474", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"475", "Control …", true, ["- rev. 200…"]⟩,
  ⟨"476", "Route C2…", false, []⟩,
  ⟨"477", "Federati…", false, []⟩,
  ⟨"478", "Motor Ve…", false, []⟩,
  ⟨"479", "Vehicles…", false, []⟩,
  ⟨"48", "Police (…", false, []⟩,
  ⟨"480", "Departme…", false, []⟩,
  ⟨"481", "Departme…", false, ["Art. 3 a…", "Sch. 1 a…"]⟩,
  ⟨"482", "Foyle Ar…", false, []⟩,
  ⟨"483", "Foyle Ar…", true, ["- rev. 201…"]⟩,
  ⟨"484", "Traffic …", false, []⟩,
  ⟨"485", "Foyle Ar…", true, ["- rev. 200…"]⟩,
  ⟨"486", "Personal…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 6 r…", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 15 …"]⟩,
  ⟨"487", "Eel Fish…", true, ["- rev. 200…"]⟩,
  ⟨"488", "Fisherie…", true, ["- rev. 200…"]⟩,
  ⟨"489", "Magistra…", false, ["Rule 3 a…", "Sch. 1 a…"]⟩,
  ⟨"49", "Guarante…", false, []⟩,
  ⟨"490", "County C…", false, []⟩,
  ⟨"491", "Crown Co…", false, ["Rule 2 a…"]⟩,
  ⟨"492", "Criminal…", false, []⟩,
  ⟨"493", "Rules of…", false, []⟩,
  ⟨"494", "Welfare …", false, []⟩,
  ⟨"495", "Beef Bon…", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "459" "46" = .lt := by decide +kernel

