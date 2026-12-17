import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"74", "Marketin…", true, ["- expired"]⟩,
  ⟨"75", "Marketin…", true, ["- expired"]⟩,
  ⟨"76", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"77", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"78", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"79", "Marketin…", true, ["- expired"]⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Butter a…", true, ["- rev. 193…"]⟩,
  ⟨"81", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"82", "Intoxica…", true, ["- expired"]⟩,
  ⟨"83", "Marketin…", true, ["- expired"]⟩,
  ⟨"84", "Local", true, []⟩,
  ⟨"85", "Superann…", false, []⟩,
  ⟨"86", "County B…", true, ["- rev. 195…"]⟩,
  ⟨"87", "Teachers…", true, ["- spent"]⟩,
  ⟨"88", "Local", true, []⟩,
  ⟨"89", "Local", true, []⟩,
  ⟨"9", "Summary …", true, ["- spent"]⟩,
  ⟨"90", "Marketin…", true, ["- expired"]⟩,
  ⟨"91", "Exported…", true, ["supersed…"]⟩,
  ⟨"92", "Local", true, []⟩,
  ⟨"93", "Malone T…", true, ["- rev. 194…"]⟩,
  ⟨"94", "Local Au…", true, ["- rev. 196…"]⟩,
  ⟨"95", "Sale of …", true, ["- spent"]⟩,
  ⟨"96", "Revaluat…", true, ["- rev. 196…"]⟩,
  ⟨"97", "Petty Se…", true, ["- spent"]⟩,
  ⟨"98", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"99", "Marketin…", true, ["- expired"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.expired, .expired, .expired, .spent, .expired, .expired, .local, .revocationRecorded, .revocationRecorded, .expired, .expired, .local, .noClassifiedEnding, .revocationRecorded, .spent, .local, .local, .spent, .expired, .italicWithoutClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .expired, .expired] := by decide +kernel

example : compare "73" "74" = .lt := by decide +kernel

