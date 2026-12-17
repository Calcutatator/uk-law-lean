import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"208", "Parliame…", true, ["- expired"]⟩,
  ⟨"209", "Emergenc…", true, ["- rev. 194…"]⟩,
  ⟨"21", "Specifie…", true, ["- spent"]⟩,
  ⟨"210", "Liabilit…", true, ["- spent"]⟩,
  ⟨"211", "Unemploy…", true, ["- spent"]⟩,
  ⟨"212", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"213", "National…", true, ["- spent"]⟩,
  ⟨"214", "Contribu…", true, ["- spent"]⟩,
  ⟨"215", "Coal (Re…", true, ["- rev. 195…"]⟩,
  ⟨"22", "Temporar…", true, []⟩,
  ⟨"23", "Temporar…", true, []⟩,
  ⟨"24", "Temporar…", true, []⟩,
  ⟨"25", "Ice Crea…", true, ["- spent"]⟩,
  ⟨"26", "Feeding …", true, ["- spent"]⟩,
  ⟨"27", "Temporar…", true, []⟩,
  ⟨"28", "Temporar…", true, []⟩,
  ⟨"29", "Temporar…", true, []⟩,
  ⟨"3", "Marketin…", true, ["- spent"]⟩,
  ⟨"30", "Temporar…", true, []⟩,
  ⟨"31", "Temporar…", true, []⟩,
  ⟨"32", "Road Veh…", true, ["- rev. 194…"]⟩,
  ⟨"33", "Fire Pre…", true, ["- rev. 194…"]⟩,
  ⟨"34", "Fire Pre…", true, ["- rev. 194…"]⟩,
  ⟨"35", "Civil De…", true, ["- spent"]⟩,
  ⟨"36", "Local", true, []⟩,
  ⟨"37", "Local", true, []⟩,
  ⟨"38", "Temporar…", true, []⟩,
  ⟨"39", "Temporar…", true, []⟩,
  ⟨"4", "Vessels …", true, ["- rev. 194…"]⟩,
  ⟨"40", "Petroleu…", true, ["- spent"]⟩,
  ⟨"41", "Governme…", true, ["- spent"]⟩,
  ⟨"42", "Feeding …", true, ["- expired"]⟩,
  ⟨"43", "Feeding …", true, ["- spent"]⟩,
  ⟨"44", "King's S…", true, ["- expired"]⟩,
  ⟨"45", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"46", "Explosiv…", true, ["- rev. 195…"]⟩,
  ⟨"47", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"48", "Local", true, []⟩,
  ⟨"49", "Local", true, []⟩,
  ⟨"5", "Factorie…", true, ["- rev. 194…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.expired, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .spent, .spent, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .spent, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .local, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .spent, .spent, .expired, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .revocationRecorded] := by decide +kernel

example : compare "207" "208" = .lt := by decide +kernel

