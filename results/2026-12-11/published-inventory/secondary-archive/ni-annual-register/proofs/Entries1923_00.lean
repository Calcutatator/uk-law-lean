import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"100-155", "Local", true, []⟩,
  ⟨"11", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"12", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"13", "Trade Bo…", true, []⟩,
  ⟨"14", "Examinat…", true, ["- spent"]⟩,
  ⟨"15", "Road Veh…", true, ["- spent"]⟩,
  ⟨"16", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"17", "National…", true, ["- rev. 192…"]⟩,
  ⟨"18", "National…", true, ["- rev. 192…"]⟩,
  ⟨"19", "Gas (Car…", true, ["- spent"]⟩,
  ⟨"2", "Local", true, []⟩,
  ⟨"20", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"21", "Nurses' …", true, ["- spent"]⟩,
  ⟨"22", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"23", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"24", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"25", "Local", true, ["- spent"]⟩,
  ⟨"26", "Live Sto…", true, ["- rev. 192…"]⟩,
  ⟨"27", "National…", true, ["- rev. SI …"]⟩,
  ⟨"28", "Local", true, []⟩,
  ⟨"29", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"3", "Gas Fund…", true, ["- expired"]⟩,
  ⟨"30", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"31", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"32", "Unemploy…", true, ["- spent"]⟩,
  ⟨"33", "Unemploy…", true, ["- spent"]⟩,
  ⟨"34", "Unemploy…", true, ["- spent"]⟩,
  ⟨"35", "Represen…", true, ["- spent"]⟩,
  ⟨"36", "Royal Ul…", true, ["- rev.1951…"]⟩,
  ⟨"37", "Company …", true, ["- spent"]⟩,
  ⟨"38", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"39", "Parliame…", true, ["- rev. 192…"]⟩,
  ⟨"4", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"40", "Electric…", true, ["- spent"]⟩,
  ⟨"41", "Unemploy…", true, ["- rev. 192…"]⟩,
  ⟨"42", "Teachers…", true, ["- rev.1924…"]⟩,
  ⟨"43", "Executiv…", true, []⟩,
  ⟨"44", "Grants t…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .spent, .local, .spent, .spent, .italicWithoutClassifiedEnding, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .local, .spent, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .expired, .spent, .revocationRecorded, .spent, .spent, .spent, .spent, .italicWithoutClassifiedEnding, .spent, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .spent] := by decide +kernel

