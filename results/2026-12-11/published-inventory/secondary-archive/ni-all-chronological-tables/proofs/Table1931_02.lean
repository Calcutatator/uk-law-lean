import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"78", "No Detai…", true, []⟩,
  ⟨"79", "No Detai…", true, []⟩,
  ⟨"8", "Sale of …", true, ["- spent"]⟩,
  ⟨"80", "No Detai…", true, []⟩,
  ⟨"81", "No Detai…", true, []⟩,
  ⟨"82", "Constabu…", false, ["Am. - 19…"]⟩,
  ⟨"83", "Marketin…", true, ["- spent"]⟩,
  ⟨"84", "Secondar…", true, ["- rev. 193…"]⟩,
  ⟨"85", "Unlawful…", true, ["- rev. 195…"]⟩,
  ⟨"86", "Local", true, []⟩,
  ⟨"87", "Local", true, []⟩,
  ⟨"88", "Intoxica…", true, ["- expired"]⟩,
  ⟨"89", "Unemploy…", true, ["- expired"]⟩,
  ⟨"9", "Local", true, []⟩,
  ⟨"90", "National…", true, ["- rev. 193…"]⟩,
  ⟨"91", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"92", "Poor Law…", true, ["- spent"]⟩,
  ⟨"93", "Public H…", true, ["- spent"]⟩,
  ⟨"94", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"95", "Agricult…", true, ["- rev. 193…"]⟩,
  ⟨"96", "Local", true, []⟩,
  ⟨"97", "Local", true, []⟩,
  ⟨"98", "Technica…", true, ["- rev. 193…"]⟩,
  ⟨"99", "Treasury…", true, ["- rev. 193…"]⟩
]
private def catalogueNumbers : List String := ["8", "82", "83", "84", "85", "88", "89", "90", "91", "92", "93", "94", "95", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .expired, .expired, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
