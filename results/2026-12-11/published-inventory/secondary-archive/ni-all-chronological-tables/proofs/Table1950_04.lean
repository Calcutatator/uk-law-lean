import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"61", "Local", true, []⟩,
  ⟨"62", "Aerated …", true, ["- rev. 197…"]⟩,
  ⟨"63", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"64", "Coke Sup…", true, ["- spent"]⟩,
  ⟨"65", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"66", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"67", "National…", true, ["- rev 1962…"]⟩,
  ⟨"68", "Road Veh…", true, ["- rev. 195…"]⟩,
  ⟨"69", "Local", true, []⟩,
  ⟨"7", "Local", true, []⟩,
  ⟨"70", "Superann…", false, []⟩,
  ⟨"71", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"72", "Motor Ve…", true, ["- expired"]⟩,
  ⟨"73", "Public H…", true, ["- spent"]⟩,
  ⟨"74", "Scientif…", true, ["- rev. 195…"]⟩,
  ⟨"75", "Local", true, []⟩,
  ⟨"76", "Local Go…", true, ["- rev. 196…"]⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Mechanic…", true, ["- spent"]⟩,
  ⟨"79", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"8", "Gas - Ra…", true, ["- expired"]⟩,
  ⟨"80", "Housing …", true, ["- expired"]⟩,
  ⟨"81", "Housing …", true, ["- rev. 195…"]⟩,
  ⟨"82", "Housing …", true, ["- rev. 195…"]⟩,
  ⟨"83", "Welfare …", true, ["- rev. 195…"]⟩,
  ⟨"84", "National…", true, ["- rev. 195…"]⟩,
  ⟨"85", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"86", "Adoption…", true, ["- rev. 196…"]⟩,
  ⟨"87", "Factorie…", false, ["Am.- 195…"]⟩,
  ⟨"88", "Intoxica…", true, ["- expired"]⟩,
  ⟨"89", "Intercha…", true, ["- rev. 195…"]⟩,
  ⟨"9", "Pharmacy…", true, ["- spent"]⟩,
  ⟨"90", "Control …", true, ["- rev. 195…"]⟩,
  ⟨"91", "Marketin…", true, ["- spent"]⟩,
  ⟨"92", "Dangerou…", true, ["- spent"]⟩,
  ⟨"93", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"94", "Employme…", true, ["- rev. 195…"]⟩,
  ⟨"95", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"96", "Parliame…", true, ["supersed…"]⟩,
  ⟨"97", "Ulster S…", false, ["Am.- 195…", "Sch. 6 a…"]⟩,
  ⟨"98", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"99", "Royal Ul…", true, ["- rev. 195…"]⟩
]
private def catalogueNumbers : List String := ["62", "63", "64", "65", "66", "67", "68", "70", "71", "73", "74", "76", "78", "79", "8", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "9", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .expired, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
