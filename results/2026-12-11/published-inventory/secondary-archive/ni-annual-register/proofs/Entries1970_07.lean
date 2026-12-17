import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Road Ser…", true, ["- rev. 198…"]⟩,
  ⟨"352", "Road Fre…", true, ["- rev. 198…"]⟩,
  ⟨"36", "Local", true, []⟩,
  ⟨"37", "Brucello…", true, ["- rev. 197…"]⟩,
  ⟨"38", "National…", true, ["- rev. 197…"]⟩,
  ⟨"39", "Local", true, []⟩,
  ⟨"4", "Eel Fish…", true, ["- rev. 197…"]⟩,
  ⟨"40", "Heavy Go…", true, ["- rev. 198…"]⟩,
  ⟨"41", "Roads Se…", true, ["- rev. 198…"]⟩,
  ⟨"42", "Local", true, []⟩,
  ⟨"43", "Local", true, []⟩,
  ⟨"44", "National…", true, ["- rev. 197…"]⟩,
  ⟨"45", "Angling …", true, ["- rev. 197…"]⟩,
  ⟨"46", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"47", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"48", "Civil De…", true, ["- spent"]⟩,
  ⟨"49", "Bee Pest…", true, ["- spent"]⟩,
  ⟨"5", "Local", true, []⟩,
  ⟨"50", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"51", "Housing …", true, ["- spent"]⟩,
  ⟨"52", "Agricult…", true, ["- rev. 197…"]⟩,
  ⟨"53", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"54", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"55", "Paper Bo…", true, ["- rev. 197…"]⟩,
  ⟨"56", "Health S…", true, ["- rev. 200…"]⟩,
  ⟨"57", "Roads (S…", false, ["Am.- 197…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…", "Sch. 3 r…", "Sch. 4 r…"]⟩,
  ⟨"58", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"59", "Agricult…", false, []⟩,
  ⟨"6", "Local", true, []⟩,
  ⟨"60", "Parliame…", false, []⟩,
  ⟨"61", "Family P…", false, []⟩,
  ⟨"62", "Egg Qual…", true, ["- rev. 197…"]⟩,
  ⟨"63", "Milk (Su…", true, ["- spent"]⟩,
  ⟨"64", "Local", true, []⟩,
  ⟨"65", "Training…", true, ["- expired"]⟩,
  ⟨"66", "Local", true, []⟩,
  ⟨"67", "Family A…", true, ["- spent"]⟩,
  ⟨"68", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"69", "Teachers…", false, []⟩,
  ⟨"7", "Marketin…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .local, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .local, .expired, .local, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

