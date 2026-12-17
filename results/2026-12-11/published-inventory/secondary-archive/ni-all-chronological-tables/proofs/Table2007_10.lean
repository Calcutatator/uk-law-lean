import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"9", "Motor Ve…", false, []⟩,
  ⟨"90", "Rates (T…", false, []⟩,
  ⟨"91", "Employme…", false, []⟩,
  ⟨"92", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"93", "Local Go…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 5 a…"]⟩,
  ⟨"94", "Smoke-fr…", false, ["Reg. 3 s…", "Reg. 4 a…", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"95", "Companie…", false, []⟩,
  ⟨"96", "Victims …", false, []⟩,
  ⟨"97", "Public S…", true, ["- rev. 200…"]⟩,
  ⟨"98", "Motor Ve…", false, []⟩,
  ⟨"99", "Blood Te…", false, []⟩
]
private def catalogueNumbers : List String := ["9", "90", "91", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
