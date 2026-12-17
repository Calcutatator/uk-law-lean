import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Local", true, []⟩,
  ⟨"136", "Local", true, []⟩,
  ⟨"137", "National…", true, ["- spent"]⟩,
  ⟨"138", "The Stan…", true, ["- spent"]⟩,
  ⟨"139", "Public S…", true, ["- rev. 195…"]⟩,
  ⟨"14", "Malone T…", true, ["- expired"]⟩,
  ⟨"140", "Brush an…", true, ["- spent"]⟩,
  ⟨"141", "Colorado…", true, ["- rev. 198…"]⟩,
  ⟨"142", "Public H…", true, ["- rev. 195…"]⟩,
  ⟨"143", "Governme…", true, ["- expired"]⟩,
  ⟨"144", "Governme…", true, ["- rev. 196…"]⟩,
  ⟨"145", "Local", true, []⟩,
  ⟨"146", "Public H…", true, ["- spent"]⟩,
  ⟨"147", "Public H…", true, ["- spent"]⟩,
  ⟨"148", "Laundry …", true, ["- rev. 194…"]⟩,
  ⟨"149", "Restrict…", true, ["- spent"]⟩,
  ⟨"15", "Local", true, []⟩,
  ⟨"150", "Pensions…", false, []⟩,
  ⟨"151", "Registra…", false, ["- rev. 196…"]⟩,
  ⟨"152", "Factorie…", false, ["Am. - 19…"]⟩,
  ⟨"153", "Training…", true, ["- rev. 194…"]⟩,
  ⟨"154", "Factorie…", true, ["- rev. 195…"]⟩,
  ⟨"155", "Retail B…", true, ["- rev. 195…"]⟩,
  ⟨"156", "Local", true, []⟩,
  ⟨"157", "Public H…", true, ["- spent"]⟩,
  ⟨"158", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"159", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"16", "National…", true, ["- spent"]⟩,
  ⟨"160", "Order no…", true, ["- spent"]⟩,
  ⟨"161", "Boot and…", true, ["- rev. 195…"]⟩,
  ⟨"162", "Domestic…", true, ["- spent"]⟩,
  ⟨"163", "Utility …", true, ["- rev. 194…"]⟩,
  ⟨"164", "Local", true, []⟩,
  ⟨"165", "Technica…", true, ["- rev. 195…"]⟩,
  ⟨"166", "Secondar…", true, ["- expired"]⟩,
  ⟨"167", "Road Veh…", true, ["- rev. 197…"]⟩,
  ⟨"168", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"169", "Public H…", true, ["- spent"]⟩,
  ⟨"17", "Local", true, []⟩,
  ⟨"170", "National…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .local, .spent, .spent, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .local, .spent, .spent, .revocationRecorded, .spent, .local, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .local, .revocationRecorded, .expired, .revocationRecorded, .spent, .spent, .local, .spent] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

