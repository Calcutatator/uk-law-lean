import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"92", "Social S…", false, []⟩,
  ⟨"93", "Road Rac…", true, []⟩,
  ⟨"94", "Social S…", false, ["- rev. SI …"]⟩,
  ⟨"95", "Dental C…", false, ["Reg. 2 r…"]⟩,
  ⟨"96", "Legal Ad…", true, ["- rev. 199…"]⟩,
  ⟨"97", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"98", "Legal Ad…", true, ["- rev. 199…"]⟩,
  ⟨"99", "Pensions…", false, []⟩
]
private def catalogueNumbers : List String := ["92", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
