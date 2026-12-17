import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"3", "Guardian…", true, ["- spent"]⟩,
  ⟨"30", "Medical …", true, ["- rev. 193…"]⟩,
  ⟨"31", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"32", "Public E…", true, ["- rev. 193…"]⟩,
  ⟨"33", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"34", "National…", true, ["- rev. 192…"]⟩,
  ⟨"35", "Teachers…", true, ["- spent"]⟩,
  ⟨"36", "County a…", true, ["- rev. 194…"]⟩,
  ⟨"37", "Royal Ul…", true, ["- expired"]⟩,
  ⟨"38", "No Detai…", true, []⟩,
  ⟨"39", "No Detai…", true, []⟩,
  ⟨"4", "Educatio…", true, ["- rev. 193…"]⟩,
  ⟨"40", "No Detai…", true, []⟩,
  ⟨"41", "Local", true, []⟩,
  ⟨"42", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"43", "Educatio…", true, ["- spent"]⟩,
  ⟨"44", "Local", true, []⟩,
  ⟨"45", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"46", "Parliame…", true, ["- rev. 192…"]⟩,
  ⟨"47", "Metallif…", true, ["- spent"]⟩,
  ⟨"48", "No Detai…", true, []⟩,
  ⟨"49", "Local", true, []⟩,
  ⟨"5", "Payments…", true, ["- rev. 194…"]⟩,
  ⟨"50", "Asylum B…", true, ["- rev. 194…"]⟩,
  ⟨"51", "No Detai…", true, []⟩,
  ⟨"52", "Irish La…", true, ["- spent"]⟩,
  ⟨"53", "Local", true, []⟩,
  ⟨"54", "Unemploy…", true, ["- expired"]⟩,
  ⟨"55", "Old Age …", true, ["- rev. 192…"]⟩,
  ⟨"56", "Justice …", true, ["- spent"]⟩,
  ⟨"57", "No Detai…", true, []⟩,
  ⟨"58", "Unemploy…", true, ["- spent"]⟩,
  ⟨"59", "Brush an…", true, ["- spent"]⟩,
  ⟨"6", "Local Go…", true, ["- rev. 193…"]⟩,
  ⟨"60", "Local Go…", true, ["- spent"]⟩,
  ⟨"61", "No Detai…", true, []⟩,
  ⟨"62", "Educatio…", true, ["- rev. 192…"]⟩,
  ⟨"63", "Parliame…", true, ["- rev. 192…"]⟩,
  ⟨"64", "No Detai…", true, []⟩,
  ⟨"65", "Trade Bo…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .expired, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .local, .revocationRecorded, .spent, .local, .spent, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .local, .expired, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .spent, .spent, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .spent] := by decide +kernel

example : compare "29" "3" = .lt := by decide +kernel

