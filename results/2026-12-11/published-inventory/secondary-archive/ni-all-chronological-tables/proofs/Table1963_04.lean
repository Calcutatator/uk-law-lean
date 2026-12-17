import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"39", "Local", true, []⟩,
  ⟨"4", "Local", true, []⟩,
  ⟨"40", "Youth Em…", true, ["- spent"]⟩,
  ⟨"41", "Quarries…", true, ["- rev. 200…"]⟩,
  ⟨"42", "Roads (S…", false, []⟩,
  ⟨"43", "Training…", true, ["- expired"]⟩,
  ⟨"44", "Milk Reg…", true, ["- rev. 198…"]⟩,
  ⟨"45", "Intermed…", true, ["- rev. 196…"]⟩,
  ⟨"46", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"47", "Nursery …", true, ["- rev. 197…"]⟩,
  ⟨"48", "Primary …", true, ["- rev. 197…"]⟩,
  ⟨"49", "Handicap…", true, ["- rev. 197…"]⟩,
  ⟨"5", "Accredit…", true, ["- rev. 196…"]⟩,
  ⟨"50", "Local", true, []⟩,
  ⟨"51", "Hotel Gr…", true, ["- rev. 201…"]⟩,
  ⟨"52", "Meat (St…", true, ["- rev. 196…"]⟩,
  ⟨"53", "Land Law…", true, ["- rev. 196…"]⟩,
  ⟨"54", "Brush an…", true, ["- rev. 196…"]⟩,
  ⟨"55", "Local", true, []⟩,
  ⟨"56", "Milk Mar…", false, []⟩,
  ⟨"57", "Accredit…", true, ["- supersed…"]⟩,
  ⟨"58", "National…", true, ["- spent"]⟩,
  ⟨"59", "National…", true, ["- spent"]⟩,
  ⟨"6", "Local", true, []⟩,
  ⟨"60", "Betting …", true, ["- spent"]⟩,
  ⟨"61", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"62", "Further …", true, ["- rev. 196…"]⟩,
  ⟨"63", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"64", "Royal Ul…", false, ["Am.- 196…"]⟩,
  ⟨"65", "Ulster S…", false, ["Am. - 19…"]⟩,
  ⟨"66", "Local", true, []⟩,
  ⟨"67", "Local", true, []⟩,
  ⟨"68", "Control …", false, []⟩,
  ⟨"69", "Trolling…", true, ["- spent"]⟩,
  ⟨"7", "Increase…", false, []⟩,
  ⟨"70", "Housing …", true, ["- spent"]⟩,
  ⟨"71", "National…", true, ["- spent"]⟩,
  ⟨"72", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"73", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"74", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"75", "Motor Ve…", true, ["- rev. 196…"]⟩,
  ⟨"76", "Welfare …", true, ["- rev. 196…"]⟩,
  ⟨"77", "Ministri…", false, []⟩,
  ⟨"78", "Pensions…", true, ["- rev. 197…"]⟩,
  ⟨"79", "Motor Ve…", false, ["Am. - 19…"]⟩,
  ⟨"8", "Compulso…", true, ["- rev. 196…"]⟩,
  ⟨"80", "Superann…", false, []⟩,
  ⟨"81", "Aerated …", true, ["- rev. 196…"]⟩
]
private def catalogueNumbers : List String := ["40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "5", "51", "52", "54", "56", "57", "58", "59", "60", "61", "62", "63", "64", "65", "68", "69", "7", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "8", "80", "81"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .noClassifiedEnding, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
