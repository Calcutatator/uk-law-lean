import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Intoxica…", true, ["- rev. 194…"]⟩,
  ⟨"172", "Certific…", false, ["Am. - 19…"]⟩,
  ⟨"173", "Local", true, []⟩,
  ⟨"174", "Local", true, []⟩,
  ⟨"175", "Local", true, []⟩,
  ⟨"176", "Local", true, []⟩,
  ⟨"177", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"178", "Public H…", true, ["- rev. 194…"]⟩,
  ⟨"179", "Air Raid…", true, ["- susp. by…"]⟩,
  ⟨"18", "Local", true, []⟩,
  ⟨"180", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"181", "Factorie…", false, []⟩,
  ⟨"182", "Road and…", true, ["- expired"]⟩,
  ⟨"183", "Milk (Eq…", true, ["- expired"]⟩,
  ⟨"184", "Bacon In…", true, ["- spent"]⟩,
  ⟨"185", "Local", true, []⟩,
  ⟨"186", "Chrysant…", true, ["- spent"]⟩,
  ⟨"187", "Teachers…", true, ["- spent"]⟩,
  ⟨"188", "National…", true, ["- spent"]⟩,
  ⟨"189", "Importat…", true, ["- rev. 197…"]⟩,
  ⟨"19", "Local Go…", true, ["- spent"]⟩,
  ⟨"190", "Unemploy…", true, ["- spent"]⟩,
  ⟨"191", "National…", true, ["- spent"]⟩,
  ⟨"192", "Unemploy…", true, ["- rev. 194…"]⟩,
  ⟨"193", "Butter a…", true, ["- rev. 194…"]⟩,
  ⟨"194", "Sale of …", true, ["- rev. 194…"]⟩,
  ⟨"195", "Pigs Mar…", false, ["Am. - 19…"]⟩,
  ⟨"196", "Bacon In…", true, ["- rev. 194…"]⟩,
  ⟨"197", "National…", true, ["- spent"]⟩,
  ⟨"198", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"199", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"2", "Rate of …", true, ["- expired"]⟩,
  ⟨"20", "Goods Ve…", true, ["- spent"]⟩,
  ⟨"200", "National…", true, ["- spent"]⟩,
  ⟨"21", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"22", "Local", true, []⟩,
  ⟨"23", "Contribu…", true, ["- spent"]⟩,
  ⟨"24", "Pigs Mar…", false, ["Am. - 19…"]⟩,
  ⟨"25", "Local", true, []⟩,
  ⟨"26", "Pigs Mar…", true, ["- expired"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .local, .local, .local, .local, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .local, .revocationRecorded, .noClassifiedEnding, .expired, .expired, .spent, .local, .spent, .spent, .spent, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .spent, .expired, .spent, .spent, .revocationRecorded, .local, .spent, .noClassifiedEnding, .local, .expired] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

