import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Housing …", true, ["- expired"]⟩,
  ⟨"208", "Flax (Ge…", true, ["- rev. 195…"]⟩,
  ⟨"209", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"21", "Agricult…", true, ["- expired"]⟩,
  ⟨"210", "Heating,…", true, ["- rev. 195…"]⟩,
  ⟨"211", "National…", true, ["- rev. 197…"]⟩,
  ⟨"212", "National…", true, ["- spent"]⟩,
  ⟨"22", "Inland N…", false, []⟩,
  ⟨"23", "Local", true, []⟩,
  ⟨"24", "Pigs Mar…", true, ["- spent"]⟩,
  ⟨"25", "Poisons …", true, ["- spent"]⟩,
  ⟨"26", "Acreage …", true, ["- expired"]⟩,
  ⟨"27", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"28", "National…", true, ["- rev. 197…"]⟩,
  ⟨"29", "High Cou…", true, ["- rev. 198…"]⟩,
  ⟨"3", "Bee Pest…", true, ["- rev. 195…"]⟩,
  ⟨"30", "Local", true, []⟩,
  ⟨"31", "Local", true, []⟩,
  ⟨"32", "National…", true, ["- rev. 196…"]⟩,
  ⟨"33", "Goods Ve…", true, ["- rev. 196…"]⟩,
  ⟨"34", "Public S…", true, ["- rev. 196…"]⟩,
  ⟨"35", "Importat…", true, ["- expired"]⟩,
  ⟨"36", "Training…", true, ["- expired"]⟩,
  ⟨"37", "The Road…", true, ["- rev. 195…"]⟩,
  ⟨"38", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"39", "Local", true, []⟩,
  ⟨"4", "Rate of …", true, ["- rev. 195…"]⟩,
  ⟨"40", "Accredit…", true, ["- spent"]⟩,
  ⟨"41", "Aid to I…", true, ["- rev. 195…"]⟩,
  ⟨"42", "Compulso…", true, ["- rev. 195…"]⟩,
  ⟨"43", "Rate of …", true, ["- rev. 195…"]⟩,
  ⟨"44", "The Milk…", true, ["- spent"]⟩,
  ⟨"45", "Boot and…", true, ["- rev. 195…"]⟩,
  ⟨"46", "Brush an…", true, ["- rev. 195…"]⟩,
  ⟨"47", "Road Hau…", true, ["- rev. 195…"]⟩,
  ⟨"48", "Lough Ne…", false, []⟩,
  ⟨"49", "Royal Ul…", false, []⟩,
  ⟨"5", "Training…", true, ["- rev. 195…"]⟩,
  ⟨"50", "Foyle Ar…", true, ["- rev. 196…"]⟩,
  ⟨"51", "Foyle Ar…", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.expired, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .local, .spent, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .expired, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

