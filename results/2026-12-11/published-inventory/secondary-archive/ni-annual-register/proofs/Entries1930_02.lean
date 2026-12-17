import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "National…", true, ["- rev. 193…"]⟩,
  ⟨"172", "Local", true, []⟩,
  ⟨"173", "Local", true, []⟩,
  ⟨"174", "National…", true, ["- spent"]⟩,
  ⟨"175", "National…", true, ["- rev. 193…"]⟩,
  ⟨"176", "National…", true, ["- spent"]⟩,
  ⟨"18", "Local", true, []⟩,
  ⟨"19", "Teachers…", true, ["- spent"]⟩,
  ⟨"2", "Local", true, []⟩,
  ⟨"20", "Petroleu…", true, ["- rev. 200…"]⟩,
  ⟨"21", "Petroleu…", false, ["Art. 1 a…", "Arts. 2,…", "Sch. am.…"]⟩,
  ⟨"22", "Rules fo…", true, ["- spent"]⟩,
  ⟨"23", "Local", true, []⟩,
  ⟨"24", "Local", true, []⟩,
  ⟨"25", "Local", true, []⟩,
  ⟨"26", "Local", true, []⟩,
  ⟨"27", "Local", true, []⟩,
  ⟨"28", "Housing …", true, ["- rev. 193…"]⟩,
  ⟨"29", "Housing:…", true, ["- spent"]⟩,
  ⟨"3", "Electric…", true, ["- spent"]⟩,
  ⟨"30", "Drainage…", true, ["- rev. 193…"]⟩,
  ⟨"31", "Represen…", true, ["- spent"]⟩,
  ⟨"32", "Local", true, []⟩,
  ⟨"33", "Local", true, []⟩,
  ⟨"34", "Local", true, []⟩,
  ⟨"35", "Local", true, []⟩,
  ⟨"36", "Prescrip…", true, ["- spent"]⟩,
  ⟨"37", "Local", true, []⟩,
  ⟨"38", "Drainage…", true, ["- spent"]⟩,
  ⟨"39", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"4", "Local", true, []⟩,
  ⟨"40", "Local", true, []⟩,
  ⟨"41", "Local", true, []⟩,
  ⟨"42", "Local", true, []⟩,
  ⟨"43", "Local", true, []⟩,
  ⟨"44", "Swine Fe…", true, []⟩,
  ⟨"45", "Black Sc…", true, ["- rev. 193…"]⟩,
  ⟨"46", "Local", true, []⟩,
  ⟨"47", "Local", true, []⟩,
  ⟨"48", "National…", true, ["- rev. 193…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .local, .local, .spent, .revocationRecorded, .spent, .local, .spent, .local, .revocationRecorded, .noClassifiedEnding, .spent, .local, .local, .local, .local, .local, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .local, .local, .local, .local, .spent, .local, .spent, .revocationRecorded, .local, .local, .local, .local, .local, .italicWithoutClassifiedEnding, .revocationRecorded, .local, .local, .revocationRecorded] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

