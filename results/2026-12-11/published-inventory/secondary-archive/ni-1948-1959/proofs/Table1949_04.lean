import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"73", "National…", true, ["- spent"]⟩,
  ⟨"74", "National…", true, ["- rev. 195…"]⟩,
  ⟨"75", "National…", true, ["- rev. 195…"]⟩,
  ⟨"76", "Welfare …", true, ["- rev. 195…"]⟩,
  ⟨"77", "O. in Co…", true, ["- spent"]⟩,
  ⟨"78", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"79", "Petroleu…", true, ["- rev. 200…"]⟩,
  ⟨"8", "Mental H…", true, ["- rev. 195…"]⟩,
  ⟨"80", "Petroleu…", true, ["- rev. 198…"]⟩,
  ⟨"81", "Control …", true, ["- spent"]⟩,
  ⟨"82", "National…", true, ["- rev. 195…"]⟩,
  ⟨"83", "National…", true, ["- rev. 201…"]⟩,
  ⟨"84", "National…", true, ["- rev. 197…"]⟩,
  ⟨"85", "Control …", true, ["- rev. 196…"]⟩,
  ⟨"86", "Local", true, []⟩,
  ⟨"87", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"88", "Raw Opiu…", true, ["- rev. 196…"]⟩,
  ⟨"89", "Dangerou…", true, ["- rev. 196…"]⟩,
  ⟨"9", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"90", "Mental H…", true, ["- spent"]⟩,
  ⟨"91", "Local", true, []⟩,
  ⟨"92", "Local", true, []⟩,
  ⟨"93", "Local", true, []⟩,
  ⟨"94", "Brush an…", true, ["- rev. 195…"]⟩,
  ⟨"95", "Local", true, []⟩,
  ⟨"96", "Intoxica…", true, ["- expired"]⟩,
  ⟨"97", "Industri…", false, []⟩,
  ⟨"98", "Technica…", true, ["- rev. 196…"]⟩,
  ⟨"99", "Motor Ve…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["73", "74", "75", "76", "77", "78", "79", "8", "80", "81", "82", "83", "84", "87", "88", "89", "9", "90", "94", "96", "97", "98"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .expired, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
