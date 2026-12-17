import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"64", "Local", false, []⟩,
  ⟨"65", "Local", false, []⟩,
  ⟨"66", "Local", false, []⟩,
  ⟨"67", "Local", false, []⟩,
  ⟨"68", "Handicap…", false, ["- rev. 195…"]⟩,
  ⟨"69", "Intercha…", false, ["- rev. 195…"]⟩,
  ⟨"7", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"70", "National…", false, []⟩,
  ⟨"71", "Health S…", false, ["Am.- 194…"]⟩,
  ⟨"72", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"73", "Local", true, []⟩,
  ⟨"74", "Public H…", true, ["- rev. 195…"]⟩,
  ⟨"75", "Public H…", true, ["- spent"]⟩,
  ⟨"76", "Health S…", true, ["- spent"]⟩,
  ⟨"77", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"78", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"79", "Governme…", true, ["- rev. 195…"]⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Ulster S…", true, ["- rev. 195…"]⟩,
  ⟨"81", "Health S…", true, ["- spent"]⟩,
  ⟨"82", "Health S…", true, ["- spent"]⟩,
  ⟨"83", "Aerated …", true, ["- rev. 194…"]⟩,
  ⟨"84", "Linen an…", true, ["- rev. 194…"]⟩,
  ⟨"85", "Local", true, []⟩,
  ⟨"86", "Local", true, []⟩,
  ⟨"87", "Local", true, []⟩,
  ⟨"88", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"89", "Educatio…", true, ["- rev. 195…"]⟩,
  ⟨"9", "Ministry…", true, ["- rev. 195…"]⟩,
  ⟨"90", "Public H…", true, ["- spent"]⟩,
  ⟨"91", "National…", false, ["Am.- 194…", "Appl. wi…"]⟩,
  ⟨"92", "National…", true, ["- spent"]⟩,
  ⟨"93", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"94", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"95", "Health S…", true, ["- spent"]⟩,
  ⟨"96", "Meetings…", true, ["- rev. 197…"]⟩,
  ⟨"97", "Nursery …", true, ["- rev. 197…"]⟩,
  ⟨"98", "Educatio…", false, []⟩,
  ⟨"99", "Health S…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["68", "69", "7", "70", "71", "74", "75", "76", "77", "78", "79", "80", "81", "82", "83", "84", "89", "9", "91", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent] := by decide +kernel
