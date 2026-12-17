import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"91", "Pharmace…", false, ["- rev. wit…"]⟩,
  ⟨"92", "Food Sta…", true, ["- rev. 197…"]⟩,
  ⟨"93", "Milk (Em…", true, ["- rev. 197…"]⟩,
  ⟨"94", "Wholesal…", true, ["- rev. 197…"]⟩,
  ⟨"95", "Supreme …", true, ["- rev. 196…"]⟩,
  ⟨"96", "National…", true, ["- spent"]⟩,
  ⟨"97", "Accredit…", true, ["- rev. 196…"]⟩,
  ⟨"98", "Dressmak…", true, ["- rev. 196…"]⟩,
  ⟨"99", "Dressmak…", true, ["- rev. 196…"]⟩
]
private def catalogueNumbers : List String := ["91", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
