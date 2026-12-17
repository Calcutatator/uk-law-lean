import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"46", "Educatio…", false, ["Sch. 2 a…"]⟩,
  ⟨"460", "Motor Ve…", false, []⟩,
  ⟨"461", "Road Tra…", false, []⟩,
  ⟨"462", "Company …", false, []⟩,
  ⟨"463", "B7 Chape…", false, []⟩,
  ⟨"464", "Police a…", false, ["Appl. wi…", "Art. 2 a…", "Sch. 1 a…"]⟩,
  ⟨"465", "Pesticid…", true, ["- rev. 200…"]⟩,
  ⟨"466", "Disabili…", false, []⟩,
  ⟨"467", "Social S…", false, ["Reg. 1 a…"]⟩,
  ⟨"468", "Children…", false, []⟩,
  ⟨"469", "Family H…", false, []⟩,
  ⟨"47", "Railway …", false, []⟩,
  ⟨"470", "Disabili…", false, []⟩,
  ⟨"471", "Fisherie…", true, ["- rev. 201…"]⟩,
  ⟨"472", "Eel Fish…", true, ["- rev. 200…"]⟩,
  ⟨"473", "Disabili…", false, []⟩,
  ⟨"474", "Disabili…", false, []⟩,
  ⟨"475", "Social S…", false, []⟩,
  ⟨"476", "Police P…", true, ["- rev. 200…"]⟩,
  ⟨"477", "Prohibit…", false, []⟩,
  ⟨"478", "Cycle Tr…", false, []⟩,
  ⟨"479", "Local Go…", true, ["- rev. 200…"]⟩,
  ⟨"48", "Railway …", false, []⟩,
  ⟨"480", "Motor Ha…", true, ["- rev. 201…"]⟩,
  ⟨"481", "Motor Ve…", false, []⟩,
  ⟨"482", "Official…", true, ["- rev. 200…"]⟩,
  ⟨"483", "Plant He…", false, []⟩,
  ⟨"484", "Police S…", false, []⟩,
  ⟨"485", "Police S…", false, []⟩,
  ⟨"486", "Occupati…", false, []⟩,
  ⟨"487", "C554 Gre…", false, []⟩,
  ⟨"488", "Medicine…", false, []⟩,
  ⟨"489", "C560 Aug…", false, []⟩,
  ⟨"49", "Moylena …", false, []⟩,
  ⟨"490", "Milk and…", true, ["- rev. 200…"]⟩,
  ⟨"491", "Bus Lane…", false, []⟩,
  ⟨"492", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"493", "Cycle Ro…", true, ["- rev. 200…"]⟩,
  ⟨"494", "Transfer…", false, []⟩,
  ⟨"495", "Industri…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "459" "46" = .lt := by decide +kernel

