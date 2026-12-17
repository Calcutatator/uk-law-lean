import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"31", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"32", "Lifting …", true, ["- rev. 194…"]⟩,
  ⟨"33", "National…", true, ["- spent"]⟩,
  ⟨"34", "Explosiv…", true, ["- rev. 200…"]⟩,
  ⟨"35", "National…", true, ["- spent"]⟩,
  ⟨"36", "Local", true, []⟩,
  ⟨"37", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"38", "Waste of…", true, ["- spent"]⟩,
  ⟨"39", "Factorie…", false, ["- rev. wit…"]⟩,
  ⟨"4", "Railways…", true, ["- expired"]⟩,
  ⟨"40", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"41", "Local", true, []⟩,
  ⟨"42", "Ministri…", true, ["- spent"]⟩,
  ⟨"43", "Ministri…", false, ["Am. - 19…", "Appl. wi…"]⟩,
  ⟨"44", "Lifting …", true, ["- expired"]⟩,
  ⟨"45", "Coal Sup…", true, ["- spent"]⟩,
  ⟨"46", "Teachers…", true, ["- spent"]⟩,
  ⟨"47", "Housing …", true, ["- spent"]⟩,
  ⟨"48", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"49", "Contribu…", true, ["- spent"]⟩,
  ⟨"5", "Local", true, []⟩,
  ⟨"50", "Variatio…", true, ["- spent"]⟩,
  ⟨"51", "Ryegrass…", false, ["- expired"]⟩,
  ⟨"52", "Ryegrass…", false, ["- expired"]⟩,
  ⟨"53", "Local", true, []⟩,
  ⟨"54", "Local", true, []⟩,
  ⟨"55", "Control …", true, ["- rev. 194…"]⟩,
  ⟨"56", "Exercise…", true, ["- spent"]⟩,
  ⟨"57", "Intoxica…", true, ["- expired"]⟩,
  ⟨"58", "Planning…", true, ["- spent"]⟩,
  ⟨"59", "Motor Ve…", true, ["- expired"]⟩,
  ⟨"6", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"60", "Local", true, []⟩,
  ⟨"61", "Ministri…", false, ["Am. - 19…"]⟩,
  ⟨"62", "Teachers…", true, ["- spent"]⟩,
  ⟨"63", "Teachers…", true, ["- spent"]⟩,
  ⟨"64", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"65", "Local", true, []⟩,
  ⟨"66", "Solicito…", true, ["- spent"]⟩,
  ⟨"67", "Parliame…", true, ["- expired"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .local, .revocationRecorded, .spent, .revocationRecorded, .expired, .expired, .local, .spent, .noClassifiedEnding, .expired, .spent, .spent, .spent, .revocationRecorded, .spent, .local, .spent, .expired, .expired, .local, .local, .revocationRecorded, .spent, .expired, .spent, .expired, .revocationRecorded, .local, .noClassifiedEnding, .spent, .spent, .spent, .local, .spent, .expired] := by decide +kernel

example : compare "30" "31" = .lt := by decide +kernel

