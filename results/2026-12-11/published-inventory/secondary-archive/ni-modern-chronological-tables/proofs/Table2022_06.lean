import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"46", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"47", "Health P…", false, []⟩,
  ⟨"48", "Marriage…", false, []⟩,
  ⟨"49", "Withdraw…", true, []⟩,
  ⟨"5", "Financia…", false, ["Sch. am.…"]⟩,
  ⟨"50", "Rates (R…", false, []⟩,
  ⟨"51", "Rates (S…", false, []⟩,
  ⟨"52", "Domestic…", false, []⟩,
  ⟨"53", "Withdraw…", true, []⟩,
  ⟨"54", "Environm…", false, []⟩,
  ⟨"55", "Withdraw…", true, []⟩,
  ⟨"56", "Withdraw…", true, []⟩,
  ⟨"57", "Domestic…", false, []⟩,
  ⟨"58", "Clearway…", false, []⟩,
  ⟨"59", "Domestic…", false, []⟩,
  ⟨"6", "Health P…", false, []⟩,
  ⟨"60", "Narrow W…", false, []⟩,
  ⟨"61", "Newry Ri…", false, []⟩,
  ⟨"62", "Social S…", false, []⟩,
  ⟨"63", "Licensin…", false, []⟩,
  ⟨"64", "Foreglen…", false, []⟩,
  ⟨"65", "Parole C…", false, []⟩,
  ⟨"66", "Vennel, …", false, []⟩,
  ⟨"67", "Public S…", false, []⟩,
  ⟨"68", "Marine L…", false, []⟩,
  ⟨"69", "Pension …", true, ["- rev. 202…"]⟩,
  ⟨"7", "Parking …", false, []⟩,
  ⟨"70", "Building…", false, []⟩,
  ⟨"71", "Building…", false, []⟩,
  ⟨"72", "Public I…", false, []⟩,
  ⟨"73", "Judicial…", false, []⟩,
  ⟨"74", "Proceeds…", false, []⟩,
  ⟨"75", "Educatio…", false, []⟩,
  ⟨"76", "Rates (E…", false, []⟩,
  ⟨"77", "Rates (T…", false, []⟩,
  ⟨"78", "Licensin…", false, []⟩,
  ⟨"79", "Licensin…", false, []⟩,
  ⟨"8", "Crankill…", false, []⟩,
  ⟨"80", "Rates (C…", false, []⟩,
  ⟨"81", "Rates (C…", false, []⟩,
  ⟨"82", "Public S…", false, []⟩,
  ⟨"83", "Occupati…", false, []⟩,
  ⟨"84", "Social S…", false, []⟩,
  ⟨"85", "Licensin…", false, []⟩
]
private def catalogueNumbers : List String := ["46", "47", "48", "5", "50", "51", "52", "54", "57", "58", "59", "6", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "7", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "8", "80", "81", "82", "83", "84", "85"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
