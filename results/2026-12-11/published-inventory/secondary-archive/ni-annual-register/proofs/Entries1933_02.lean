import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"48", "Unemploy…", true, ["- expired"]⟩,
  ⟨"49", "Unemploy…", true, ["- spent"]⟩,
  ⟨"5", "Local", true, []⟩,
  ⟨"50", "Tubercul…", true, ["- rev. 194…"]⟩,
  ⟨"51", "Local", true, []⟩,
  ⟨"52", "Motor Ca…", true, ["- rev. 193…"]⟩,
  ⟨"53", "Portal I…", true, ["- rev. 197…"]⟩,
  ⟨"54", "Local", true, []⟩,
  ⟨"55", "Local", true, []⟩,
  ⟨"56", "Sanitary…", true, ["- rev. 193…"]⟩,
  ⟨"57", "Local", true, []⟩,
  ⟨"58", "Ulster S…", true, ["- rev. 193…"]⟩,
  ⟨"59", "Clay Wor…", true, ["- rev. 199…"]⟩,
  ⟨"6", "Gas: Rat…", true, ["- expired"]⟩,
  ⟨"60", "Local", true, []⟩,
  ⟨"61", "Public H…", true, ["- rev. 194…"]⟩,
  ⟨"62", "King's S…", true, ["- expired"]⟩,
  ⟨"63", "Local", true, []⟩,
  ⟨"64", "Pensions…", false, ["Am. - 19…"]⟩,
  ⟨"65", "Instruct…", true, ["- rev. 193…"]⟩,
  ⟨"66", "National…", true, ["- spent"]⟩,
  ⟨"67", "Royal Ul…", true, ["- rev. 193…"]⟩,
  ⟨"68", "National…", true, ["- spent"]⟩,
  ⟨"69", "Road Veh…", true, ["- rev. 196…"]⟩,
  ⟨"7", "Local", true, []⟩,
  ⟨"70", "Live Sto…", true, ["- rev. 197…"]⟩,
  ⟨"71", "Live Sto…", true, ["- rev. 193…"]⟩,
  ⟨"72", "Local", true, []⟩,
  ⟨"73", "Local", true, []⟩,
  ⟨"74", "Public H…", true, ["- rev. 193…"]⟩,
  ⟨"75", "Black Sc…", true, ["- rev. 195…"]⟩,
  ⟨"76", "Petroleu…", true, ["- rev. 193…"]⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Electric…", true, ["- spent"]⟩,
  ⟨"79", "Unemploy…", true, ["- expired"]⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Civil Au…", true, ["- rev. 195…"]⟩,
  ⟨"81", "Destruct…", true, ["- rev. 196…"]⟩,
  ⟨"82", "Importat…", true, ["- rev. 193…"]⟩,
  ⟨"83", "Public S…", true, ["- supersed…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.expired, .spent, .local, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .local, .local, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .expired, .local, .revocationRecorded, .expired, .local, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .spent, .expired, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "47" "48" = .lt := by decide +kernel

