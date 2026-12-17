import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"46", "Provisio…", false, []⟩,
  ⟨"460", "Export o…", false, ["Reg. 3 a…"]⟩,
  ⟨"461", "Health a…", false, []⟩,
  ⟨"462", "Duncairn…", false, []⟩,
  ⟨"463", "Food Saf…", false, ["Regs. 2,…", "Reg. 4 r…", "Reg. 7 r…", "Reg. 8 r…", "Sch. rev…"]⟩,
  ⟨"464", "Food (Fo…", false, ["Sch. rev…"]⟩,
  ⟨"465", "Child Su…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…"]⟩,
  ⟨"466", "Child Su…", false, ["Regs. am…", "Am. - 20…", "Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 7 a…", "Reg. 7 r…", "Reg. 7A …", "Reg. 8 a…", "Reg. 8 r…", "Reg. 8A …", "Reg. 9 a…"]⟩,
  ⟨"467", "Child Su…", false, ["Sch. am.…", "Sch. Pt.…"]⟩,
  ⟨"468", "Criminal…", false, []⟩,
  ⟨"469", "Criminal…", false, []⟩,
  ⟨"47", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"470", "Social F…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…"]⟩,
  ⟨"471", "Income S…", true, ["- rev. 199…"]⟩,
  ⟨"472", "Appointm…", true, ["- rev. 199…"]⟩,
  ⟨"473", "Marketin…", false, []⟩,
  ⟨"474", "Intensiv…", false, []⟩,
  ⟨"475", "Medicine…", false, []⟩,
  ⟨"476", "Sheep An…", false, ["- rev. wit…"]⟩,
  ⟨"477", "Eel Fish…", true, ["- rev. 199…"]⟩,
  ⟨"478", "County C…", false, []⟩,
  ⟨"479", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"48", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"480", "Traffic …", true, ["- rev. 199…"]⟩,
  ⟨"481", "Social S…", false, ["Reg 2 re…", "Reg 3 re…"]⟩,
  ⟨"482", "Fisherie…", true, ["- rev. 199…"]⟩,
  ⟨"483", "Weights …", false, ["- rev. wit…"]⟩,
  ⟨"484", "Non-auto…", true, ["- rev. 200…"]⟩,
  ⟨"485", "Weights …", true, ["- rev. 201…"]⟩,
  ⟨"486", "Weights …", false, []⟩,
  ⟨"487", "Weights …", false, []⟩,
  ⟨"488", "Weights …", false, []⟩,
  ⟨"489", "Route C1…", false, []⟩,
  ⟨"49", "Queenswa…", false, []⟩,
  ⟨"490", "Belfast …", true, ["- rev. 200…"]⟩,
  ⟨"491", "Craigavo…", true, ["- rev. 200…"]⟩,
  ⟨"492", "Green Pa…", true, ["- rev. 200…"]⟩,
  ⟨"493", "Eastern …", true, ["- rev. 199…"]⟩,
  ⟨"494", "Ulster, …", true, ["- rev. 199…"]⟩,
  ⟨"495", "Social S…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "459" "46" = .lt := by decide +kernel

