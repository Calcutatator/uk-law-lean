import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"26", "National…", true, ["- spent"]⟩,
  ⟨"27", "Training…", true, ["- rev. 196…"]⟩,
  ⟨"28", "Local", true, []⟩,
  ⟨"29", "Local", true, []⟩,
  ⟨"3", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"30", "Foyle Ar…", false, []⟩,
  ⟨"31", "Educatio…", true, ["- rev. 197…"]⟩,
  ⟨"32", "National…", true, ["- rev. 196…"]⟩,
  ⟨"33", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"34", "Local", true, []⟩,
  ⟨"35", "Betting …", false, []⟩,
  ⟨"36", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"37", "Training…", true, ["- rev. 196…"]⟩,
  ⟨"38", "Local", true, []⟩,
  ⟨"39", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"4", "Road Hau…", true, ["- rev. 195…"]⟩,
  ⟨"40", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"41", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"42", "Parliame…", true, ["- spent"]⟩,
  ⟨"43", "National…", true, ["- rev. 196…"]⟩,
  ⟨"44", "Methylat…", false, []⟩,
  ⟨"45", "Civil Se…", true, ["- spent"]⟩,
  ⟨"46", "Training…", true, ["- expired"]⟩,
  ⟨"47", "Accredit…", true, ["- spent"]⟩,
  ⟨"48", "Pharmace…", true, ["- rev. 195…"]⟩,
  ⟨"49", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"5", "Supreme …", true, ["- rev. 198…"]⟩,
  ⟨"50", "Local", true, []⟩,
  ⟨"51", "Local", true, []⟩,
  ⟨"52", "Ulster S…", false, []⟩,
  ⟨"53", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"54", "Tubercul…", true, ["- rev. 199…"]⟩,
  ⟨"55", "O. appro…", true, ["- spent"]⟩,
  ⟨"56", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"57", "O. appoi…", true, ["- spent"]⟩,
  ⟨"58", "Road Veh…", true, ["- rev. 196…"]⟩,
  ⟨"59", "Petty Se…", true, ["- rev. 196…"]⟩,
  ⟨"6", "Supreme …", true, ["- rev. 198…"]⟩,
  ⟨"60", "Local", true, []⟩,
  ⟨"61", "Accredit…", true, ["supersed…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .revocationRecorded, .local, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "25" "26" = .lt := by decide +kernel

