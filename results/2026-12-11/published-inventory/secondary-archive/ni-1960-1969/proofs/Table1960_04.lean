import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"83", "Roads (S…", false, ["Am. - 19…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"84", "Educatio…", true, ["- rev. 197…"]⟩,
  ⟨"85", "National…", false, ["Regs. 1,…", "Reg. 5 r…"]⟩,
  ⟨"86", "First Ai…", true, ["- rev. 198…"]⟩,
  ⟨"87", "Building…", true, ["- rev. 196…"]⟩,
  ⟨"88", "Docks (F…", true, ["- rev. 198…"]⟩,
  ⟨"89", "Governme…", true, ["- rev. 196…"]⟩,
  ⟨"9", "Bee Pest…", true, ["- rev. 196…"]⟩,
  ⟨"90", "Intoxica…", true, ["- expired"]⟩,
  ⟨"91", "Public S…", true, ["- rev. 199…"]⟩,
  ⟨"92", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"93", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"94", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"95", "Transpor…", true, ["- spent"]⟩,
  ⟨"96", "Transpor…", true, ["- spent"]⟩,
  ⟨"97", "Local", true, []⟩,
  ⟨"98", "Milk and…", true, ["- rev. 196…"]⟩,
  ⟨"99", "Game Pre…", true, ["- expired"]⟩
]
private def catalogueNumbers : List String := ["83", "84", "85", "86", "87", "88", "89", "9", "90", "91", "92", "93", "94", "95", "96", "98"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded] := by decide +kernel
