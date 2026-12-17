import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"90", "Intestat…", true, ["- rev. 198…"]⟩,
  ⟨"91", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"92", "Seed Pot…", true, ["- rev. 198…"]⟩,
  ⟨"93", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"94", "Homes In…", false, []⟩,
  ⟨"95", "Local", true, []⟩,
  ⟨"96", "Not prin…", true, []⟩,
  ⟨"97", "Pollutio…", false, []⟩,
  ⟨"98", "Pollutio…", true, ["- rev. 199…"]⟩,
  ⟨"99", "Royal Ul…", false, ["Pt. III …"]⟩
]
private def catalogueNumbers : List String := ["90", "91", "92", "93", "94", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
