import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"87", "Defence …", true, ["- spent"]⟩,
  ⟨"88", "Local", true, []⟩,
  ⟨"89", "Civil De…", true, ["- spent"]⟩,
  ⟨"9", "Emergenc…", true, ["- rev. 194…"]⟩,
  ⟨"90", "Undertak…", true, ["- rev. 194…"]⟩,
  ⟨"91", "Temporar…", true, []⟩,
  ⟨"92", "Temporar…", true, []⟩,
  ⟨"93", "Temporar…", true, []⟩,
  ⟨"94", "Factorie…", true, ["- rev. 197…"]⟩,
  ⟨"95", "Special …", true, ["- rev. 194…"]⟩,
  ⟨"96", "Ulster S…", true, ["- rev. 194…"]⟩,
  ⟨"97", "Local", true, []⟩,
  ⟨"98", "Reserve …", true, ["- rev. 194…"]⟩,
  ⟨"99", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .local, .spent, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .local] := by decide +kernel

example : compare "86" "87" = .lt := by decide +kernel

