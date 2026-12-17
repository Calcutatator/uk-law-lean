import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"32", "Voluntar…", true, ["- rev. 195…"]⟩,
  ⟨"33", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"34", "Local", true, []⟩,
  ⟨"35", "Prisons …", true, ["- rev. 195…"]⟩,
  ⟨"36", "Poisons …", true, ["- rev. 195…"]⟩,
  ⟨"37", "Utility …", true, ["- rev. 195…"]⟩,
  ⟨"38", "Paper Bo…", true, ["- rev. 196…"]⟩,
  ⟨"39", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"4", "Housing …", true, ["- rev. 195…"]⟩,
  ⟨"40", "Tourist …", true, ["- rev. 196…"]⟩,
  ⟨"41", "Foyle Fi…", true, ["- spent"]⟩,
  ⟨"42", "Health S…", true, ["- spent"]⟩,
  ⟨"43", "Local", true, []⟩,
  ⟨"44", "Housing …", true, ["- spent"]⟩,
  ⟨"45", "Business…", true, ["- spent"]⟩,
  ⟨"46", "National…", true, ["- rev. 196…"]⟩,
  ⟨"47", "Local", true, []⟩,
  ⟨"48", "Dunganno…", true, ["- spent"]⟩,
  ⟨"49", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"5", "Local", true, []⟩,
  ⟨"50", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"51", "Foyle Ar…", true, ["- rev. 195…"]⟩,
  ⟨"52", "Foyle Ar…", true, ["- rev. 195…"]⟩,
  ⟨"53", "Foyle Ar…", true, ["- rev. 195…"]⟩,
  ⟨"54", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"55", "Agricult…", true, ["- rev. 196…"]⟩,
  ⟨"56", "Coal Dis…", true, ["- expired"]⟩,
  ⟨"57", "Coal Sup…", true, ["- rev. 195…"]⟩,
  ⟨"58", "Retail C…", true, ["- rev. 195…"]⟩,
  ⟨"59", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"6", "Aerated …", true, ["- rev. 195…"]⟩,
  ⟨"60", "Electora…", true, ["- rev. 195…"]⟩,
  ⟨"61", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"62", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"63", "Road Veh…", true, ["- expired"]⟩,
  ⟨"64", "Housing …", true, ["- spent"]⟩,
  ⟨"65", "National…", true, ["- rev. 196…"]⟩,
  ⟨"66", "Fire Ser…", true, ["- rev. 196…"]⟩,
  ⟨"67", "Fire Ser…", true, ["- rev. 197…"]⟩,
  ⟨"68", "Dangerou…", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .local, .spent, .spent, .revocationRecorded, .local, .spent, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "31" "32" = .lt := by decide +kernel

