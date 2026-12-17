import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"34", "Local", true, []⟩,
  ⟨"35", "Roads Im…", true, ["- spent"]⟩,
  ⟨"36", "Local", true, []⟩,
  ⟨"37", "Criminal…", true, ["- spent"]⟩,
  ⟨"38", "Local", true, []⟩,
  ⟨"39", "Swine Fe…", true, ["- rev. 193…"]⟩,
  ⟨"4", "Local", true, []⟩,
  ⟨"40", "Agricult…", true, ["- rev. 193…"]⟩,
  ⟨"41", "Local", true, []⟩,
  ⟨"42", "Local", true, []⟩,
  ⟨"43", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"44", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"45", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"46", "Dangerou…", true, ["- rev. 193…"]⟩,
  ⟨"47", "Colorado…", true, ["- rev. 193…"]⟩,
  ⟨"48", "Peat Mos…", true, ["- rev. 197…"]⟩,
  ⟨"49", "Local", true, []⟩,
  ⟨"5", "Measurin…", true, ["- rev. 196…"]⟩,
  ⟨"50", "King's S…", true, ["- expired"]⟩,
  ⟨"51", "Local", true, []⟩,
  ⟨"52", "Secondar…", true, ["- rev. 193…"]⟩,
  ⟨"53", "Secondar…", true, ["- rev. 193…"]⟩,
  ⟨"54", "Public S…", true, ["- rev. 195…"]⟩,
  ⟨"55", "Local Go…", true, ["- spent"]⟩,
  ⟨"56", "Local", true, []⟩,
  ⟨"57", "Local", true, []⟩,
  ⟨"58", "Foreign …", true, ["- rev. 193…"]⟩,
  ⟨"59", "Foreign …", true, ["- rev. 193…"]⟩,
  ⟨"6", "Potatoes…", true, ["- rev. 196…"]⟩,
  ⟨"60", "Dangerou…", true, ["- rev. 193…"]⟩,
  ⟨"61", "No Detai…", true, []⟩,
  ⟨"62", "No Detai…", true, []⟩,
  ⟨"63", "No Detai…", true, []⟩,
  ⟨"64", "No Detai…", true, []⟩,
  ⟨"65", "No Detai…", true, []⟩,
  ⟨"66", "No Detai…", true, []⟩,
  ⟨"67", "No Detai…", true, []⟩,
  ⟨"68", "Local", true, []⟩,
  ⟨"69", "Local", true, []⟩,
  ⟨"7", "Portal I…", true, ["- rev. 193…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .spent, .local, .spent, .local, .revocationRecorded, .local, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .expired, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .local, .local, .revocationRecorded] := by decide +kernel

example : compare "33" "34" = .lt := by decide +kernel

