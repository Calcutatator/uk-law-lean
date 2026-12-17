import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"50", "Local", true, []⟩,
  ⟨"51", "Brush an…", true, ["- rev. 196…"]⟩,
  ⟨"52", "Superann…", true, ["- rev. 197…"]⟩,
  ⟨"53", "Readymad…", true, ["- rev. 196…"]⟩,
  ⟨"54", "Mental H…", false, []⟩,
  ⟨"55", "Mental H…", false, ["Am. - 19…"]⟩,
  ⟨"56", "Brush an…", true, ["- rev. 196…"]⟩,
  ⟨"57", "Local", true, []⟩,
  ⟨"58", "Local", true, []⟩,
  ⟨"59", "Betting …", true, ["- spent"]⟩,
  ⟨"6", "Road Veh…", true, ["- rev. 196…"]⟩,
  ⟨"60", "Mental H…", true, ["- rev. 197…"]⟩,
  ⟨"61", "Special …", true, ["- spent"]⟩,
  ⟨"62", "Importat…", false, ["Am. - 19…"]⟩,
  ⟨"63", "Parliame…", true, ["- spent"]⟩,
  ⟨"64", "National…", true, ["- rev. 197…"]⟩,
  ⟨"65", "National…", false, ["Am. - 19…"]⟩,
  ⟨"66", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"67", "Local Go…", true, ["- rev. 196…"]⟩,
  ⟨"68", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"69", "Mental H…", true, ["- rev. 198…"]⟩,
  ⟨"7", "Agricult…", true, ["- rev. 196…"]⟩,
  ⟨"70", "Resident…", true, ["- rev. 196…"]⟩,
  ⟨"71", "Rate of …", true, ["- rev. 196…"]⟩,
  ⟨"72", "Diseases…", false, ["- rev. wit…"]⟩,
  ⟨"73", "Poultry …", true, ["- rev. 196…"]⟩,
  ⟨"74", "Accredit…", true, ["- spent"]⟩,
  ⟨"75", "Accredit…", true, ["- supersed…"]⟩,
  ⟨"76", "Local", true, []⟩,
  ⟨"77", "Superann…", true, ["- rev. 197…"]⟩,
  ⟨"78", "Local", true, []⟩,
  ⟨"79", "Silage P…", true, ["- supersed…"]⟩,
  ⟨"8", "Gas Mete…", true, ["- rev. 197…"]⟩,
  ⟨"80", "Cattle H…", true, ["- supersed…"]⟩,
  ⟨"81", "Shirtmak…", true, ["- rev. 196…"]⟩,
  ⟨"82", "Paper Bo…", true, ["- rev. 196…"]⟩,
  ⟨"83", "Electora…", true, ["- spent"]⟩,
  ⟨"84", "Electora…", true, ["- spent"]⟩,
  ⟨"85", "Intoxica…", true, ["- expired"]⟩,
  ⟨"86", "Cattle (…", true, ["- spent"]⟩,
  ⟨"87", "Electora…", true, ["- spent"]⟩,
  ⟨"88", "Supreme …", true, ["- rev. 198…"]⟩,
  ⟨"89", "Electora…", true, ["- spent"]⟩,
  ⟨"9", "Housing …", true, ["- spent"]⟩,
  ⟨"90", "Emulsifi…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["51", "52", "53", "54", "55", "56", "59", "6", "60", "61", "62", "63", "64", "65", "66", "67", "68", "69", "7", "70", "71", "72", "73", "74", "75", "77", "79", "8", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "9", "90"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .spent, .expired, .spent, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded] := by decide +kernel
