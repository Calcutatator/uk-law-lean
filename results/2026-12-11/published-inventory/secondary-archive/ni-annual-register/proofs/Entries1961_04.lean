import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Housing …", true, ["- spent"]⟩,
  ⟨"244", "Local Go…", true, ["- rev. 196…"]⟩,
  ⟨"245", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"246", "Mental H…", false, []⟩,
  ⟨"247", "Local", true, []⟩,
  ⟨"248", "Aerated …", true, ["- rev. 196…"]⟩,
  ⟨"249", "Teachers…", true, ["- rev. 196…"]⟩,
  ⟨"25", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"250", "Teachers…", true, ["- rev. 196…"]⟩,
  ⟨"251", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"252", "Youth Em…", true, ["- rev. 196…"]⟩,
  ⟨"253", "Training…", true, ["- rev. 196…"]⟩,
  ⟨"254", "Institut…", true, ["- rev. 196…"]⟩,
  ⟨"255", "Capital …", true, ["- spent"]⟩,
  ⟨"256", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"257", "Housing …", true, ["- expired"]⟩,
  ⟨"258", "Housing …", true, ["- spent"]⟩,
  ⟨"26", "Local", true, []⟩,
  ⟨"27", "Diseases…", true, ["- spent"]⟩,
  ⟨"28", "Importat…", true, ["- rev. 198…"]⟩,
  ⟨"29", "No Recor…", true, []⟩,
  ⟨"3", "National…", true, ["- spent"]⟩,
  ⟨"30", "Importat…", true, ["- expired"]⟩,
  ⟨"31", "Condense…", true, ["- rev. 197…"]⟩,
  ⟨"32", "Bee Pest…", true, ["- spent"]⟩,
  ⟨"33", "Local", true, []⟩,
  ⟨"34", "O. appoi…", false, []⟩,
  ⟨"35", "Flour (C…", true, ["- rev. 196…"]⟩,
  ⟨"36", "Local", true, []⟩,
  ⟨"37", "Local", true, []⟩,
  ⟨"38", "Weights …", true, ["- rev. 196…"]⟩,
  ⟨"39", "Welfare …", true, ["- rev. 196…"]⟩,
  ⟨"4", "Accredit…", true, ["- rev. 196…"]⟩,
  ⟨"40", "National…", true, ["- rev. 196…"]⟩,
  ⟨"41", "National…", true, ["- rev. 196…"]⟩,
  ⟨"42", "Local Go…", true, ["- rev. 196…"]⟩,
  ⟨"43", "Foot-and…", true, ["- rev. 196…"]⟩,
  ⟨"44", "Roads (S…", false, ["Am. - 19…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…"]⟩,
  ⟨"45", "National…", true, ["- rev. 197…"]⟩,
  ⟨"46", "Poultry …", false, ["Am. - 19…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .expired, .spent, .local, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .expired, .revocationRecorded, .spent, .local, .noClassifiedEnding, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

