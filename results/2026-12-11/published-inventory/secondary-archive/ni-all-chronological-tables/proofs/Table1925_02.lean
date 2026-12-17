import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"64", "Special …", true, ["- rev. 192…"]⟩,
  ⟨"65", "National…", true, ["- spent"]⟩,
  ⟨"66", "Teachers…", true, ["- spent"]⟩,
  ⟨"67", "Unemploy…", true, ["- expired"]⟩,
  ⟨"68", "Census o…", true, ["- spent"]⟩,
  ⟨"69", "Workmen'…", true, ["- rev. 192…"]⟩,
  ⟨"7", "Local", true, []⟩,
  ⟨"70", "Unemploy…", true, ["- rev. 192…"]⟩,
  ⟨"71", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"72", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"73", "Live Sto…", true, ["- rev. 192…"]⟩,
  ⟨"74", "Local", true, []⟩,
  ⟨"75", "Census o…", true, ["- spent"]⟩,
  ⟨"76", "Public H…", true, ["- rev. 193…"]⟩,
  ⟨"77", "Land Pur…", true, ["- spent"]⟩,
  ⟨"78", "No Detai…", true, []⟩,
  ⟨"79", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Explosiv…", true, ["- rev. 195…"]⟩,
  ⟨"81", "Explosiv…", true, ["- rev. 200…"]⟩,
  ⟨"82", "Trade Bo…", true, []⟩,
  ⟨"83", "National…", true, []⟩,
  ⟨"84", "Land Acq…", true, ["- rev. 193…"]⟩,
  ⟨"85", "Prisons,…", true, ["- rev. 193…"]⟩,
  ⟨"86", "Prisons,…", true, ["- rev. 192…"]⟩,
  ⟨"87", "Unemploy…", true, ["- spent"]⟩,
  ⟨"88", "Assistan…", true, ["- rev.1939…"]⟩,
  ⟨"89", "Parliame…", true, ["- spent"]⟩,
  ⟨"9", "Gas, Rat…", true, ["- expired"]⟩,
  ⟨"90", "Prisons,…", true, ["- rev. 195…"]⟩,
  ⟨"91", "Prisons:…", true, ["- rev. 195…"]⟩,
  ⟨"92", "Land Tru…", true, ["- spent"]⟩,
  ⟨"93", "Land (Pr…", true, ["- spent"]⟩,
  ⟨"94", "Local", true, []⟩,
  ⟨"95", "Teachers…", true, ["- spent"]⟩,
  ⟨"96", "Local", true, []⟩,
  ⟨"97", "Local", true, ["- spent"]⟩,
  ⟨"98", "Prisons …", true, []⟩,
  ⟨"99", "Dispensa…", true, []⟩
]
private def catalogueNumbers : List String := ["64", "65", "66", "67", "69", "70", "71", "72", "73", "757", "76", "77", "79", "80", "81", "82", "83", "84", "85", "86", "87", "89", "9", "90", "91", "92", "93", "95", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .unmatchedNumber, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .expired, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding] := by decide +kernel
