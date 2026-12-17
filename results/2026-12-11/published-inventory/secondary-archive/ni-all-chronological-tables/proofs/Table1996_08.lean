import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"450", "Rural Re…", false, []⟩,
  ⟨"451", "Represen…", false, ["Reg. 1 a…", "Reg. 2A …", "Reg. 3 a…", "Reg. 5 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …"]⟩,
  ⟨"452", "Children…", false, ["Reg. 2 a…"]⟩,
  ⟨"453", "Arrangem…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 7 s…", "Reg. 10 …", "Reg. 11 …", "Sch. 2 a…", "Sch. 4 a…"]⟩,
  ⟨"454", "Family L…", false, []⟩,
  ⟨"455", "Children…", false, ["Reg. 2 a…", "Reg. 2A …", "Reg. 3 a…"]⟩,
  ⟨"456", "Plant Pr…", true, ["- rev. 199…"]⟩,
  ⟨"457", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"458", "Fertilis…", true, ["- rev. 199…"]⟩,
  ⟨"459", "Employme…", false, ["Mod. - 1…", "Reg. 1 a…", "Reg. 2 a…", "Reg. 4 a…", "Reg. 8 a…", "Reg. 10 …", "Pt. IV h…"]⟩,
  ⟨"46", "Rates (R…", false, []⟩,
  ⟨"460", "Export o…", false, []⟩,
  ⟨"461", "Review o…", false, ["Reg. 1 r…", "Reg. 3 s…", "Reg. 7 a…", "Reg. 6 s…", "Reg. 11 …", "Sch. 3 a…"]⟩,
  ⟨"462", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"463", "Placemen…", false, ["Reg. 8 a…", "Reg. 9 a…", "Sch. 1 a…"]⟩,
  ⟨"464", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"465", "Equal Pa…", false, []⟩,
  ⟨"466", "Industri…", true, ["- rev. 200…"]⟩,
  ⟨"467", "Foster P…", false, ["Reg. 3 a…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 9 a…", "Reg. 11 …", "Reg. 15 …"]⟩,
  ⟨"468", "Child Mi…", false, []⟩,
  ⟨"469", "Child Be…", false, []⟩,
  ⟨"47", "Spreadab…", true, ["- rev. 199…"]⟩,
  ⟨"470", "Child Be…", false, []⟩,
  ⟨"471", "Insolven…", false, []⟩,
  ⟨"472", "Insolven…", false, []⟩,
  ⟨"473", "Royal Ul…", true, ["- rev. 200…"]⟩,
  ⟨"474", "Roads (S…", false, ["Sch. 1 a…"]⟩,
  ⟨"475", "Employme…", false, []⟩,
  ⟨"476", "Income-R…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 r…", "Reg. 10 …"]⟩,
  ⟨"477", "Employme…", false, ["Reg. 3 s…", "Regs. 4,…", "Reg. 6 s…", "Reg. 8 a…"]⟩,
  ⟨"478", "Disquali…", false, []⟩,
  ⟨"479", "Children…", true, ["- rev. 200…"]⟩,
  ⟨"48", "Sweetene…", true, ["- rev. 200…"]⟩,
  ⟨"480", "Refuges …", false, ["Reg. 1 a…", "Reg. 3 a…"]⟩,
  ⟨"481", "Children…", false, []⟩,
  ⟨"482", "Legal Ai…", false, []⟩,
  ⟨"483", "Legal Ad…", false, []⟩,
  ⟨"484", "Optical …", true, ["- rev. 199…"]⟩,
  ⟨"485", "Pneumoco…", false, []⟩,
  ⟨"486", "Medicine…", false, []⟩,
  ⟨"487", "Children…", false, ["Reg. 10 …", "Reg. 13 …"]⟩
]
private def catalogueNumbers : List String := ["450", "451", "452", "453", "454", "455", "456", "457", "458", "459", "46", "460", "461", "462", "463", "464", "465", "466", "467", "468", "469", "47", "470", "471", "472", "473", "474", "475", "476", "477", "478", "479", "48", "480", "481", "482", "483", "484", "485", "487"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
