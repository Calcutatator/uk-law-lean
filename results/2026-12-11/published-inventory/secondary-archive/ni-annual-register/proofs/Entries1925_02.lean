import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"34", "Petroleu…", true, ["- spent"]⟩,
  ⟨"35", "Royal Ul…", true, ["- rev.1935…"]⟩,
  ⟨"36", "Unemploy…", true, ["- rev. 192…"]⟩,
  ⟨"37", "Local", true, []⟩,
  ⟨"38", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"39", "Local", true, []⟩,
  ⟨"4", "National…", true, ["- rev. 193…"]⟩,
  ⟨"40", "Explosiv…", true, ["- rev. 200…"]⟩,
  ⟨"41", "Explosiv…", true, ["- rev. 200…"]⟩,
  ⟨"42", "Explosiv…", true, ["- rev. 200…"]⟩,
  ⟨"43", "Explosiv…", true, ["- rev. 200…"]⟩,
  ⟨"44", "Unemploy…", true, ["- spent"]⟩,
  ⟨"45", "National…", true, ["- spent"]⟩,
  ⟨"46", "Census o…", true, ["- spent"]⟩,
  ⟨"47", "Census o…", true, ["- spent"]⟩,
  ⟨"48", "Census o…", false, ["- spent"]⟩,
  ⟨"49", "Factory …", false, ["- rev. wit…"]⟩,
  ⟨"5", "National…", true, ["- rev. 193…"]⟩,
  ⟨"50", "Educatio…", true, ["- rev. 192…"]⟩,
  ⟨"51", "Regs. fo…", true, ["- rev. 192…"]⟩,
  ⟨"52", "No Detai…", true, []⟩,
  ⟨"53", "No Detai…", true, []⟩,
  ⟨"54", "No Detai…", true, []⟩,
  ⟨"55", "No Detai…", true, []⟩,
  ⟨"56", "No Detai…", true, []⟩,
  ⟨"57", "No Detai…", true, []⟩,
  ⟨"58", "No Detai…", true, []⟩,
  ⟨"59", "Treasury…", true, ["- rev. 193…"]⟩,
  ⟨"6", "Local", true, []⟩,
  ⟨"60", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"61", "Census o…", true, ["- spent"]⟩,
  ⟨"62", "Census o…", true, ["- spent"]⟩,
  ⟨"63", "Census o…", true, ["- spent"]⟩,
  ⟨"64", "Special …", true, ["- rev. 192…"]⟩,
  ⟨"65", "National…", true, ["- spent"]⟩,
  ⟨"66", "Teachers…", true, ["- spent"]⟩,
  ⟨"67", "Unemploy…", true, ["- expired"]⟩,
  ⟨"68", "Census o…", true, ["- spent"]⟩,
  ⟨"69", "Workmen'…", true, ["- rev. 192…"]⟩,
  ⟨"7", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .italicWithoutClassifiedEnding, .revocationRecorded, .local, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .local, .spent, .spent, .spent, .spent, .revocationRecorded, .spent, .spent, .expired, .spent, .revocationRecorded, .local] := by decide +kernel

example : compare "33" "34" = .lt := by decide +kernel

