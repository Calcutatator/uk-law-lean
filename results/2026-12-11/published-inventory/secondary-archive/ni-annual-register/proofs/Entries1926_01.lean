import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"24", "Payment …", true, ["- rev. 193…"]⟩,
  ⟨"25", "Local", true, []⟩,
  ⟨"26", "Local", true, []⟩,
  ⟨"27", "Contribu…", true, ["- spent"]⟩,
  ⟨"28", "Marketin…", true, ["- rev. 192…"]⟩,
  ⟨"29", "Contribu…", true, ["- rev. 192…"]⟩,
  ⟨"3", "Intoxica…", true, ["- spent"]⟩,
  ⟨"30", "Payment …", true, ["- spent"]⟩,
  ⟨"31", "Local", true, []⟩,
  ⟨"32", "No Detai…", true, []⟩,
  ⟨"33", "Local", true, []⟩,
  ⟨"34", "Local", true, []⟩,
  ⟨"35", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"36", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"37", "Local", true, []⟩,
  ⟨"38", "Local", true, []⟩,
  ⟨"39", "Claims T…", true, ["- expired"]⟩,
  ⟨"4", "Local", true, []⟩,
  ⟨"40", "Live Sto…", true, ["- rev. 195…"]⟩,
  ⟨"41", "Civil Bi…", true, ["- rev. 196…"]⟩,
  ⟨"42", "Local", true, []⟩,
  ⟨"43", "Emergenc…", true, ["- spent"]⟩,
  ⟨"44", "Technica…", true, ["- rev. 193…"]⟩,
  ⟨"45", "Extra an…", true, ["- rev. 193…"]⟩,
  ⟨"46", "Labourer…", true, ["- spent"]⟩,
  ⟨"47", "Poisons …", true, ["- rev. 192…"]⟩,
  ⟨"48", "Unemploy…", true, ["- expired"]⟩,
  ⟨"49", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"5", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"50", "Educatio…", true, ["- rev. 193…"]⟩,
  ⟨"51", "Wild Bir…", true, ["- expired"]⟩,
  ⟨"52", "Wild Bir…", true, ["- expired"]⟩,
  ⟨"53", "Contribu…", true, ["- expired"]⟩,
  ⟨"54", "Local", true, []⟩,
  ⟨"55", "Local", true, []⟩,
  ⟨"56", "Landing …", true, ["- rev. 195…"]⟩,
  ⟨"57", "Contribu…", true, ["- expired"]⟩,
  ⟨"58", "Local", true, []⟩,
  ⟨"59", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"6", "National…", true, ["- rev. 193…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .local, .local, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .local, .italicWithoutClassifiedEnding, .local, .local, .spent, .spent, .local, .local, .expired, .local, .revocationRecorded, .revocationRecorded, .local, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .expired, .expired, .local, .local, .revocationRecorded, .expired, .local, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "23" "24" = .lt := by decide +kernel

