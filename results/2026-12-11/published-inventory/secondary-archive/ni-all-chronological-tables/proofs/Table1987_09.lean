import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"87", "Sheep An…", true, ["- rev. 199…"]⟩,
  ⟨"88", "Route A2…", false, []⟩,
  ⟨"89", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"9", "Potatoes…", true, ["- rev. 198…"]⟩,
  ⟨"90", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"91", "Gassing …", false, []⟩,
  ⟨"92", "Hill Liv…", false, ["- rev. wit…"]⟩,
  ⟨"93", "Route DR…", false, []⟩,
  ⟨"94", "Farm Str…", false, []⟩,
  ⟨"95", "Housing …", false, []⟩,
  ⟨"96", "Seed Pot…", true, ["- rev. 198…"]⟩,
  ⟨"97", "Family I…", false, []⟩,
  ⟨"98", "Public U…", true, ["- rev. 198…"]⟩,
  ⟨"99", "Statutor…", false, ["Reg. 2 a…", "Sch. am.…", "Sch. Pt.…"]⟩
]
private def catalogueNumbers : List String := ["87", "89", "9", "90", "91", "92", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
