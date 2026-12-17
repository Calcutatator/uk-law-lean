import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"544", "Water En…", false, ["- rev. wit…"]⟩,
  ⟨"545", "Insolven…", false, []⟩,
  ⟨"546", "Insolven…", false, ["Appointe…"]⟩,
  ⟨"547", "Insolven…", true, ["- rev. 200…"]⟩,
  ⟨"548", "Marketin…", false, []⟩,
  ⟨"549", "Insolven…", false, []⟩,
  ⟨"55", "Blue Ton…", true, ["- rev. 200…"]⟩,
  ⟨"550", "Insolven…", false, []⟩,
  ⟨"551", "Home Rep…", false, []⟩,
  ⟨"552", "Justice …", false, []⟩,
  ⟨"553", "Flags Re…", false, []⟩,
  ⟨"554", "Medicine…", false, []⟩,
  ⟨"555", "Animal T…", false, []⟩,
  ⟨"56", "Child Su…", false, []⟩,
  ⟨"57", "Social S…", false, []⟩,
  ⟨"58", "Local Go…", false, ["- rev. wit…"]⟩,
  ⟨"59", "Sea Fish…", false, ["Art. 13 …"]⟩,
  ⟨"6", "General …", true, ["- rev. 200…"]⟩,
  ⟨"60", "Police S…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 13 …", "Sch. am.…"]⟩,
  ⟨"61", "Local Go…", true, ["- rev. 200…"]⟩,
  ⟨"62", "Register…", false, []⟩,
  ⟨"63", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"64", "Motor Ve…", false, []⟩,
  ⟨"65", "Motor Ca…", true, ["- rev. 200…"]⟩,
  ⟨"66", "Police (…", false, []⟩,
  ⟨"67", "Traffic …", false, []⟩,
  ⟨"68", "Police S…", false, ["Sch. am.…"]⟩,
  ⟨"69", "Health a…", false, []⟩,
  ⟨"7", "Anti-Pol…", false, []⟩,
  ⟨"70", "Potatoes…", true, ["- rev. 200…"]⟩,
  ⟨"71", "Crown Co…", false, []⟩,
  ⟨"72", "Valuatio…", false, []⟩,
  ⟨"73", "Revaluat…", false, []⟩,
  ⟨"74", "General …", true, ["- rev. 200…"]⟩,
  ⟨"75", "Family P…", false, []⟩,
  ⟨"76", "Railways…", false, []⟩,
  ⟨"77", "Valuatio…", false, ["Arts. 2,…"]⟩,
  ⟨"78", "Rates (R…", false, []⟩,
  ⟨"79", "Plant Pr…", true, ["- rev. 200…"]⟩,
  ⟨"8", "Road Veh…", false, ["Reg. 1 a…", "Reg. 2 a…"]⟩,
  ⟨"80", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"81", "Glasvey …", false, []⟩,
  ⟨"82", "Roads (S…", false, ["Sch. 2 r…", "Sch. 2 a…", "Sch. 3 r…"]⟩,
  ⟨"83", "Motor Ve…", false, []⟩,
  ⟨"84", "Child Su…", false, ["Regs. 2,…", "Reg. 6 r…", "Reg. 7 r…", "Reg. 8 r…", "Reg. 9 r…", "Reg. 11 …"]⟩
]
private def catalogueNumbers : List String := ["544", "545", "546", "547", "548", "549", "55", "550", "551", "552", "553", "56", "57", "58", "59", "6", "60", "61", "62", "63", "64", "65", "66", "68", "69", "7", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "8", "80", "83", "84"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
