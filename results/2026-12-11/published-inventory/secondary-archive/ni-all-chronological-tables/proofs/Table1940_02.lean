import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"56", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"57", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"58", "Local Go…", true, ["- rev. 194…"]⟩,
  ⟨"59", "Unemploy…", true, ["- spent"]⟩,
  ⟨"6", "County B…", true, ["- rev. 194…"]⟩,
  ⟨"60", "National…", true, ["- spent"]⟩,
  ⟨"61", "Civil Au…", true, ["- rev. 194…"]⟩,
  ⟨"62", "Contribu…", true, ["- spent"]⟩,
  ⟨"63", "Public S…", true, ["- rev. 194…"]⟩,
  ⟨"64", "Local", true, []⟩,
  ⟨"65", "Repair o…", true, ["- spent"]⟩,
  ⟨"66", "Lifting …", true, ["- expired"]⟩,
  ⟨"67", "Malone T…", true, ["- rev. 194…"]⟩,
  ⟨"68", "Local", true, []⟩,
  ⟨"69", "Public S…", true, ["- rev. 194…"]⟩,
  ⟨"7", "Unions a…", true, ["- rev. 194…"]⟩,
  ⟨"70", "Public S…", true, ["- rev. 194…"]⟩,
  ⟨"71", "Motor Ca…", true, ["- rev. 194…"]⟩,
  ⟨"72", "Motor Ca…", true, ["- rev. 195…"]⟩,
  ⟨"73", "Public S…", true, ["- rev. 195…"]⟩,
  ⟨"74", "Industri…", true, ["- spent"]⟩,
  ⟨"75", "Friendly…", true, ["- spent"]⟩,
  ⟨"76", "Factorie…", false, []⟩,
  ⟨"77", "Excheque…", true, ["- rev. 195…"]⟩,
  ⟨"78", "Unemploy…", true, ["- spent"]⟩,
  ⟨"79", "Public S…", true, ["- rev. 194…"]⟩,
  ⟨"8", "Urban Di…", true, ["- rev. 194…"]⟩,
  ⟨"80", "Local", true, []⟩,
  ⟨"81", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"82", "Suppleme…", true, ["- rev. 194…"]⟩,
  ⟨"83", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"84", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"85", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"86", "Unemploy…", true, ["- spent"]⟩,
  ⟨"87", "Butter a…", true, ["- spent"]⟩,
  ⟨"88", "Unemploy…", true, ["- spent"]⟩,
  ⟨"89", "Suppleme…", true, ["- spent"]⟩,
  ⟨"9", "Unemploy…", true, ["- spent"]⟩,
  ⟨"90", "Suppleme…", true, ["- spent"]⟩,
  ⟨"91", "Civil De…", true, ["- susp. by…"]⟩,
  ⟨"92", "Civil Au…", true, ["- rev. 194…"]⟩,
  ⟨"93", "Civil De…", true, ["- susp. by…"]⟩,
  ⟨"94", "Local", true, []⟩,
  ⟨"95", "Belfast …", true, ["- expired"]⟩,
  ⟨"96", "Intoxica…", true, ["- expired"]⟩
]
private def catalogueNumbers : List String := ["56", "57", "58", "59", "6", "60", "61", "62", "63", "65", "66", "67", "69", "7", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "8", "81", "82", "83", "84", "85", "86", "87", "88", "89", "9", "91", "92", "93", "95", "96"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.expired, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .spent, .spent, .spent, .spent, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .expired, .expired] := by decide +kernel
