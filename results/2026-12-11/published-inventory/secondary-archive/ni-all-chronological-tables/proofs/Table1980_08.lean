import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"50", "Road Tra…", true, ["- rev. 198…"]⟩,
  ⟨"51", "Goods Ve…", true, ["- rev. 198…"]⟩,
  ⟨"52", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"53", "Friendly…", true, ["- rev. 198…"]⟩,
  ⟨"54", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"55", "Building…", true, ["- rev. 198…"]⟩,
  ⟨"56", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"57", "Building…", true, ["- rev. 198…"]⟩,
  ⟨"58", "Pigs (Ca…", true, ["- rev. 198…"]⟩,
  ⟨"59", "Industri…", false, []⟩,
  ⟨"6", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"60", "Administ…", false, []⟩,
  ⟨"61", "Employme…", false, []⟩,
  ⟨"62", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"63", "Rates (R…", true, ["- expired"]⟩,
  ⟨"64", "Misuse o…", true, ["- rev. 198…"]⟩,
  ⟨"65", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"66", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"67", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"68", "Prohibit…", false, []⟩,
  ⟨"69", "Local", true, []⟩,
  ⟨"7", "Blood Te…", false, []⟩,
  ⟨"70", "Laundry …", false, []⟩,
  ⟨"71", "Local", true, []⟩,
  ⟨"72", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"73", "Local", true, []⟩,
  ⟨"74", "Building…", true, ["- rev. 198…"]⟩,
  ⟨"75", "Chlorofo…", true, ["- rev. 201…"]⟩,
  ⟨"76", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"77", "College …", true, ["- rev. 198…"]⟩,
  ⟨"78", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"79", "Institut…", true, ["- rev. 198…"]⟩,
  ⟨"8", "Linen an…", true, ["- rev. 198…"]⟩,
  ⟨"80", "Eggs (Fe…", true, ["- rev. 198…"]⟩,
  ⟨"81", "Poultry …", true, ["- rev. 198…"]⟩,
  ⟨"82", "General …", true, ["- rev. 198…"]⟩,
  ⟨"83", "Communit…", true, ["- rev. 198…"]⟩,
  ⟨"84", "Weights …", true, ["- rev. 199…"]⟩,
  ⟨"85", "One-Way …", false, ["Sch. am.…", "Sch. 2 a…"]⟩,
  ⟨"86", "Building…", true, ["- rev. 199…"]⟩,
  ⟨"87", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"88", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"89", "Social S…", false, []⟩,
  ⟨"9", "Linen an…", true, ["- rev. w.e…"]⟩
]
private def catalogueNumbers : List String := ["50", "51", "53", "54", "55", "56", "57", "58", "59", "6", "60", "61", "62", "63", "64", "65", "66", "67", "68", "7", "70", "72", "74", "75", "76", "77", "78", "79", "8", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "9"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
