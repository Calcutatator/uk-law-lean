import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"46", "Route A3…", false, []⟩,
  ⟨"460", "Plant He…", true, ["- rev. 200…"]⟩,
  ⟨"461", "Occupati…", false, []⟩,
  ⟨"462", "Planning…", true, ["- rev. 200…"]⟩,
  ⟨"463", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"464", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"465", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"466", "Farm and…", false, []⟩,
  ⟨"467", "Farm and…", false, []⟩,
  ⟨"468", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"469", "Ionising…", true, ["- rev. 200…"]⟩,
  ⟨"47", "Route C5…", false, []⟩,
  ⟨"470", "Measurin…", false, ["Rev. wit…"]⟩,
  ⟨"471", "Road Tra…", false, []⟩,
  ⟨"472", "River La…", false, []⟩,
  ⟨"473", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"474", "Hill Liv…", true, ["- rev. 199…"]⟩,
  ⟨"475", "Deseason…", true, ["- rev. 199…"]⟩,
  ⟨"476", "Industri…", false, []⟩,
  ⟨"477", "Agricult…", false, ["Reg. 2 a…", "Reg. 4 a…", "Reg. 6 a…", "Regs. 8,…", "Sch. Pt.…"]⟩,
  ⟨"478", "Sex Disc…", true, ["- rev. 199…"]⟩,
  ⟨"479", "Income S…", true, ["- rev. 199…"]⟩,
  ⟨"48", "Prince A…", false, []⟩,
  ⟨"480", "Beef Spe…", true, ["- rev. 199…"]⟩,
  ⟨"481", "Foyle Ar…", true, ["- rev. 199…"]⟩,
  ⟨"482", "Foyle Ar…", true, ["- rev. 200…"]⟩,
  ⟨"483", "Commerci…", false, ["Regs. 1,…"]⟩,
  ⟨"484", "Level Cr…", false, []⟩,
  ⟨"485", "Food Pro…", true, ["- rev. 200…"]⟩,
  ⟨"486", "Importat…", true, ["- rev. 199…"]⟩,
  ⟨"487", "Social S…", false, []⟩,
  ⟨"488", "Placing …", true, ["- rev. 201…"]⟩,
  ⟨"489", "Milk Mar…", false, []⟩,
  ⟨"49", "Route A2…", false, []⟩,
  ⟨"490", "Level Cr…", false, []⟩,
  ⟨"491", "Level Cr…", false, []⟩,
  ⟨"492", "Mill Row…", false, []⟩,
  ⟨"493", "Departme…", false, []⟩,
  ⟨"494", "Departme…", false, []⟩,
  ⟨"495", "Salaries…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "459" "46" = .lt := by decide +kernel

