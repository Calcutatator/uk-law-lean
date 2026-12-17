import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Fire Ser…", true, ["- rev. 195…"]⟩,
  ⟨"208", "Fire Ser…", true, ["- rev. 195…"]⟩,
  ⟨"209", "Fire Ser…", true, ["- rev. 195…"]⟩,
  ⟨"21", "Warble F…", true, ["- spent"]⟩,
  ⟨"210", "Safeguar…", true, ["- spent"]⟩,
  ⟨"211", "Building…", true, ["- rev. 195…"]⟩,
  ⟨"22", "Assuranc…", true, ["- rev. 196…"]⟩,
  ⟨"23", "Industri…", true, ["- spent"]⟩,
  ⟨"24", "Assuranc…", true, ["- rev. 196…"]⟩,
  ⟨"25", "Electric…", true, ["- spent"]⟩,
  ⟨"26", "Electric…", true, ["- spent"]⟩,
  ⟨"27", "National…", true, ["- spent"]⟩,
  ⟨"28", "Poultry …", true, ["- rev. 196…"]⟩,
  ⟨"29", "Unemploy…", true, ["- spent"]⟩,
  ⟨"3", "Electric…", true, ["- spent"]⟩,
  ⟨"30", "Dressmak…", true, ["- rev. 194…"]⟩,
  ⟨"31", "Wholesal…", true, ["- rev. 194…"]⟩,
  ⟨"32", "Housing …", true, ["- rev. 196…"]⟩,
  ⟨"33", "National…", true, ["- spent"]⟩,
  ⟨"34", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"35", "Linen an…", true, ["- rev. 194…"]⟩,
  ⟨"36", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"37", "Newtownh…", true, ["- spent"]⟩,
  ⟨"38", "Electric…", true, []⟩,
  ⟨"39", "Ministri…", true, ["- spent"]⟩,
  ⟨"4", "Local", true, []⟩,
  ⟨"40", "Binder T…", true, ["- spent"]⟩,
  ⟨"41", "Binder T…", true, ["- rev. 194…"]⟩,
  ⟨"42", "Laundry …", true, ["- rev. 195…"]⟩,
  ⟨"43", "Laundry …", true, ["- spent"]⟩,
  ⟨"44", "National…", true, ["- spent"]⟩,
  ⟨"45", "Public H…", true, ["- spent"]⟩,
  ⟨"46", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"47", "Local", true, []⟩,
  ⟨"48", "Local", true, []⟩,
  ⟨"49", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"5", "Grass Se…", true, ["- rev. 194…"]⟩,
  ⟨"50", "Excheque…", true, ["- rev. 195…"]⟩,
  ⟨"51", "Reserve …", true, ["- rev. 195…"]⟩,
  ⟨"52", "Tubercul…", true, ["- rev. 195…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .spent, .local, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

