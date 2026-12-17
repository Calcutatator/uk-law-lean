import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"87", "Roads (S…", false, ["Sch. am.…", "Sch. rev…"]⟩,
  ⟨"88", "Housing …", true, ["- rev. SI …"]⟩,
  ⟨"89", "Not prin…", true, []⟩,
  ⟨"9", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"90", "Not prin…", true, []⟩,
  ⟨"91", "Licensin…", false, []⟩,
  ⟨"92", "Electric…", false, []⟩,
  ⟨"93", "Road Tra…", false, []⟩,
  ⟨"94", "Hire-Pur…", false, []⟩,
  ⟨"95", "Local", true, []⟩,
  ⟨"96", "County C…", true, ["- rev. 199…"]⟩,
  ⟨"97", "Local", true, []⟩,
  ⟨"98", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"99", "Animals …", false, ["Sch. sub…"]⟩
]
private def catalogueNumbers : List String := ["87", "88", "9", "91", "92", "93", "94", "96", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
