import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"83", "Marketin…", true, ["- expired"]⟩,
  ⟨"84", "Local", true, []⟩,
  ⟨"85", "Superann…", false, []⟩,
  ⟨"86", "County B…", true, ["- rev. 195…"]⟩,
  ⟨"87", "Teachers…", true, ["- spent"]⟩,
  ⟨"88", "Local", true, []⟩,
  ⟨"89", "Local", true, []⟩,
  ⟨"9", "Summary …", true, ["- spent"]⟩,
  ⟨"90", "Marketin…", true, ["- expired"]⟩,
  ⟨"91", "Exported…", true, ["supersed…"]⟩,
  ⟨"92", "Local", true, []⟩,
  ⟨"93", "Malone T…", true, ["- rev. 194…"]⟩,
  ⟨"94", "Local Au…", true, ["- rev. 196…"]⟩,
  ⟨"95", "Sale of …", true, ["- spent"]⟩,
  ⟨"96", "Revaluat…", true, ["- rev. 196…"]⟩,
  ⟨"97", "Petty Se…", true, ["- spent"]⟩,
  ⟨"98", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"99", "Marketin…", true, ["- expired"]⟩
]
private def catalogueNumbers : List String := ["85", "86", "87", "9", "91", "93", "94", "95", "96", "97", "98"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .spent, .spent, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .expired] := by decide +kernel
