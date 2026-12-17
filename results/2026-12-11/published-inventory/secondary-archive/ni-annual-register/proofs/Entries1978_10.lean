import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"92", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"93", "Police C…", true, ["- rev. 198…"]⟩,
  ⟨"94", "Baking W…", true, ["- rev. 198…"]⟩,
  ⟨"95", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"96", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"97", "Hire-Pur…", true, ["- rev. 198…"]⟩,
  ⟨"98", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"99", "Control …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "91" "92" = .lt := by decide +kernel

