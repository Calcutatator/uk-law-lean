import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"46", "Income S…", false, ["Regs. 2,…", "Reg. 12 …"]⟩,
  ⟨"460", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"461", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"462", "Occupati…", true, ["- rev. 199…"]⟩,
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
  ⟨"495", "Antioxid…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "459" "46" = .lt := by decide +kernel

