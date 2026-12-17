import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"46", "Employme…", true, ["- rev. SI …"]⟩,
  ⟨"460", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"461", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"462", "Rules of…", false, []⟩,
  ⟨"463", "Farm and…", false, []⟩,
  ⟨"464", "Diseases…", false, ["Sch. am.…"]⟩,
  ⟨"465", "Diseases…", false, ["Art. 2 a…", "Art. 6 s…", "Art. 7 s…", "Art. 9 s…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"466", "Diseases…", false, []⟩,
  ⟨"467", "Diseases…", true, ["- rev. 200…"]⟩,
  ⟨"468", "Racing P…", false, []⟩,
  ⟨"469", "Mechanic…", false, ["Art. 3 a…"]⟩,
  ⟨"47", "Carriage…", true, ["- rev. 199…"]⟩,
  ⟨"470", "Mechanic…", true, ["- rev. 199…"]⟩,
  ⟨"471", "County C…", false, []⟩,
  ⟨"472", "Food Pro…", true, ["- rev. 200…"]⟩,
  ⟨"473", "Building…", true, ["- rev. 200…"]⟩,
  ⟨"474", "Child Su…", false, []⟩,
  ⟨"475", "Child Su…", false, ["Reg. 1 r…", "Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 9 r…", "Reg. 11 …", "Reg. 12 …"]⟩,
  ⟨"476", "Child Su…", false, ["- rev. wit…"]⟩,
  ⟨"477", "Pensions…", false, []⟩,
  ⟨"478", "Social S…", false, ["Reg. 2 a…"]⟩,
  ⟨"479", "Social S…", false, ["Arts. 3 …"]⟩,
  ⟨"48", "County C…", false, []⟩,
  ⟨"480", "Misuse o…", true, ["- rev. 200…"]⟩,
  ⟨"481", "Income-R…", false, ["Reg. 2 r…"]⟩,
  ⟨"482", "Occupati…", false, ["Reg. 2 m…", "Reg. 5 m…", "Reg. 7 m…", "Reg. 10 …", "Reg. 15 …"]⟩,
  ⟨"483", "Social S…", false, []⟩,
  ⟨"484", "Adopted …", false, ["Reg. 3 a…", "Sch. 3 s…"]⟩,
  ⟨"485", "Adopted …", false, []⟩,
  ⟨"486", "Health a…", false, []⟩,
  ⟨"487", "General …", true, ["- rev. 199…"]⟩,
  ⟨"488", "General …", false, []⟩,
  ⟨"489", "Eel Fish…", true, ["- rev. 199…"]⟩,
  ⟨"49", "Fertilis…", false, []⟩,
  ⟨"490", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"491", "Borehole…", false, ["Reg. 2 a…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 7 r…"]⟩,
  ⟨"492", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"493", "Tribunal…", true, ["- rev. 200…"]⟩,
  ⟨"494", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"495", "Fisherie…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "459" "46" = .lt := by decide +kernel

