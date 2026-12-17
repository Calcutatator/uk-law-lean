import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"38", "Parking …", false, []⟩,
  ⟨"39", "Motorway…", false, []⟩,
  ⟨"4", "Industri…", false, []⟩,
  ⟨"40", "Social S…", true, ["- rev. 202…"]⟩,
  ⟨"41", "Social S…", true, ["- rev. 202…"]⟩,
  ⟨"42", "Employme…", false, []⟩,
  ⟨"43", "Whole of…", false, []⟩,
  ⟨"44", "Discreti…", false, []⟩,
  ⟨"45", "Employme…", false, []⟩,
  ⟨"46", "Mental H…", false, []⟩,
  ⟨"47", "Pension …", false, []⟩,
  ⟨"48", "Historic…", false, []⟩,
  ⟨"49", "Occupati…", false, []⟩,
  ⟨"5", "Rates (M…", false, ["- rev. wit…"]⟩,
  ⟨"50", "Historic…", false, []⟩,
  ⟨"51", "Automati…", false, []⟩,
  ⟨"52", "Withdraw…", true, []⟩,
  ⟨"53", "Social S…", false, ["Reg. 3 a…", "Reg. 10 …"]⟩,
  ⟨"54", "Statutor…", false, ["Reg. 2 a…", "Reg. 2 c…"]⟩,
  ⟨"55", "Health P…", false, ["- rev. wit…"]⟩,
  ⟨"56", "Single U…", false, []⟩,
  ⟨"57", "Mental C…", true, ["- rev. 202…"]⟩,
  ⟨"58", "Coronavi…", false, []⟩,
  ⟨"59", "Rates (R…", false, []⟩,
  ⟨"6", "State Pe…", false, []⟩,
  ⟨"60", "Establis…", false, []⟩,
  ⟨"61", "Social S…", false, []⟩,
  ⟨"62", "Social F…", false, []⟩,
  ⟨"63", "Social F…", false, ["Reg. 6 a…"]⟩,
  ⟨"64", "Taxi Lic…", false, []⟩,
  ⟨"65", "Police T…", false, []⟩,
  ⟨"66", "Statutor…", false, []⟩,
  ⟨"67", "Discreti…", false, []⟩,
  ⟨"68", "Working …", false, []⟩,
  ⟨"69", "Maternit…", false, []⟩,
  ⟨"7", "State Pe…", false, []⟩,
  ⟨"71", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"72", "Planning…", false, []⟩,
  ⟨"73", "Misuse o…", false, []⟩,
  ⟨"74", "Local Go…", false, []⟩
]
private def catalogueNumbers : List String := ["38", "39", "4", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "5", "50", "51", "53", "54", "55", "56", "57", "58", "59", "6", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "7", "70", "71", "72", "73", "74"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .unmatchedNumber, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
