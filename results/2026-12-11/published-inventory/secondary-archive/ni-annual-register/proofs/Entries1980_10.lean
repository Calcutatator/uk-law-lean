import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"46", "Local", true, []⟩,
  ⟨"460", "Nurses (…", false, []⟩,
  ⟨"461", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"462", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"463", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"464", "Medicine…", true, ["- spent"]⟩,
  ⟨"465", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"466", "Medicine…", false, []⟩,
  ⟨"467", "Medicine…", false, ["Art. 8 i…"]⟩,
  ⟨"468", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"469", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"47", "Local", true, []⟩,
  ⟨"48", "Birds of…", false, []⟩,
  ⟨"49", "Road Tra…", true, ["- rev. 198…"]⟩,
  ⟨"5", "Warble F…", false, []⟩,
  ⟨"50", "Road Tra…", true, ["- rev. 198…"]⟩,
  ⟨"51", "Goods Ve…", true, ["- rev. 198…"]⟩,
  ⟨"52", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"53", "Friendly…", true, ["- rev. 198…"]⟩,
  ⟨"54", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"55", "Building…", true, ["- rev. 198…"]⟩,
  ⟨"56", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"57", "Building…", true, ["- rev. 198…"]⟩,
  ⟨"58", "Pigs (Ca…", true, ["- rev. 198…"]⟩,
  ⟨"59", "Industri…", false, []⟩,
  ⟨"6", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"60", "Administ…", false, []⟩,
  ⟨"61", "Employme…", false, []⟩,
  ⟨"62", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"63", "Rates (R…", true, ["- expired"]⟩,
  ⟨"64", "Misuse o…", true, ["- rev. 198…"]⟩,
  ⟨"65", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"66", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"67", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"68", "Prohibit…", false, []⟩,
  ⟨"69", "Local", true, []⟩,
  ⟨"7", "Blood Te…", false, []⟩,
  ⟨"70", "Laundry …", false, []⟩,
  ⟨"71", "Local", true, []⟩,
  ⟨"72", "Off-Stre…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .noClassifiedEnding, .noClassifiedEnding, .local, .spent] := by decide +kernel

example : compare "459" "46" = .lt := by decide +kernel

