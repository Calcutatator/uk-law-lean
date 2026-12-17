import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"9", "Unemploy…", true, ["- spent"]⟩,
  ⟨"90", "Suppleme…", true, ["- spent"]⟩,
  ⟨"91", "Civil De…", true, ["- susp. by…"]⟩,
  ⟨"92", "Civil Au…", true, ["- rev. 194…"]⟩,
  ⟨"93", "Civil De…", true, ["- susp. by…"]⟩,
  ⟨"94", "Local", true, []⟩,
  ⟨"95", "Belfast …", true, ["- expired"]⟩,
  ⟨"96", "Intoxica…", true, ["- expired"]⟩,
  ⟨"97", "Min. of …", true, ["- spent"]⟩,
  ⟨"98", "Min. of …", true, ["- spent"]⟩,
  ⟨"99", "National…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .spent, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .local, .expired, .expired, .spent, .spent, .spent] := by decide +kernel

example : compare "89" "9" = .lt := by decide +kernel

