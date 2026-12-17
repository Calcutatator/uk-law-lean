import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"85", "Housing:…", true, ["- spent"]⟩,
  ⟨"86", "Importat…", true, ["- rev. 193…"]⟩,
  ⟨"87", "Local", true, []⟩,
  ⟨"88", "Local", true, []⟩,
  ⟨"89", "Local", true, []⟩,
  ⟨"9", "Drainage…", true, ["- spent"]⟩,
  ⟨"90", "National…", true, ["- rev. 193…"]⟩,
  ⟨"91", "Union Ac…", true, ["- spent"]⟩,
  ⟨"92", "Prisons:…", true, ["- spent"]⟩,
  ⟨"93", "Public S…", true, ["- rev. 195…"]⟩,
  ⟨"94", "Road Tra…", true, ["- rev. 196…"]⟩,
  ⟨"95", "Local", true, []⟩,
  ⟨"96", "Lights o…", true, ["- rev. 193…"]⟩,
  ⟨"97", "Ulster L…", true, ["- rev. 195…"]⟩,
  ⟨"98", "Ulster L…", true, ["- rev. 195…"]⟩,
  ⟨"99", "National…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .revocationRecorded, .local, .local, .local, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent] := by decide +kernel

example : compare "84" "85" = .lt := by decide +kernel

