import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Baking W…", true, ["- spent"]⟩,
  ⟨"136", "Electora…", true, ["- rev. 196…"]⟩,
  ⟨"137", "Readymad…", true, ["- rev. 194…"]⟩,
  ⟨"138", "Boot and…", true, ["- rev. 194…"]⟩,
  ⟨"139", "Disabled…", false, []⟩,
  ⟨"14", "Disabled…", true, ["- rev. 194…"]⟩,
  ⟨"140", "Disabled…", false, []⟩,
  ⟨"141", "Public H…", true, ["- spent"]⟩,
  ⟨"142", "Local", true, []⟩,
  ⟨"143", "Shirt Ma…", true, ["- rev. 194…"]⟩,
  ⟨"144", "Quarries…", true, ["- rev. 196…"]⟩,
  ⟨"145", "Rope Twi…", true, ["- spent"]⟩,
  ⟨"146", "Linen an…", true, ["- rev. 194…"]⟩,
  ⟨"147", "Local", true, []⟩,
  ⟨"148", "Governme…", true, ["- expired"]⟩,
  ⟨"149", "Scutch M…", true, ["- spent"]⟩,
  ⟨"15", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"150", "National…", true, ["- spent"]⟩,
  ⟨"151", "Local", true, []⟩,
  ⟨"152", "Local", true, []⟩,
  ⟨"153", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"154", "Public H…", true, ["- spent"]⟩,
  ⟨"155", "Housing …", true, ["- rev. 195…"]⟩,
  ⟨"156", "Housing …", true, ["- rev. 195…"]⟩,
  ⟨"157", "Wholesal…", true, ["- rev. 194…"]⟩,
  ⟨"158", "Control …", true, ["- rev. 194…"]⟩,
  ⟨"159", "General …", true, ["- rev. 194…"]⟩,
  ⟨"16", "Local", true, []⟩,
  ⟨"160", "Chromium…", true, ["- rev. 197…"]⟩,
  ⟨"161", "Summary …", false, ["Am. - 19…", "Appl. wi…"]⟩,
  ⟨"162", "Furnitur…", true, ["- rev. 194…"]⟩,
  ⟨"163", "Domestic…", true, ["- expired"]⟩,
  ⟨"164", "Wholesal…", true, ["- rev. 194…"]⟩,
  ⟨"165", "Control …", true, ["- rev. 194…"]⟩,
  ⟨"166", "National…", true, ["- spent"]⟩,
  ⟨"167", "Factorie…", true, ["- rev. 199…"]⟩,
  ⟨"168", "Local", true, []⟩,
  ⟨"169", "Aerated …", true, ["- rev. 194…"]⟩,
  ⟨"17", "Local", true, []⟩,
  ⟨"170", "Dressmak…", true, ["- rev. 194…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .local, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .local, .expired, .spent, .revocationRecorded, .spent, .local, .local, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .local, .revocationRecorded, .local, .revocationRecorded] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

