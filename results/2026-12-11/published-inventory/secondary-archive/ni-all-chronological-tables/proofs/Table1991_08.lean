import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"463", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"464", "Social F…", false, ["Reg. 2 r…", "Reg. 6 r…"]⟩,
  ⟨"465", "Fisherie…", true, ["- rev. 199…"]⟩,
  ⟨"466", "Dangerou…", false, ["Ref. to …"]⟩,
  ⟨"467", "Dangerou…", false, []⟩,
  ⟨"468", "Dogs (Mu…", false, []⟩,
  ⟨"469", "Dealings…", false, []⟩,
  ⟨"47", "Housing …", false, []⟩,
  ⟨"470", "Egg (Mar…", true, ["- rev. 199…"]⟩,
  ⟨"471", "Pressure…", true, ["- rev. 200…"]⟩,
  ⟨"472", "Notifica…", true, ["- rev. 199…"]⟩,
  ⟨"473", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"474", "Income S…", false, ["Reg. 3 r…", "Reg. 4 a…", "Reg. 6 r…"]⟩,
  ⟨"475", "Imported…", true, ["- rev. 200…"]⟩,
  ⟨"476", "General …", true, ["- rev. 199…"]⟩,
  ⟨"477", "Motor Ve…", false, []⟩,
  ⟨"478", "Route A2…", false, []⟩,
  ⟨"479", "Governme…", false, ["Reg. 6 a…"]⟩,
  ⟨"48", "Social F…", true, ["- rev. 199…"]⟩,
  ⟨"480", "Traffic …", false, []⟩,
  ⟨"481", "Food Saf…", true, ["- rev. 200…"]⟩,
  ⟨"482", "Route A2…", false, []⟩,
  ⟨"483", "Ardmagla…", false, []⟩,
  ⟨"484", "Route A5…", false, []⟩,
  ⟨"485", "Orchard …", false, []⟩,
  ⟨"486", "Temporar…", true, []⟩,
  ⟨"487", "Social F…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"488", "Social S…", false, ["Reg. 3 r…", "Reg. 4 r…", "Reg. 6 r…"]⟩,
  ⟨"489", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"49", "Alkali, …", false, []⟩,
  ⟨"490", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"491", "On-Stree…", false, []⟩,
  ⟨"492", "Local Go…", false, ["- rev. wit…"]⟩,
  ⟨"493", "Scheme f…", false, []⟩,
  ⟨"494", "Blood Te…", false, []⟩,
  ⟨"495", "Antioxid…", true, ["- rev. 199…"]⟩,
  ⟨"496", "Optical …", true, ["- rev. 199…"]⟩,
  ⟨"497", "Occupati…", false, []⟩,
  ⟨"498", "Level Cr…", false, []⟩,
  ⟨"499", "Companie…", false, []⟩,
  ⟨"5", "Meat Ins…", false, []⟩,
  ⟨"50", "Water Re…", true, ["- rev. 200…"]⟩,
  ⟨"500", "Companie…", false, []⟩,
  ⟨"501", "Disabili…", false, []⟩,
  ⟨"502", "Medicine…", false, []⟩,
  ⟨"503", "Roads (S…", false, ["Sch. rev…"]⟩
]
private def catalogueNumbers : List String := ["463", "464", "465", "466", "467", "468", "469", "47", "470", "471", "472", "473", "474", "475", "476", "477", "479", "48", "480", "481", "482", "487", "488", "489", "49", "490", "491", "492", "493", "494", "495", "496", "497", "498", "499", "5", "50", "500", "501", "503"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
