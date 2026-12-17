import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"45", "Local", true, []⟩,
  ⟨"46", "Drainage…", true, ["- rev. 193…"]⟩,
  ⟨"47", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"48", "Foreign …", true, ["- rev. 193…"]⟩,
  ⟨"49", "Electric…", true, ["- spent"]⟩,
  ⟨"5", "King's S…", true, ["- expired"]⟩,
  ⟨"50", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"51", "Public S…", true, ["- rev. 195…"]⟩,
  ⟨"52", "Local", true, []⟩,
  ⟨"53", "Local", true, []⟩,
  ⟨"54", "Agricult…", true, ["- spent"]⟩,
  ⟨"55", "Marketin…", true, ["- spent"]⟩,
  ⟨"56", "Public H…", true, ["- spent"]⟩,
  ⟨"57", "Public H…", true, ["- spent"]⟩,
  ⟨"58", "Public H…", true, ["- spent"]⟩,
  ⟨"59", "Local", true, []⟩,
  ⟨"6", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"60", "Foreign …", true, ["- rev. 193…"]⟩,
  ⟨"61", "Sheep Di…", true, ["- spent"]⟩,
  ⟨"62", "Parasiti…", true, ["- rev. 198…"]⟩,
  ⟨"63", "Housing …", true, ["- rev. 193…"]⟩,
  ⟨"64", "Anthrax …", true, ["- rev. 196…"]⟩,
  ⟨"65", "Contribu…", true, ["- spent"]⟩,
  ⟨"66", "National…", true, ["- rev. 193…"]⟩,
  ⟨"67", "Local", true, []⟩,
  ⟨"68", "Public S…", true, ["- rev. 196…"]⟩,
  ⟨"69", "Local", true, []⟩,
  ⟨"7", "Electric…", true, ["- spent"]⟩,
  ⟨"70", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"71", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"72", "National…", true, ["- rev. 193…"]⟩,
  ⟨"73", "Internat…", true, ["- expired"]⟩,
  ⟨"74", "Importat…", true, ["- rev. 197…"]⟩,
  ⟨"75", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"76", "Rates of…", true, ["- rev. 193…"]⟩,
  ⟨"77", "Workmen'…", true, ["- spent"]⟩,
  ⟨"78", "Local", true, []⟩,
  ⟨"79", "Poor Law…", true, ["- spent"]⟩,
  ⟨"8", "Preventi…", false, []⟩,
  ⟨"80", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded, .revocationRecorded, .local, .local, .spent, .spent, .spent, .spent, .spent, .local, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .local, .revocationRecorded, .local, .spent, .revocationRecorded, .spent, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .spent, .noClassifiedEnding, .local] := by decide +kernel

example : compare "44" "45" = .lt := by decide +kernel

