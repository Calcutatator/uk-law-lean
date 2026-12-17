import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"97", "Road Veh…", true, ["- spent"]⟩,
  ⟨"98", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"99", "Housing …", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .revocationRecorded, .spent] := by decide +kernel

example : compare "96" "97" = .lt := by decide +kernel

