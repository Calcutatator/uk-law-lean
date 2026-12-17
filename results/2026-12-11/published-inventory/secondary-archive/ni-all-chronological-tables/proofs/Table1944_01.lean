import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"49", "Contribu…", true, ["- spent"]⟩,
  ⟨"5", "Local", true, []⟩,
  ⟨"50", "Variatio…", true, ["- spent"]⟩,
  ⟨"51", "Ryegrass…", false, ["- expired"]⟩,
  ⟨"52", "Ryegrass…", false, ["- expired"]⟩,
  ⟨"53", "Local", true, []⟩,
  ⟨"54", "Local", true, []⟩,
  ⟨"55", "Control …", true, ["- rev. 194…"]⟩,
  ⟨"56", "Exercise…", true, ["- spent"]⟩,
  ⟨"57", "Intoxica…", true, ["- expired"]⟩,
  ⟨"58", "Planning…", true, ["- spent"]⟩,
  ⟨"59", "Motor Ve…", true, ["- expired"]⟩,
  ⟨"6", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"60", "Local", true, []⟩,
  ⟨"61", "Ministri…", false, ["Am. - 19…"]⟩,
  ⟨"62", "Teachers…", true, ["- spent"]⟩,
  ⟨"63", "Teachers…", true, ["- spent"]⟩,
  ⟨"64", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"65", "Local", true, []⟩,
  ⟨"66", "Solicito…", true, ["- spent"]⟩,
  ⟨"67", "Parliame…", true, ["- expired"]⟩,
  ⟨"68", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"69", "Tillage …", true, ["- expired"]⟩,
  ⟨"7", "King's S…", true, ["- expired"]⟩,
  ⟨"70", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"71", "Drainage…", true, ["- rev. 194…"]⟩,
  ⟨"72", "Increase…", true, ["- rev. 195…"]⟩,
  ⟨"73", "Increase…", true, ["- rev. 194…"]⟩,
  ⟨"74", "Housing …", true, ["- spent"]⟩,
  ⟨"75", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"76", "Prisons …", true, ["- rev. 195…"]⟩,
  ⟨"77", "Fire Wat…", true, ["- spent"]⟩,
  ⟨"78", "Scutch M…", true, ["- rev. 194…"]⟩,
  ⟨"79", "Local", true, []⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Grass Se…", true, ["- rev. 194…"]⟩,
  ⟨"81", "Reinstat…", true, ["- spent"]⟩,
  ⟨"82", "Public S…", true, ["- spent"]⟩,
  ⟨"83", "Unemploy…", true, ["- spent"]⟩,
  ⟨"84", "National…", true, ["- spent"]⟩,
  ⟨"85", "Malone T…", true, ["- rev. 194…"]⟩,
  ⟨"86", "Non-Cont…", true, ["- spent"]⟩,
  ⟨"87", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"88", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"89", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"9", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"90", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"91", "Teachers…", true, ["- spent"]⟩,
  ⟨"92", "Teachers…", true, ["- spent"]⟩,
  ⟨"93", "Teachers…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["49", "50", "51", "55", "56", "57", "58", "59", "6", "61", "62", "63", "64", "66", "67", "68", "69", "70", "72", "73", "74", "75", "76", "77", "78", "80", "81", "82", "83", "84", "85", "86", "87", "88", "89", "9", "90", "91", "92", "93"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .spent, .expired, .revocationRecorded, .spent, .expired, .spent, .expired, .revocationRecorded, .noClassifiedEnding, .spent, .spent, .spent, .spent, .expired, .expired, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent] := by decide +kernel
