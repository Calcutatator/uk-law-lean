import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"9", "National…", true, ["- rev. 196…"]⟩,
  ⟨"90", "Wild Bir…", false, []⟩,
  ⟨"91", "Meat Exa…", true, ["- rev. 196…"]⟩,
  ⟨"92", "National…", true, ["- rev. 196…"]⟩,
  ⟨"93", "National…", false, ["- rev. wit…"]⟩,
  ⟨"94", "National…", true, ["- rev. 196…"]⟩,
  ⟨"95", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"96", "Road Tra…", true, ["- spent"]⟩,
  ⟨"97", "Road Veh…", true, ["- rev. 196…"]⟩,
  ⟨"98", "Poultry …", true, ["- rev. 196…"]⟩,
  ⟨"99", "Road Veh…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["9", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
