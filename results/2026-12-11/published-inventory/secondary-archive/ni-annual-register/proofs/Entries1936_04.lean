import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"78", "Petroleu…", true, ["- rev. 200…"]⟩,
  ⟨"79", "Pig Indu…", true, ["- expired"]⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Diseases…", true, ["- rev. 195…"]⟩,
  ⟨"81", "Local", true, []⟩,
  ⟨"82", "Road and…", true, ["- expired"]⟩,
  ⟨"83", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"84", "Local", true, []⟩,
  ⟨"85", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"86", "Petty Se…", true, ["- rev. 195…"]⟩,
  ⟨"87", "Petty Se…", true, ["- rev. 194…"]⟩,
  ⟨"88", "Petty Se…", true, ["- rev. 195…"]⟩,
  ⟨"89", "Petty Se…", true, ["- spent"]⟩,
  ⟨"9", "Local", true, []⟩,
  ⟨"90", "Petty Se…", true, ["- spent"]⟩,
  ⟨"91", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"92", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"93", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"94", "Local", true, []⟩,
  ⟨"95", "Contribu…", true, ["- spent"]⟩,
  ⟨"96", "Gas (Spe…", true, ["- rev. 197…"]⟩,
  ⟨"97", "Local Go…", true, ["- spent"]⟩,
  ⟨"98", "Egg Mark…", true, ["- rev. 195…"]⟩,
  ⟨"99", "Egg Mark…", true, ["- rev 1958…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .expired, .local, .revocationRecorded, .local, .expired, .revocationRecorded, .local, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .spent, .spent, .spent, .spent, .local, .spent, .revocationRecorded, .spent, .revocationRecorded, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "77" "78" = .lt := by decide +kernel

