import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"56", "National…", true, ["- spent"]⟩,
  ⟨"57", "Motor Ve…", true, ["- expired"]⟩,
  ⟨"58", "Wild Bir…", true, ["- expired"]⟩,
  ⟨"59", "Poison R…", true, ["- rev. 195…"]⟩,
  ⟨"6", "Parliame…", true, ["- spent"]⟩,
  ⟨"60", "Local", true, []⟩,
  ⟨"61", "Electora…", true, ["- spent"]⟩,
  ⟨"62", "Poor Pri…", true, ["- rev. 196…"]⟩,
  ⟨"63", "Increase…", true, ["- rev. 194…"]⟩,
  ⟨"64", "County O…", true, ["- spent"]⟩,
  ⟨"65", "Woodwork…", true, ["- rev. 199…"]⟩,
  ⟨"66", "Electora…", true, ["- rev. 194…"]⟩,
  ⟨"67", "Local", true, []⟩,
  ⟨"68", "Ryegrass…", true, ["- expired"]⟩,
  ⟨"69", "Potato M…", true, ["- spent"]⟩,
  ⟨"7", "Local", true, []⟩,
  ⟨"70", "Local", true, []⟩,
  ⟨"71", "Local", true, []⟩,
  ⟨"72", "Local", true, []⟩,
  ⟨"73", "Local", true, []⟩,
  ⟨"74", "Housing …", true, ["- spent"]⟩,
  ⟨"75", "Ryegrass…", true, ["- expired"]⟩,
  ⟨"76", "Local", true, []⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Local", true, []⟩,
  ⟨"79", "Local Au…", true, ["- rev. 196…"]⟩,
  ⟨"8", "Parliame…", true, ["- expired"]⟩,
  ⟨"80", "County C…", true, ["- rev. 196…"]⟩,
  ⟨"81", "County B…", true, ["- spent"]⟩,
  ⟨"82", "Borough …", true, ["- spent"]⟩,
  ⟨"83", "Electora…", true, ["- rev. 194…"]⟩,
  ⟨"84", "Electora…", true, ["- expired"]⟩,
  ⟨"85", "Local", true, []⟩,
  ⟨"86", "Intoxica…", true, ["- expired"]⟩,
  ⟨"87", "Workmen'…", true, ["- spent"]⟩,
  ⟨"88", "Superann…", true, ["- rev. 195…"]⟩,
  ⟨"89", "Electora…", true, ["- rev. 196…"]⟩,
  ⟨"9", "Emergenc…", true, ["- spent"]⟩,
  ⟨"90", "Local", true, []⟩,
  ⟨"91", "Electora…", true, ["- expired"]⟩,
  ⟨"92", "Housing …", true, ["- rev. 195…"]⟩,
  ⟨"93", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"94", "Electora…", true, ["- rev. 195…"]⟩,
  ⟨"95", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"96", "Restrict…", true, ["- spent"]⟩,
  ⟨"97", "Retail B…", true, ["- rev. 194…"]⟩,
  ⟨"98", "Furnitur…", true, ["- rev. 194…"]⟩,
  ⟨"99", "Utility …", true, ["- rev. 194…"]⟩
]
private def catalogueNumbers : List String := ["56", "58", "59", "6", "61", "62", "63", "64", "65", "66", "68", "69", "74", "75", "79", "8", "80", "81", "82", "84", "87", "88", "89", "9", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .expired, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .expired, .spent, .spent, .expired, .revocationRecorded, .expired, .revocationRecorded, .spent, .spent, .expired, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
