import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"18", "Voluntar…", true, ["- rev. 196…"]⟩,
  ⟨"19", "Voluntar…", true, ["- rev. 195…"]⟩,
  ⟨"2", "Local", true, []⟩,
  ⟨"20", "Importat…", true, ["- rev. 195…"]⟩,
  ⟨"21", "Importat…", true, ["- rev. 196…"]⟩,
  ⟨"22", "National…", true, ["- rev. 196…"]⟩,
  ⟨"23", "Land Reg…", false, ["- rev. wit…"]⟩,
  ⟨"24", "Registra…", true, ["- rev. 201…"]⟩,
  ⟨"25", "Catering…", true, ["- rev. 201…"]⟩,
  ⟨"26", "Catering…", true, ["- rev. 201…"]⟩,
  ⟨"27", "Superann…", false, []⟩,
  ⟨"28", "Forestry…", true, ["- spent"]⟩,
  ⟨"29", "Housing …", true, ["- expired"]⟩,
  ⟨"3", "Rate of …", true, ["- expired"]⟩,
  ⟨"30", "Housing …", true, ["- spent"]⟩,
  ⟨"31", "Shirtmak…", true, ["- rev. 196…"]⟩,
  ⟨"32", "Local", true, []⟩,
  ⟨"33", "Forestry…", false, []⟩,
  ⟨"34", "Local", true, []⟩,
  ⟨"35", "Training…", true, ["- expired"]⟩,
  ⟨"36", "Local", true, []⟩,
  ⟨"37", "Prisons:…", true, ["- spent"]⟩,
  ⟨"38", "National…", true, ["- rev. 196…"]⟩,
  ⟨"39", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"4", "Local", true, []⟩,
  ⟨"40", "Importat…", true, ["- spent"]⟩,
  ⟨"41", "Importat…", true, ["- rev. 195…"]⟩,
  ⟨"42", "Importat…", true, ["- expired"]⟩,
  ⟨"43", "Reserve …", false, ["Art. 1 r…", "Arts. 1-…", "Arts. 6-…"]⟩,
  ⟨"44", "Public B…", true, ["- spent"]⟩,
  ⟨"45", "Brush an…", true, ["- rev. 195…"]⟩,
  ⟨"46", "Foyle Ar…", true, ["- rev. 196…"]⟩,
  ⟨"47", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"48", "Training…", true, ["- rev. 195…"]⟩,
  ⟨"49", "Local", true, []⟩,
  ⟨"5", "Local", true, []⟩,
  ⟨"50", "Compulso…", true, ["- rev. 195…"]⟩,
  ⟨"51", "Rope, Tw…", true, ["- rev. 197…"]⟩,
  ⟨"52", "Brush an…", true, ["- rev. 196…"]⟩,
  ⟨"53", "House to…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .expired, .expired, .spent, .revocationRecorded, .local, .noClassifiedEnding, .local, .expired, .local, .spent, .revocationRecorded, .revocationRecorded, .local, .spent, .revocationRecorded, .expired, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "170" "18" = .lt := by decide +kernel

