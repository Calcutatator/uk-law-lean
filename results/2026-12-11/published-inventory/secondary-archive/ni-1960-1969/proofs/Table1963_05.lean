import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"82", "Electora…", false, []⟩,
  ⟨"83", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"84", "Diving O…", true, ["- rev. 198…"]⟩,
  ⟨"85", "Work in …", true, ["- rev. 200…"]⟩,
  ⟨"86", "Construc…", true, ["- rev. 199…"]⟩,
  ⟨"87", "Construc…", true, ["- rev. 200…"]⟩,
  ⟨"88", "Order ap…", false, []⟩,
  ⟨"89", "Live Sto…", true, ["- rev. 196…"]⟩,
  ⟨"9", "Housing …", true, ["- rev. 199…"]⟩,
  ⟨"90", "No-Contr…", true, ["- rev. 196…"]⟩,
  ⟨"91", "Health A…", true, ["- rev. 196…"]⟩,
  ⟨"92", "Housing …", true, ["- spent"]⟩,
  ⟨"93", "Friendly…", true, ["- rev. 197…"]⟩,
  ⟨"94", "Industri…", true, ["- rev. 196…"]⟩,
  ⟨"95", "State Ex…", true, ["- spent"]⟩,
  ⟨"96", "Teachers…", true, ["- rev. 196…"]⟩,
  ⟨"97", "National…", false, ["- rev. wit…"]⟩,
  ⟨"98", "Intoxica…", true, ["- expired"]⟩,
  ⟨"99", "Teachers…", true, ["- rev. 196…"]⟩
]
private def catalogueNumbers : List String := ["82", "83", "84", "85", "86", "87", "88", "89", "9", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded] := by decide +kernel
