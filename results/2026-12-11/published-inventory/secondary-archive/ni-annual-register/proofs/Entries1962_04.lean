import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Radioact…", true, ["- rev. 196…"]⟩,
  ⟨"244", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"245", "Radioact…", true, ["- rev. 196…"]⟩,
  ⟨"246", "Radioact…", false, []⟩,
  ⟨"247", "Radioact…", false, ["- rev. 196…"]⟩,
  ⟨"248", "Radioact…", false, ["Art. 4 a…"]⟩,
  ⟨"249", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"25", "Importat…", true, ["- spent"]⟩,
  ⟨"250", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"251", "Radioact…", true, ["- rev. 198…"]⟩,
  ⟨"252", "Public H…", true, ["- spent"]⟩,
  ⟨"253", "Local", true, []⟩,
  ⟨"254", "Local", true, []⟩,
  ⟨"26", "Ram Subs…", false, ["- rev. wit…"]⟩,
  ⟨"27", "Family A…", true, ["- spent"]⟩,
  ⟨"28", "Teachers…", false, []⟩,
  ⟨"29", "National…", true, ["- rev. 196…"]⟩,
  ⟨"3", "Nurses a…", true, ["- spent"]⟩,
  ⟨"30", "National…", true, ["- rev. 196…"]⟩,
  ⟨"31", "National…", true, ["- spent"]⟩,
  ⟨"32", "National…", true, ["- rev. 197…"]⟩,
  ⟨"33", "Foyle Ar…", true, ["- rev. 196…"]⟩,
  ⟨"34", "Foyle Ar…", true, ["- expired"]⟩,
  ⟨"35", "National…", true, ["- spent"]⟩,
  ⟨"36", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"37", "Local", true, []⟩,
  ⟨"38", "Local", true, []⟩,
  ⟨"39", "Local", false, []⟩,
  ⟨"4", "Poultry …", false, ["- rev. wit…"]⟩,
  ⟨"40", "Public H…", false, []⟩,
  ⟨"41", "Coroners…", true, ["- rev. 196…"]⟩,
  ⟨"42", "Local Go…", false, ["Am. - 19…"]⟩,
  ⟨"43", "Ministri…", false, []⟩,
  ⟨"44", "Roads (S…", true, ["- spent"]⟩,
  ⟨"45", "Health S…", true, ["- spent"]⟩,
  ⟨"46", "Local", true, []⟩,
  ⟨"47", "Mental H…", true, ["- spent"]⟩,
  ⟨"48", "Aid to I…", true, ["- rev. 196…"]⟩,
  ⟨"49", "Training…", true, ["- expired"]⟩,
  ⟨"5", "Educatio…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .local, .local, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .expired, .spent, .revocationRecorded, .local, .local, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .spent, .local, .spent, .revocationRecorded, .expired, .revocationRecorded] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

