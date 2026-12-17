import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"33", "National…", true, ["- rev. 196…"]⟩,
  ⟨"34", "Local", true, []⟩,
  ⟨"35", "National…", true, ["- spent"]⟩,
  ⟨"36", "Local", true, []⟩,
  ⟨"37", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"38", "Importat…", true, ["- expired"]⟩,
  ⟨"39", "Local", true, []⟩,
  ⟨"4", "Control …", true, ["- rev. 196…"]⟩,
  ⟨"40", "Agricult…", true, ["- expired"]⟩,
  ⟨"41", "Importat…", true, ["- rev. 195…"]⟩,
  ⟨"42", "National…", true, ["- rev. 196…"]⟩,
  ⟨"43", "Agricult…", true, ["- expired"]⟩,
  ⟨"44", "Trade Sc…", true, ["- spent"]⟩,
  ⟨"45", "National…", true, ["- rev. 196…"]⟩,
  ⟨"46", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"47", "Eduatona…", true, ["- rev. 196…"]⟩,
  ⟨"48", "Summary …", false, ["Am. - 19…"]⟩,
  ⟨"49", "Public S…", true, ["- rev. 196…"]⟩,
  ⟨"5", "Family A…", true, ["- spent"]⟩,
  ⟨"50", "Local", true, []⟩,
  ⟨"51", "Primary …", true, ["- rev. 195…"]⟩,
  ⟨"52", "Primary …", true, ["- rev. 195…"]⟩,
  ⟨"53", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"54", "Institut…", true, ["- rev. 195…"]⟩,
  ⟨"55", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"56", "Handicap…", true, ["- rev. 195…"]⟩,
  ⟨"57", "Local", true, []⟩,
  ⟨"58", "Ice Crea…", true, ["- rev. 196…"]⟩,
  ⟨"59", "Coal Dis…", true, ["- expired"]⟩,
  ⟨"6", "Waste of…", true, ["- spent"]⟩,
  ⟨"60", "Coal Sup…", true, ["- rev. 195…"]⟩,
  ⟨"61", "Order in…", true, ["- rev. 195…"]⟩,
  ⟨"62", "Pharmace…", true, ["- spent"]⟩,
  ⟨"63", "Electora…", true, ["- supersed…"]⟩,
  ⟨"64", "Local", true, []⟩,
  ⟨"65", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"66", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"67", "Importat…", true, ["- rev. 195…"]⟩,
  ⟨"68", "Welfare …", true, ["- spent"]⟩,
  ⟨"69", "Aid to I…", true, ["- rev. 195…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .local, .spent, .local, .revocationRecorded, .expired, .local, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded] := by decide +kernel

example : compare "32" "33" = .lt := by decide +kernel

