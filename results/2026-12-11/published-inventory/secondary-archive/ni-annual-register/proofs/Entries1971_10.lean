import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"9", "Registra…", false, []⟩,
  ⟨"90", "Housing …", false, []⟩,
  ⟨"91", "Local", true, []⟩,
  ⟨"92", "Local", true, []⟩,
  ⟨"93", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"94", "Superann…", false, []⟩,
  ⟨"95", "Local", true, []⟩,
  ⟨"96", "Marketin…", true, ["- rev. 197…"]⟩,
  ⟨"97", "Marketin…", false, []⟩,
  ⟨"98", "Marketin…", true, ["- rev. 197…"]⟩,
  ⟨"99", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .local, .local, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local] := by decide +kernel

example : compare "89" "9" = .lt := by decide +kernel

