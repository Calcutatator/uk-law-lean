import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"46", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"460", "Seeds (M…", false, ["- rev. wit…"]⟩,
  ⟨"461", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"462", "Valuatio…", true, ["- rev. 201…"]⟩,
  ⟨"463", "County C…", false, []⟩,
  ⟨"464", "Products…", true, ["- rev. 200…"]⟩,
  ⟨"465", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"466", "Protecti…", false, []⟩,
  ⟨"467", "Youth Ju…", false, []⟩,
  ⟨"468", "Criminal…", false, []⟩,
  ⟨"469", "Food Lab…", true, ["- rev. 201…"]⟩,
  ⟨"47", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"470", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"471", "Dunboe G…", false, []⟩,
  ⟨"472", "Route B3…", false, []⟩,
  ⟨"473", "Ormeau R…", false, []⟩,
  ⟨"474", "Taxis (L…", true, ["- rev. 201…"]⟩,
  ⟨"475", "Occupati…", false, []⟩,
  ⟨"476", "Police (…", false, []⟩,
  ⟨"477", "Primary …", false, []⟩,
  ⟨"478", "Educatio…", true, ["- rev. 200…"]⟩,
  ⟨"479", "Disabili…", false, ["Art. 3 a…", "Art. 4 a…", "Art. 5 a…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"48", "Motor Ve…", false, []⟩,
  ⟨"480", "Educatio…", true, ["- rev. 201…"]⟩,
  ⟨"481", "Occupati…", true, ["- rev. 200…"]⟩,
  ⟨"482", "Food Saf…", false, []⟩,
  ⟨"483", "Medicine…", false, []⟩,
  ⟨"484", "Motor Cy…", false, []⟩,
  ⟨"485", "T2 Belfa…", false, []⟩,
  ⟨"486", "Motor Cy…", false, []⟩,
  ⟨"487", "Contamin…", true, ["- rev. 200…"]⟩,
  ⟨"488", "Sales, M…", false, []⟩,
  ⟨"489", "Planning…", false, []⟩,
  ⟨"49", "Local Go…", true, ["- rev. 201…"]⟩,
  ⟨"490", "T9 Belfa…", false, []⟩,
  ⟨"491", "Identifi…", true, ["- rev. 200…"]⟩,
  ⟨"492", "Disease …", true, ["- rev. 201…"]⟩,
  ⟨"493", "Plastic …", true, ["- rev. 200…"]⟩,
  ⟨"494", "Fair Emp…", false, ["Sch. am.…", "Sch. sub…"]⟩,
  ⟨"495", "Less Fav…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "459" "46" = .lt := by decide +kernel

