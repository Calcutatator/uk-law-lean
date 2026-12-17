import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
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
  ⟨"495", "Salaries…", true, ["- rev. 199…"]⟩,
  ⟨"496", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"5", "Colleges…", false, []⟩,
  ⟨"50", "Child Su…", false, ["- rev. wit…"]⟩,
  ⟨"51", "Food Saf…", true, ["- rev. 199…"]⟩,
  ⟨"52", "Food Saf…", true, ["- rev. 199…"]⟩,
  ⟨"53", "Food Saf…", true, ["- rev. 199…"]⟩,
  ⟨"54", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"55", "Radioact…", false, []⟩,
  ⟨"56", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"57", "Motor Ve…", false, []⟩,
  ⟨"58", "Mental H…", false, []⟩,
  ⟨"59", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"6", "Food Pro…", true, ["- rev. 200…"]⟩
]
private def catalogueNumbers : List String := ["466", "467", "468", "469", "470", "471", "472", "474", "475", "476", "477", "478", "479", "480", "481", "482", "483", "484", "485", "486", "487", "488", "489", "490", "491", "493", "494", "495", "5", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "6"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
