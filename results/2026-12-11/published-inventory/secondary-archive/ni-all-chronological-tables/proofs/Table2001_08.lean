import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"91", "Pig Indu…", false, []⟩,
  ⟨"92", "Upper Ne…", false, []⟩,
  ⟨"93", "Foot-and…", true, ["- rev. 200…"]⟩,
  ⟨"94", "Pensions…", false, []⟩,
  ⟨"95", "Roads (S…", false, ["Art. 4 r…", "Art. 5 r…", "Sch. 1 r…"]⟩,
  ⟨"96", "Route A1…", false, []⟩,
  ⟨"97", "Queen's …", false, []⟩,
  ⟨"98", "Loughvie…", false, []⟩,
  ⟨"99", "Housing …", true, ["- rev. 200…"]⟩
]
private def catalogueNumbers : List String := ["91", "93", "94", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
