import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"450", "Feed (Sp…", true, ["- rev. 201…"]⟩,
  ⟨"451", "Feed (Co…", true, ["- rev. 201…"]⟩,
  ⟨"452", "Administ…", false, []⟩,
  ⟨"453", "Family P…", false, []⟩,
  ⟨"454", "Road Tra…", false, []⟩,
  ⟨"455", "Motor Ve…", true, ["- rev. 201…"]⟩,
  ⟨"456", "On-Stree…", false, []⟩,
  ⟨"457", "Occupati…", false, []⟩,
  ⟨"458", "Electric…", false, []⟩,
  ⟨"459", "Belveder…", false, []⟩,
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
  ⟨"495", "Industri…", false, []⟩,
  ⟨"496", "Meat (Of…", false, ["Reg. 6 r…"]⟩,
  ⟨"497", "Fishery …", false, ["Pt. 2 am…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4 s…", "Reg. 9 a…", "Sch. sub…"]⟩
]
private def catalogueNumbers : List String := ["450", "451", "452", "453", "454", "455", "457", "458", "46", "460", "461", "462", "464", "465", "466", "467", "468", "469", "47", "470", "471", "472", "473", "474", "475", "476", "479", "48", "480", "481", "482", "483", "484", "485", "486", "490", "494", "495", "496", "497"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
