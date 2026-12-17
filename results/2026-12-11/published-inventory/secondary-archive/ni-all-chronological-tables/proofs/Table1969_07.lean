import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"71", "7% Ulste…", true, ["- spent"]⟩,
  ⟨"72", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"73", "Silage P…", true, ["- expired"]⟩,
  ⟨"74", "Ulster C…", true, ["- rev. 197…"]⟩,
  ⟨"75", "Local", true, []⟩,
  ⟨"76", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"77", "Roads (S…", false, ["Am.- 197…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…", "Sch. 3 r…"]⟩,
  ⟨"78", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"79", "Eel Fish…", true, ["- rev. 197…"]⟩,
  ⟨"8", "National…", true, ["- rev. 197…"]⟩,
  ⟨"80", "Eel Fish…", true, ["- rev. 197…"]⟩,
  ⟨"81", "Fire Ser…", true, ["- rev. 197…"]⟩,
  ⟨"82", "Linen an…", true, ["- rev. 197…"]⟩,
  ⟨"83", "Local", true, []⟩,
  ⟨"84", "National…", true, ["- rev. 197…"]⟩,
  ⟨"85", "Family A…", true, ["- rev. 197…"]⟩,
  ⟨"86", "National…", true, ["- rev. 197…"]⟩,
  ⟨"87", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"88", "Road Tra…", false, []⟩,
  ⟨"89", "Redundan…", true, ["- spent"]⟩,
  ⟨"9", "Roads (S…", false, ["Sch. 2 a…", "Sch. 3 r…"]⟩,
  ⟨"90", "National…", true, ["- spent"]⟩,
  ⟨"91", "Fisherie…", true, ["- rev. 198…"]⟩,
  ⟨"92", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"93", "Nursery …", true, ["- rev. 197…"]⟩,
  ⟨"94", "Roads (S…", true, ["- spent"]⟩,
  ⟨"95", "Nursery …", true, ["- rev. 197…"]⟩,
  ⟨"96", "Treatmen…", false, []⟩,
  ⟨"97", "Local", true, []⟩,
  ⟨"98", "Goods Ve…", true, ["- rev. 198…"]⟩,
  ⟨"99", "Public S…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["71", "72", "74", "76", "77", "78", "79", "8", "80", "81", "82", "84", "85", "86", "87", "88", "89", "9", "90", "91", "92", "93", "94", "95", "96", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
