import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"45", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"450", "Angling …", true, ["- rev. 198…"]⟩,
  ⟨"451", "Electric…", false, []⟩,
  ⟨"452", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"453", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"454", "Weight a…", true, ["- rev. 198…"]⟩,
  ⟨"455", "Unfair D…", false, ["- rev. wit…"]⟩,
  ⟨"456", "Industri…", false, ["- rev. wit…"]⟩,
  ⟨"457", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"458", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"459", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"46", "Local", true, []⟩,
  ⟨"460", "Medical …", true, ["- rev. 199…"]⟩,
  ⟨"461", "Magistra…", false, []⟩,
  ⟨"462", "Magistra…", false, []⟩,
  ⟨"463", "Road Tra…", true, ["- rev. 198…"]⟩,
  ⟨"464", "Labellin…", true, ["- rev. 198…"]⟩,
  ⟨"465", "Licensin…", false, []⟩,
  ⟨"466", "Cubic Me…", false, ["Regs. 5,…"]⟩,
  ⟨"467", "Medicine…", false, []⟩,
  ⟨"468", "Medicine…", false, ["- rev. 199…"]⟩,
  ⟨"469", "Medicine…", false, []⟩,
  ⟨"47", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"470", "Medicine…", false, []⟩,
  ⟨"471", "Medicine…", false, []⟩,
  ⟨"472", "Medicine…", false, []⟩,
  ⟨"48", "Births, …", true, ["- rev. 198…"]⟩,
  ⟨"49", "Colourin…", true, ["- rev. 199…"]⟩,
  ⟨"5", "Child Be…", false, ["Am. - 19…", "Reg. 1 a…", "Regs. 3,…", "Reg. 5 s…", "Reg. 6 a…", "Reg. 7 a…", "Reg. 9 s…", "Reg. 9A …", "Reg. 9B …", "Reg. 9C …", "Reg. 11 …", "Reg. 11A…", "Reg. 16A…", "Reg. 16B…", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 19A…"]⟩,
  ⟨"50", "Lands Tr…", false, ["Am. - 19…"]⟩,
  ⟨"51", "Coffee a…", true, ["- rev. 200…"]⟩,
  ⟨"52", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"53", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"54", "Social S…", true, ["- spent"]⟩,
  ⟨"55", "Restrict…", false, []⟩,
  ⟨"56", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"57", "Misuse o…", true, ["- rev. 201…"]⟩,
  ⟨"58", "Judgment…", true, ["- spent"]⟩,
  ⟨"59", "Judgment…", true, ["- rev. 197…"]⟩,
  ⟨"6", "Unfair D…", false, ["- rev. wit…"]⟩,
  ⟨"60", "Treatmen…", false, []⟩,
  ⟨"61", "Roads (S…", false, ["Sch. 1 r…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"62", "Roads (S…", false, ["Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"63", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"64", "Animals …", true, ["- rev. 198…"]⟩,
  ⟨"65", "Road Veh…", true, ["- rev. 199…"]⟩,
  ⟨"66", "Stock Tr…", false, []⟩,
  ⟨"67", "Judicial…", false, ["- rev. wit…"]⟩
]
private def catalogueNumbers : List String := ["45", "450", "451", "452", "453", "454", "455", "456", "457", "458", "459", "460", "461", "462", "463", "464", "465", "466", "47", "48", "49", "5", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "6", "60", "61", "62", "64", "65", "66", "67"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
