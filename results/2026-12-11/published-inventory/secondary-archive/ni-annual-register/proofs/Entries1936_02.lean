import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Local", true, []⟩,
  ⟨"172", "Local", true, []⟩,
  ⟨"173", "Importat…", true, ["- rev. 193…"]⟩,
  ⟨"174", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"175", "Transit …", false, []⟩,
  ⟨"176", "Pigs Mar…", true, ["- rev. 193…"]⟩,
  ⟨"177", "National…", true, ["- spent"]⟩,
  ⟨"178", "National…", true, ["- spent"]⟩,
  ⟨"179", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"18", "Local", true, []⟩,
  ⟨"180", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"181", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"182", "Local", true, []⟩,
  ⟨"183", "Local", true, []⟩,
  ⟨"184", "Local", true, []⟩,
  ⟨"19", "Probatio…", true, ["- spent"]⟩,
  ⟨"2", "Gas: Rat…", true, ["- expired"]⟩,
  ⟨"20", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"21", "National…", true, ["- rev. 193…"]⟩,
  ⟨"22", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"23", "Local", true, []⟩,
  ⟨"24", "National…", true, ["- rev. 193…"]⟩,
  ⟨"25", "Unemploy…", true, ["- spent"]⟩,
  ⟨"26", "Local Au…", true, ["- spent"]⟩,
  ⟨"27", "Local", true, []⟩,
  ⟨"28", "Local", true, []⟩,
  ⟨"29", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"3", "Local", true, []⟩,
  ⟨"30", "Pharmacy…", true, ["- rev. 194…"]⟩,
  ⟨"31", "Pig Indu…", true, ["- spent"]⟩,
  ⟨"32", "Local", true, []⟩,
  ⟨"33", "Road Tra…", true, ["- spent"]⟩,
  ⟨"34", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"35", "Urban Di…", true, ["- rev. 194…"]⟩,
  ⟨"36", "Aldermen…", true, ["- rev. 194…"]⟩,
  ⟨"37", "Aldermen…", true, ["- rev. 194…"]⟩,
  ⟨"38", "King's S…", true, ["- expired"]⟩,
  ⟨"39", "Importat…", true, ["- rev. 193…"]⟩,
  ⟨"4", "Resident…", true, ["- rev. 194…"]⟩,
  ⟨"40", "Sale of …", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .local, .local, .local, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .spent, .spent, .local, .local, .revocationRecorded, .local, .revocationRecorded, .spent, .local, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

