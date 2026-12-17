import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"46", "Local", true, []⟩,
  ⟨"47", "Local", true, []⟩,
  ⟨"48", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"49", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"5", "Planning…", true, ["- spent"]⟩,
  ⟨"50", "Scutch M…", true, ["- spent"]⟩,
  ⟨"51", "Local", true, []⟩,
  ⟨"52", "Railway …", true, ["- spent"]⟩,
  ⟨"53", "Unemploy…", true, ["- spent"]⟩,
  ⟨"54", "National…", true, ["- spent"]⟩,
  ⟨"55", "Local", true, []⟩,
  ⟨"56", "Local", true, []⟩,
  ⟨"57", "Factorie…", true, ["- spent"]⟩,
  ⟨"58", "Parliame…", true, ["- spent"]⟩,
  ⟨"59", "Parliame…", true, ["- spent"]⟩,
  ⟨"6", "Public U…", true, ["- spent"]⟩,
  ⟨"60", "Importat…", true, ["- rev. 194…"]⟩,
  ⟨"61", "Ryegrass…", true, ["- expired"]⟩,
  ⟨"62", "Ryegrass…", true, ["- expired"]⟩,
  ⟨"63", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"64", "Medicine…", true, ["- spent"]⟩,
  ⟨"65", "Local", true, []⟩,
  ⟨"66", "Factorie…", false, []⟩,
  ⟨"67", "Parliame…", true, ["- spent"]⟩,
  ⟨"68", "Local", true, []⟩,
  ⟨"69", "Excessiv…", true, ["- spent"]⟩,
  ⟨"7", "Local", true, []⟩,
  ⟨"70", "Housing …", true, ["- spent"]⟩,
  ⟨"71", "Sale of …", true, ["- rev. 195…"]⟩,
  ⟨"72", "National…", true, ["- spent"]⟩,
  ⟨"73", "Location…", true, ["- rev. 194…"]⟩,
  ⟨"74", "Local", true, []⟩,
  ⟨"75", "Local", true, []⟩,
  ⟨"76", "Road Veh…", true, ["- rev. 194…"]⟩,
  ⟨"77", "Preventi…", false, ["Am. - 19…"]⟩,
  ⟨"78", "Restrict…", true, ["- spent"]⟩,
  ⟨"79", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Intoxica…", true, ["- expired"]⟩,
  ⟨"81", "Restrict…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .local, .revocationRecorded, .revocationRecorded, .spent, .spent, .local, .spent, .spent, .spent, .local, .local, .spent, .spent, .spent, .spent, .revocationRecorded, .expired, .expired, .expired, .spent, .local, .noClassifiedEnding, .spent, .local, .spent, .local, .spent, .revocationRecorded, .spent, .revocationRecorded, .local, .local, .revocationRecorded, .noClassifiedEnding, .spent, .expired, .local, .expired, .spent] := by decide +kernel

example : compare "45" "46" = .lt := by decide +kernel

