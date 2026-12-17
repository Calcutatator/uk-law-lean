import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"75", "Ulster 3…", true, ["- rev. 195…"]⟩,
  ⟨"76", "Feeding …", true, ["- rev. 194…"]⟩,
  ⟨"77", "Unemploy…", true, ["- spent"]⟩,
  ⟨"78", "Temporar…", true, []⟩,
  ⟨"79", "Temporar…", true, []⟩,
  ⟨"8", "Fire Wat…", true, ["- rev. 194…"]⟩,
  ⟨"80", "Temporar…", true, []⟩,
  ⟨"81", "Temporar…", true, []⟩,
  ⟨"82", "Temporar…", true, []⟩,
  ⟨"83", "Temporar…", true, []⟩,
  ⟨"84", "Temporar…", true, []⟩,
  ⟨"85", "Civil De…", true, ["- spent"]⟩,
  ⟨"86", "Local", true, []⟩,
  ⟨"87", "Defence …", true, ["- spent"]⟩,
  ⟨"88", "Local", true, []⟩,
  ⟨"89", "Civil De…", true, ["- spent"]⟩,
  ⟨"9", "Emergenc…", true, ["- rev. 194…"]⟩,
  ⟨"90", "Undertak…", true, ["- rev. 194…"]⟩,
  ⟨"91", "Temporar…", true, []⟩,
  ⟨"92", "Temporar…", true, []⟩,
  ⟨"93", "Temporar…", true, []⟩,
  ⟨"94", "Factorie…", true, ["- rev. 197…"]⟩,
  ⟨"95", "Special …", true, ["- rev. 194…"]⟩,
  ⟨"96", "Ulster S…", true, ["- rev. 194…"]⟩,
  ⟨"97", "Local", true, []⟩,
  ⟨"98", "Reserve …", true, ["- rev. 194…"]⟩,
  ⟨"99", "Local", true, []⟩
]
private def catalogueNumbers : List String := ["75", "76", "77", "8", "85", "87", "89", "9", "90", "94", "95", "96", "98"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
