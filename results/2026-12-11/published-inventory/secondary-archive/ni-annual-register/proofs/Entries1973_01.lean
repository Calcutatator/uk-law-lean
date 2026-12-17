import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Royal Ul…", false, []⟩,
  ⟨"136", "Local Go…", false, []⟩,
  ⟨"137", "Educatio…", true, ["- spent"]⟩,
  ⟨"138", "Nurses a…", false, []⟩,
  ⟨"139", "District…", true, ["- rev. 198…"]⟩,
  ⟨"14", "Magistra…", false, ["- rev. 197…"]⟩,
  ⟨"140", "Local Go…", false, ["Am. - SI…"]⟩,
  ⟨"141", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"142", "Medicine…", false, []⟩,
  ⟨"143", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"144", "Goods Ve…", true, ["- rev. 198…"]⟩,
  ⟨"145", "Dundrod …", true, ["- rev. 197…"]⟩,
  ⟨"146", "National…", false, ["Saved. -…"]⟩,
  ⟨"147", "Local", true, []⟩,
  ⟨"148", "Local", true, []⟩,
  ⟨"149", "Gas (App…", false, []⟩,
  ⟨"15", "Pension …", false, []⟩,
  ⟨"150", "Local Go…", false, []⟩,
  ⟨"151", "Water an…", false, []⟩,
  ⟨"152", "Transfer…", false, []⟩,
  ⟨"153", "Educatio…", false, []⟩,
  ⟨"154", "National…", true, ["- spent"]⟩,
  ⟨"155", "Building…", false, []⟩,
  ⟨"156", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"157", "Lands Tr…", true, ["- rev. 197…"]⟩,
  ⟨"158", "Water Ch…", false, []⟩,
  ⟨"159", "Local", true, []⟩,
  ⟨"16", "Adoption…", false, []⟩,
  ⟨"160", "Local", true, []⟩,
  ⟨"161", "Local", true, []⟩,
  ⟨"162", "Rate Reb…", false, []⟩,
  ⟨"163", "Rates (E…", true, ["- rev. SI …"]⟩,
  ⟨"164", "National…", true, ["- rev. 199…"]⟩,
  ⟨"165", "Local", true, []⟩,
  ⟨"166", "County C…", false, ["Am. - 19…"]⟩,
  ⟨"167", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"168", "Local Go…", true, ["- rev. 199…"]⟩,
  ⟨"169", "National…", true, ["- spent"]⟩,
  ⟨"17", "European…", false, []⟩,
  ⟨"170", "Diseases…", true, ["- rev. SI …"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .local, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .noClassifiedEnding, .local, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

