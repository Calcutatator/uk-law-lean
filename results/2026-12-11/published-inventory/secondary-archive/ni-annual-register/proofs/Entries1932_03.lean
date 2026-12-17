import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"81", "Local", true, []⟩,
  ⟨"82", "Local", true, []⟩,
  ⟨"83", "Land Law…", true, ["- rev. 195…"]⟩,
  ⟨"84", "Local Go…", true, ["- spent"]⟩,
  ⟨"85", "Local", true, []⟩,
  ⟨"86", "Local", true, []⟩,
  ⟨"87", "Weights …", true, ["- rev. 196…"]⟩,
  ⟨"88", "National…", true, ["- spent"]⟩,
  ⟨"89", "Intoxica…", true, ["- expired"]⟩,
  ⟨"9", "Local", true, []⟩,
  ⟨"90", "Contribu…", true, ["- spent"]⟩,
  ⟨"91", "Contribu…", true, ["- spent"]⟩,
  ⟨"92", "Superann…", true, ["- rev. 195…"]⟩,
  ⟨"93", "Malone T…", true, ["- supersed…"]⟩,
  ⟨"94", "Criminal…", true, ["- spent"]⟩,
  ⟨"95", "Local", true, []⟩,
  ⟨"96", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"97", "Fertilis…", true, ["- rev. 195…"]⟩,
  ⟨"98", "New Indu…", true, ["- spent"]⟩,
  ⟨"99", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .local, .revocationRecorded, .spent, .local, .local, .revocationRecorded, .spent, .expired, .local, .spent, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .local, .revocationRecorded, .revocationRecorded, .spent, .local] := by decide +kernel

example : compare "80" "81" = .lt := by decide +kernel

