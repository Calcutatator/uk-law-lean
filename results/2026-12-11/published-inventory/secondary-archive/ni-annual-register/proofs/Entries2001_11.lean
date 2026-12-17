import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"94", "Pensions…", false, []⟩,
  ⟨"95", "Roads (S…", false, ["Art. 4 r…", "Art. 5 r…", "Sch. 1 r…"]⟩,
  ⟨"96", "Route A1…", false, []⟩,
  ⟨"97", "Queen's …", false, []⟩,
  ⟨"98", "Loughvie…", false, []⟩,
  ⟨"99", "Housing …", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "93" "94" = .lt := by decide +kernel

