import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"89", "National…", true, ["- rev. 193…"]⟩,
  ⟨"9", "Gas, Pay…", true, ["- expired"]⟩,
  ⟨"90", "National…", true, ["- spent"]⟩,
  ⟨"91", "No Detai…", true, []⟩,
  ⟨"92", "National…", true, ["- rev. 193…"]⟩,
  ⟨"93", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"94", "Industri…", true, ["- rev. 192…"]⟩,
  ⟨"95", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"96", "Payments…", true, ["- rev. 192…"]⟩,
  ⟨"97", "No Detai…", true, []⟩,
  ⟨"98", "National…", true, ["- rev. 193…"]⟩,
  ⟨"99", "Unemploy…", true, ["- rev. 192…"]⟩
]
private def catalogueNumbers : List String := ["89", "9", "90", "92", "93", "94", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .expired, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
