import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"75", "Public S…", true, ["- rev. 193…"]⟩,
  ⟨"76", "Local", true, []⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Lead Pai…", true, ["- rev. 198…"]⟩,
  ⟨"79", "Lead Pai…", true, ["- rev. 198…"]⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Contribu…", true, ["- spent"]⟩,
  ⟨"81", "Motor Ve…", true, ["- spent"]⟩,
  ⟨"82", "National…", true, ["- expired"]⟩,
  ⟨"83", "Local", true, []⟩,
  ⟨"84", "Boiling …", true, ["- rev. 196…"]⟩,
  ⟨"85", "Local", true, []⟩,
  ⟨"86", "Public S…", true, ["- rev. 195…"]⟩,
  ⟨"87", "Public S…", true, ["- rev. 193…"]⟩,
  ⟨"88", "Prison O…", true, ["- rev. 193…"]⟩,
  ⟨"89", "Local", true, []⟩,
  ⟨"9", "Local", true, []⟩,
  ⟨"90", "Local", true, []⟩,
  ⟨"91", "Local", true, []⟩,
  ⟨"92", "Conveyan…", true, ["- spent"]⟩,
  ⟨"93", "Local", true, []⟩,
  ⟨"94", "Local", true, []⟩,
  ⟨"95", "Importat…", true, ["- rev. 193…"]⟩,
  ⟨"96", "Sheep Di…", true, ["- rev. 193…"]⟩,
  ⟨"97", "Conveyan…", true, ["- spent"]⟩,
  ⟨"98", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"99", "Local", true, []⟩
]
private def catalogueNumbers : List String := ["75", "78", "79", "80", "81", "82", "84", "86", "87", "88", "92", "95", "96", "97", "98"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded] := by decide +kernel
