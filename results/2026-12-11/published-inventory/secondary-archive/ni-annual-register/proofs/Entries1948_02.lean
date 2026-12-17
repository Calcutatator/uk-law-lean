import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Public H…", true, ["- spent"]⟩,
  ⟨"172", "Fire Ser…", true, ["- rev. 195…"]⟩,
  ⟨"173", "Public H…", true, ["- spent"]⟩,
  ⟨"174", "Public H…", true, ["- rev. SI …"]⟩,
  ⟨"175", "Health S…", true, ["- spent"]⟩,
  ⟨"176", "Housing …", true, ["- rev. 196…"]⟩,
  ⟨"177", "Housing …", false, ["- rev. 195…"]⟩,
  ⟨"178", "Public H…", true, ["- spent"]⟩,
  ⟨"179", "Housing …", true, ["- expired"]⟩,
  ⟨"18", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"180", "Portadow…", true, ["- spent"]⟩,
  ⟨"181", "Artifici…", true, ["- rev. 196…"]⟩,
  ⟨"182", "Health A…", true, ["- rev. 196…"]⟩,
  ⟨"183", "Factorie…", false, []⟩,
  ⟨"184", "Educatio…", true, ["- spent"]⟩,
  ⟨"185", "National…", true, ["- rev. 196…"]⟩,
  ⟨"186", "Health S…", true, ["- rev. 194…"]⟩,
  ⟨"187", "Public H…", true, ["- spent"]⟩,
  ⟨"188", "Local", true, []⟩,
  ⟨"189", "Local", true, []⟩,
  ⟨"19", "Health S…", true, ["- spent"]⟩,
  ⟨"190", "Local", true, []⟩,
  ⟨"191", "Local", true, []⟩,
  ⟨"192", "National…", true, ["- rev. 195…"]⟩,
  ⟨"193", "National…", true, ["- rev. 197…"]⟩,
  ⟨"194", "Health S…", true, ["- spent"]⟩,
  ⟨"195", "Health S…", true, ["- spent"]⟩,
  ⟨"196", "National…", true, ["- rev. 196…"]⟩,
  ⟨"197", "Health S…", true, ["- spent"]⟩,
  ⟨"198", "National…", true, ["- rev. 196…"]⟩,
  ⟨"199", "National…", true, ["- spent"]⟩,
  ⟨"2", "Compulso…", true, ["- rev. 195…"]⟩,
  ⟨"20", "Dangerou…", true, ["- spent"]⟩,
  ⟨"200", "National…", true, ["- spent"]⟩,
  ⟨"201", "National…", true, ["- rev. 196…"]⟩,
  ⟨"202", "Belfast …", true, ["- spent"]⟩,
  ⟨"203", "National…", true, ["- spent"]⟩,
  ⟨"204", "National…", true, ["- rev. 196…"]⟩,
  ⟨"205", "National…", true, ["- spent"]⟩,
  ⟨"206", "National…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .spent, .local, .local, .spent, .local, .local, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .spent] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

