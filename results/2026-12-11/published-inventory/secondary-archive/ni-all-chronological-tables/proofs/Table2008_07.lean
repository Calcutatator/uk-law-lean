import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"457", "Victims …", false, []⟩,
  ⟨"458", "Mutual R…", false, []⟩,
  ⟨"459", "Drumcroo…", false, []⟩,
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
  ⟨"495", "Criminal…", false, []⟩,
  ⟨"496", "Seed Pot…", false, []⟩,
  ⟨"497", "Social S…", false, []⟩,
  ⟨"498", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"499", "Plant Pr…", true, ["- rev. 201…"]⟩,
  ⟨"5", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"50", "Teachers…", false, []⟩,
  ⟨"500", "European…", false, ["- rev. wit…"]⟩,
  ⟨"501", "Disabled…", false, []⟩,
  ⟨"502", "Christma…", false, []⟩,
  ⟨"503", "Social S…", false, ["Reg. 2 r…", "Reg. 3 a…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 7 r…", "Reg. 8 s…", "Reg. 9 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …"]⟩,
  ⟨"504", "Housing …", false, []⟩,
  ⟨"505", "Crown Co…", false, []⟩,
  ⟨"506", "Housing …", false, ["Reg. 2 r…"]⟩
]
private def catalogueNumbers : List String := ["457", "458", "46", "465", "466", "47", "471", "472", "473", "474", "475", "476", "477", "478", "479", "48", "480", "484", "485", "488", "489", "49", "490", "491", "492", "493", "494", "495", "496", "497", "498", "499", "50", "500", "501", "502", "503", "504", "505", "506"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
