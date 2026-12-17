import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"97", "Summary …", true, ["- spent"]⟩,
  ⟨"98", "National…", true, ["- spent"]⟩,
  ⟨"99", "Intoxica…", true, ["- expired"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .spent, .expired] := by decide +kernel

example : compare "96" "97" = .lt := by decide +kernel

