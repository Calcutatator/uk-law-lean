import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"172", "National…", true, []⟩,
  ⟨"173", "Public H…", true, ["- spent"]⟩,
  ⟨"174", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"18", "Local", true, []⟩,
  ⟨"19", "Public H…", true, ["- spent"]⟩,
  ⟨"2", "Local", true, []⟩,
  ⟨"20", "Raw Opiu…", true, ["- rev. 193…"]⟩,
  ⟨"21", "Dangerou…", true, ["- rev. 193…"]⟩,
  ⟨"22", "Local", true, []⟩,
  ⟨"23", "Local", true, []⟩,
  ⟨"24", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"25", "Local", true, []⟩,
  ⟨"26", "Dangerou…", true, ["- rev. 193…"]⟩,
  ⟨"27", "National…", true, ["- rev. 193…"]⟩,
  ⟨"28", "Local", true, []⟩,
  ⟨"29", "Workmen'…", true, ["- spent"]⟩,
  ⟨"3", "Importat…", true, ["- rev. 193…"]⟩,
  ⟨"30", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"31", "Local", true, []⟩,
  ⟨"32", "Arms and…", true, ["- spent"]⟩,
  ⟨"33", "Local", true, []⟩,
  ⟨"34", "Unemploy…", true, ["- spent"]⟩,
  ⟨"35", "Slaughte…", true, ["- spent"]⟩,
  ⟨"36", "Local", true, []⟩,
  ⟨"37", "Local", true, []⟩,
  ⟨"38", "Local", true, []⟩,
  ⟨"39", "Local", true, []⟩,
  ⟨"4", "Local", true, []⟩,
  ⟨"40", "Parliame…", true, ["- rev. 193…"]⟩,
  ⟨"41", "Local", true, []⟩,
  ⟨"42", "Local", true, []⟩,
  ⟨"43", "County a…", true, ["- rev. 194…"]⟩,
  ⟨"44", "Guardian…", true, ["- spent"]⟩,
  ⟨"45", "Urban Di…", true, ["- rev. 194…"]⟩,
  ⟨"46", "Aldermen…", true, ["- rev. 194…"]⟩,
  ⟨"47", "Local", true, []⟩,
  ⟨"48", "Local", true, []⟩,
  ⟨"49", "Universi…", true, ["- expired"]⟩,
  ⟨"5", "Gas: Rat…", true, ["- expired"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .italicWithoutClassifiedEnding, .spent, .revocationRecorded, .local, .spent, .local, .revocationRecorded, .revocationRecorded, .local, .local, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .local, .spent, .revocationRecorded, .revocationRecorded, .local, .spent, .local, .spent, .spent, .local, .local, .local, .local, .local, .revocationRecorded, .local, .local, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .local, .local, .expired, .expired] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

