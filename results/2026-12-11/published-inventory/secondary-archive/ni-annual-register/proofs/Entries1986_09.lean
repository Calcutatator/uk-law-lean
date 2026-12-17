import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"90", "Road Rac…", true, []⟩,
  ⟨"91", "Road Rac…", true, []⟩,
  ⟨"92", "Road Rac…", true, []⟩,
  ⟨"93", "Road Rac…", true, []⟩,
  ⟨"94", "Road Rac…", true, []⟩,
  ⟨"95", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"96", "Mental H…", false, []⟩,
  ⟨"97", "Stockman…", false, []⟩,
  ⟨"98", "Eden Str…", false, []⟩,
  ⟨"99", "Route A5…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "9" "90" = .lt := by decide +kernel

