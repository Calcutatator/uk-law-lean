import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"85", "Superann…", true, ["- rev. 197…"]⟩,
  ⟨"86", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"87", "Game Cer…", true, ["- spent"]⟩,
  ⟨"88", "Foreign …", true, ["- rev. 198…"]⟩,
  ⟨"89", "National…", true, ["- rev. 193…"]⟩,
  ⟨"9", "Lead Pai…", true, ["- rev. 198…"]⟩,
  ⟨"90", "National…", true, ["- rev. 193…"]⟩,
  ⟨"91", "Local", true, []⟩,
  ⟨"92", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"93", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"94", "Local", true, []⟩,
  ⟨"95", "Local", true, []⟩,
  ⟨"96", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"97", "Local", true, []⟩,
  ⟨"98", "Intoxica…", true, ["- expired"]⟩,
  ⟨"99", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .spent, .spent, .local, .local, .revocationRecorded, .local, .expired, .local] := by decide +kernel

example : compare "84" "85" = .lt := by decide +kernel

