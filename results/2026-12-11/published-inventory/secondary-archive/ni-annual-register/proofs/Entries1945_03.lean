import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"82", "Restrict…", true, ["- spent"]⟩,
  ⟨"83", "Restrict…", true, ["- spent"]⟩,
  ⟨"84", "Motor Ve…", true, ["- expired"]⟩,
  ⟨"85", "Motor Ve…", true, ["- spent"]⟩,
  ⟨"86", "Local", true, []⟩,
  ⟨"87", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"88", "Control …", true, ["- rev. 194…"]⟩,
  ⟨"89", "Lifting …", true, ["- expired"]⟩,
  ⟨"9", "Retail C…", true, ["- rev. 195…"]⟩,
  ⟨"90", "Local", true, []⟩,
  ⟨"91", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"92", "Acquisit…", true, ["- spent"]⟩,
  ⟨"93", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"94", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"95", "Pre-Cast…", true, ["- expired"]⟩,
  ⟨"96", "Pharmace…", true, ["- rev. 194…"]⟩,
  ⟨"97", "Drainage…", true, ["- spent"]⟩,
  ⟨"98", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"99", "Disabled…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .spent, .expired, .spent, .local, .expired, .revocationRecorded, .expired, .revocationRecorded, .local, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .spent, .expired, .spent] := by decide +kernel

example : compare "81" "82" = .lt := by decide +kernel

