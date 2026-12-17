import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"70", "Local", true, []⟩,
  ⟨"71", "Local", true, []⟩,
  ⟨"72", "Ulster L…", true, ["- rev. 195…"]⟩,
  ⟨"73", "Ulster L…", true, ["- rev. 195…"]⟩,
  ⟨"74", "Local Au…", true, ["- spent"]⟩,
  ⟨"75", "Public S…", true, ["- rev. 193…"]⟩,
  ⟨"76", "Local", true, []⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Lead Pai…", true, ["- rev. 198…"]⟩,
  ⟨"79", "Lead Pai…", true, ["- rev. 198…"]⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Contribu…", true, ["- spent"]⟩,
  ⟨"81", "Motor Ve…", true, ["- spent"]⟩,
  ⟨"82", "National…", true, ["- expired"]⟩,
  ⟨"83", "Local", true, []⟩,
  ⟨"84", "Boiling …", true, ["- rev. 196…"]⟩,
  ⟨"85", "Local", true, []⟩,
  ⟨"86", "Public S…", true, ["- rev. 195…"]⟩,
  ⟨"87", "Public S…", true, ["- rev. 193…"]⟩,
  ⟨"88", "Prison O…", true, ["- rev. 193…"]⟩,
  ⟨"89", "Local", true, []⟩,
  ⟨"9", "Local", true, []⟩,
  ⟨"90", "Local", true, []⟩,
  ⟨"91", "Local", true, []⟩,
  ⟨"92", "Conveyan…", true, ["- spent"]⟩,
  ⟨"93", "Local", true, []⟩,
  ⟨"94", "Local", true, []⟩,
  ⟨"95", "Importat…", true, ["- rev. 193…"]⟩,
  ⟨"96", "Sheep Di…", true, ["- rev. 193…"]⟩,
  ⟨"97", "Conveyan…", true, ["- spent"]⟩,
  ⟨"98", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"99", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .local, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .local, .spent, .spent, .expired, .local, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .local, .local, .spent, .local, .local, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .local] := by decide +kernel

example : compare "7" "70" = .lt := by decide +kernel

