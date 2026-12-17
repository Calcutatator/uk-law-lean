import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"89", "Laundry …", true, ["- rev. 196…"]⟩,
  ⟨"9", "Training…", true, ["- rev. 199…"]⟩,
  ⟨"90", "Laundry …", true, ["- rev. 197…"]⟩,
  ⟨"91", "Local", true, []⟩,
  ⟨"92", "Local", true, []⟩,
  ⟨"93", "Milk and…", true, ["- rev. 196…"]⟩,
  ⟨"94", "Housing …", true, ["- rev. 197…"]⟩,
  ⟨"95", "Housing …", true, ["- rev. 197…"]⟩,
  ⟨"96", "The Trun…", true, ["- spent"]⟩,
  ⟨"97", "Local", true, []⟩,
  ⟨"98", "Aerated …", true, ["- rev. 195…"]⟩,
  ⟨"99", "Local Go…", false, ["Am.- 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "88" "89" = .lt := by decide +kernel

