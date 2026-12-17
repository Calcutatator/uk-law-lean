import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"46", "Rates (R…", false, []⟩,
  ⟨"460", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"461", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"462", "Sex Disc…", false, ["Reg. 4 a…"]⟩,
  ⟨"47", "Rates (M…", false, []⟩,
  ⟨"48", "Licensin…", false, []⟩,
  ⟨"49", "Superann…", false, []⟩,
  ⟨"5", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"50", "Superann…", false, []⟩,
  ⟨"51", "Superann…", false, []⟩,
  ⟨"52", "Removal …", false, []⟩,
  ⟨"53", "Waiting …", false, ["Art. 3 a…"]⟩,
  ⟨"54", "Cycle Ro…", false, []⟩,
  ⟨"55", "Bus Lane…", true, ["- rev. 201…"]⟩,
  ⟨"56", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"57", "Universi…", false, []⟩,
  ⟨"58", "Shanksbr…", false, []⟩,
  ⟨"59", "Planning…", false, ["- rev. wit…"]⟩,
  ⟨"6", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"60", "Malone B…", false, []⟩,
  ⟨"61", "Statutor…", false, []⟩,
  ⟨"62", "Educatio…", false, []⟩,
  ⟨"63", "Prohibit…", false, ["Art. 3 a…"]⟩,
  ⟨"64", "Police S…", false, []⟩,
  ⟨"65", "Aujeszky…", false, ["Art. 9 a…", "Art. 16 …"]⟩,
  ⟨"66", "Aujeszky…", false, []⟩,
  ⟨"67", "Pigs (Re…", false, ["Art. 11 …"]⟩,
  ⟨"68", "Health (…", false, []⟩,
  ⟨"69", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"7", "Motor Ve…", false, []⟩,
  ⟨"70", "Westbour…", false, []⟩,
  ⟨"71", "Firefigh…", true, ["- rev. 201…"]⟩,
  ⟨"72", "New Fire…", true, ["- rev. 201…"]⟩,
  ⟨"73", "Travelli…", false, []⟩,
  ⟨"74", "Road Tra…", false, []⟩,
  ⟨"75", "Loading …", false, []⟩,
  ⟨"76", "Prohibit…", false, ["Art. 3 a…"]⟩,
  ⟨"77", "Road Tra…", false, []⟩,
  ⟨"78", "Health a…", false, []⟩,
  ⟨"79", "Rates (S…", true, ["- rev. 201…"]⟩
]
private def catalogueNumbers : List String := ["46", "460", "461", "462", "47", "48", "49", "5", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "6", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "7", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
