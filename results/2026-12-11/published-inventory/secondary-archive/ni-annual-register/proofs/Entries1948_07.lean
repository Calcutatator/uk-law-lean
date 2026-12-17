import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "National…", false, ["- spent"]⟩,
  ⟨"36", "Resident…", true, ["- rev. 195…"]⟩,
  ⟨"37", "Drainage…", true, ["- spent"]⟩,
  ⟨"38", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"39", "National…", true, ["- spent"]⟩,
  ⟨"4", "Rate of …", true, ["- expired"]⟩,
  ⟨"40", "Health S…", true, ["- spent"]⟩,
  ⟨"41", "Registra…", true, ["- rev. 195…"]⟩,
  ⟨"42", "Revocati…", true, ["- spent"]⟩,
  ⟨"43", "Revocati…", true, ["- spent"]⟩,
  ⟨"44", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"45", "National…", true, ["- spent"]⟩,
  ⟨"46", "Training…", true, ["- spent"]⟩,
  ⟨"47", "Equipmen…", true, ["- rev. 197…"]⟩,
  ⟨"48", "External…", true, ["- rev. 195…"]⟩,
  ⟨"49", "Local", true, []⟩,
  ⟨"5", "Local", true, []⟩,
  ⟨"50", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"51", "Grass Se…", true, ["- rev. 194…"]⟩,
  ⟨"52", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"53", "Local", true, []⟩,
  ⟨"54", "Exchange…", false, []⟩,
  ⟨"55", "Primary …", false, ["- rev. 195…"]⟩,
  ⟨"56", "Institut…", false, ["- rev. 195…"]⟩,
  ⟨"57", "Grammar …", false, ["- rev. 195…"]⟩,
  ⟨"58", "Intermed…", false, ["- rev. 195…"]⟩,
  ⟨"59", "Religiou…", false, ["- rev. 196…"]⟩,
  ⟨"6", "General …", true, ["- rev. 194…"]⟩,
  ⟨"60", "Registra…", false, ["- rev. 197…"]⟩,
  ⟨"61", "Parliame…", false, ["- expired"]⟩,
  ⟨"62", "Further …", false, ["- rev. 195…"]⟩,
  ⟨"63", "Fire Ser…", false, ["- rev. 195…"]⟩,
  ⟨"64", "Local", false, []⟩,
  ⟨"65", "Local", false, []⟩,
  ⟨"66", "Local", false, []⟩,
  ⟨"67", "Local", false, []⟩,
  ⟨"68", "Handicap…", false, ["- rev. 195…"]⟩,
  ⟨"69", "Intercha…", false, ["- rev. 195…"]⟩,
  ⟨"7", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"70", "National…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .revocationRecorded, .spent, .spent, .spent, .expired, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .local, .local, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

