import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"34", "Prisons,…", true, ["- spent"]⟩,
  ⟨"35", "Local", true, ["- spent"]⟩,
  ⟨"36", "Local", true, ["- spent"]⟩,
  ⟨"37", "Performi…", true, ["- spent"]⟩,
  ⟨"38", "Transmit…", true, ["- rev. 199…"]⟩,
  ⟨"39", "Local", true, []⟩,
  ⟨"4", "Local", true, []⟩,
  ⟨"40", "Salaries…", true, ["- rev. 192…"]⟩,
  ⟨"41", "Local", true, []⟩,
  ⟨"42", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"43", "Local", true, []⟩,
  ⟨"44", "Ancient …", true, ["- spent"]⟩,
  ⟨"45", "Local", true, []⟩,
  ⟨"46", "Local", true, []⟩,
  ⟨"47", "Local", true, []⟩,
  ⟨"48", "Local", true, []⟩,
  ⟨"49", "Poor Law…", true, ["- spent"]⟩,
  ⟨"5", "Local", true, []⟩,
  ⟨"50", "National…", true, ["- rev. 193…"]⟩,
  ⟨"51", "National…", true, ["- spent"]⟩,
  ⟨"52", "Animals …", false, ["Am. - 19…"]⟩,
  ⟨"53", "Salaries…", true, ["- rev. 194…"]⟩,
  ⟨"54", "Local", true, []⟩,
  ⟨"55", "Acquisit…", true, ["- rev. 196…"]⟩,
  ⟨"56", "Local", true, []⟩,
  ⟨"57", "Motor Ca…", true, ["- rev. 195…"]⟩,
  ⟨"58", "Civil Se…", true, ["- rev. 195…"]⟩,
  ⟨"59", "Motor Ca…", true, ["- expired"]⟩,
  ⟨"6", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"60", "Local", true, []⟩,
  ⟨"61", "Compensa…", true, ["- spent"]⟩,
  ⟨"62", "Educatio…", true, ["- rev. 193…"]⟩,
  ⟨"63", "Land Pur…", false, []⟩,
  ⟨"64", "Woodwork…", true, ["- rev. 199…"]⟩,
  ⟨"65", "Local", true, []⟩,
  ⟨"66", "National…", true, ["- spent"]⟩,
  ⟨"67", "National…", true, ["- expired"]⟩,
  ⟨"68", "Training…", true, ["- spent"]⟩,
  ⟨"69", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"7", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .spent, .spent, .spent, .revocationRecorded, .local, .local, .revocationRecorded, .local, .spent, .local, .spent, .local, .local, .local, .local, .spent, .local, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .local, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .spent, .expired, .spent, .revocationRecorded, .local] := by decide +kernel

example : compare "33" "34" = .lt := by decide +kernel

