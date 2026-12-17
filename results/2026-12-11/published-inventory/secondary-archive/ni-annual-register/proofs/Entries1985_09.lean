import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"91", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"92", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"93", "Road Rac…", true, []⟩,
  ⟨"94", "Road Rac…", true, []⟩,
  ⟨"95", "Ballysil…", false, []⟩,
  ⟨"96", "Back Str…", false, []⟩,
  ⟨"97", "Explosiv…", true, ["- rev. 200…"]⟩,
  ⟨"98", "Mental H…", true, ["- rev. 198…"]⟩,
  ⟨"99", "Road Rac…", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "90" "91" = .lt := by decide +kernel

