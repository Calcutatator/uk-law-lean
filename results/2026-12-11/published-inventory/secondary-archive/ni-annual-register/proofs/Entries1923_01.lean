import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"45", "Local", true, []⟩,
  ⟨"46", "Unemploy…", true, ["- rev. 192…"]⟩,
  ⟨"47", "Unemploy…", true, ["- spent"]⟩,
  ⟨"48", "Interned…", true, ["- spent"]⟩,
  ⟨"49", "Intoxica…", true, ["- spent"]⟩,
  ⟨"5", "Workmen'…", true, ["- rev. 192…"]⟩,
  ⟨"50", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"51", "Parliame…", true, ["- spent"]⟩,
  ⟨"52", "Teachers…", true, ["- rev. 192…"]⟩,
  ⟨"53", "Retired …", true, ["- spent"]⟩,
  ⟨"54", "Teachers…", true, ["- supersed…"]⟩,
  ⟨"55", "Local", true, []⟩,
  ⟨"56", "Unemploy…", true, ["- expired."]⟩,
  ⟨"57", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"58", "Interned…", true, ["- rev. 194…"]⟩,
  ⟨"59", "Live Sto…", true, ["- rev. 192…"]⟩,
  ⟨"6", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"60", "Local", true, []⟩,
  ⟨"61", "Unemploy…", true, ["- spent"]⟩,
  ⟨"62", "Unemploy…", true, ["- spent"]⟩,
  ⟨"63", "Unemploy…", true, ["- rev. 192…"]⟩,
  ⟨"64", "Allegian…", true, ["- spent"]⟩,
  ⟨"65", "Allegian…", true, ["- spent"]⟩,
  ⟨"66", "Colorado…", true, ["- spent"]⟩,
  ⟨"67", "Black Sc…", true, ["- rev. 193…"]⟩,
  ⟨"68", "Black Sc…", true, ["- spent"]⟩,
  ⟨"69", "Housing …", true, ["- expired"]⟩,
  ⟨"7", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"70", "Prisons …", true, ["- rev. 192…"]⟩,
  ⟨"71", "Public R…", true, ["- rev. 195…"]⟩,
  ⟨"72", "Peace Pr…", true, ["- spent"]⟩,
  ⟨"73", "Petty Se…", true, ["- spent"]⟩,
  ⟨"74", "Weights …", true, ["- spent"]⟩,
  ⟨"75-97", "Local", true, []⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"9", "Medical …", true, ["- rev. 192…"]⟩,
  ⟨"98", "Resident…", true, ["- rev. S.R…"]⟩,
  ⟨"99", "Road Fun…", true, ["- rev. S.R…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .local, .italicWithoutClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .spent, .local, .spent, .spent, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .spent, .expired, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "44" "45" = .lt := by decide +kernel

