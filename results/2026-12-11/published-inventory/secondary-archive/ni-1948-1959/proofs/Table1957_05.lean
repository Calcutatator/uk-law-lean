import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"75", "Electric…", true, ["- spent"]⟩,
  ⟨"76", "Diseases…", true, ["- rev. 196…"]⟩,
  ⟨"77", "Fire Ser…", true, ["- rev. 197…"]⟩,
  ⟨"78", "Road Veh…", true, ["- rev. 196…"]⟩,
  ⟨"79", "Intoxica…", true, ["- expired"]⟩,
  ⟨"8", "National…", true, ["- rev. 196…"]⟩,
  ⟨"80", "Postgrad…", true, ["- rev. 196…"]⟩,
  ⟨"81", "State Ex…", true, ["- rev. 196…"]⟩,
  ⟨"82", "Boot and…", true, ["- rev. 195…"]⟩,
  ⟨"83", "Swine Fe…", true, ["- rev. 195…"]⟩,
  ⟨"84", "Local", true, []⟩,
  ⟨"85", "Registra…", true, ["- rev. 197…"]⟩,
  ⟨"86", "Compress…", false, []⟩,
  ⟨"87", "Compulso…", true, ["- rev. 195…"]⟩,
  ⟨"88", "Institut…", true, ["- rev.1958…"]⟩,
  ⟨"89", "Local", true, []⟩,
  ⟨"9", "Local", true, []⟩,
  ⟨"90", "Motor Ve…", true, ["- rev. 196…"]⟩,
  ⟨"91", "Rope, Tw…", true, ["- rev. 195…"]⟩,
  ⟨"92", "Brush an…", true, ["- rev. 195…"]⟩,
  ⟨"93", "National…", true, ["- supersed…"]⟩,
  ⟨"94", "Game Pre…", true, ["- expired"]⟩,
  ⟨"95", "Local", true, []⟩,
  ⟨"96", "National…", true, ["- rev. 196…"]⟩,
  ⟨"97", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"98", "National…", true, ["- rev. 198…"]⟩,
  ⟨"99", "Health S…", true, ["- rev. 196…"]⟩
]
private def catalogueNumbers : List String := ["75", "76", "77", "78", "79", "8", "80", "81", "82", "85", "86", "88", "90", "91", "92", "93", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
