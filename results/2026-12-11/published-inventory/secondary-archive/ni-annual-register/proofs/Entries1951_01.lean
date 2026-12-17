import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Voluntar…", true, ["- rev. 195…"]⟩,
  ⟨"136", "Workmen'…", true, ["- supersed…"]⟩,
  ⟨"137", "National…", true, ["- rev. 195…"]⟩,
  ⟨"138", "Wild Bir…", true, ["- expired"]⟩,
  ⟨"139", "Wild Bir…", true, ["- expired"]⟩,
  ⟨"14", "Aerated …", true, ["- rev. 195…"]⟩,
  ⟨"140", "Wild Bir…", true, ["- rev. 196…"]⟩,
  ⟨"141", "Wild Bir…", true, ["- rev. 196…"]⟩,
  ⟨"142", "Training…", true, ["- expired"]⟩,
  ⟨"143", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"144", "Registra…", false, []⟩,
  ⟨"145", "Local", true, []⟩,
  ⟨"146", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"147", "Local", true, []⟩,
  ⟨"148", "Local", true, []⟩,
  ⟨"149", "General …", true, ["- rev. 195…"]⟩,
  ⟨"15", "Superann…", true, ["- spent"]⟩,
  ⟨"150", "National…", true, ["- rev. 195…"]⟩,
  ⟨"151", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"152", "Londonde…", true, ["- spent"]⟩,
  ⟨"153", "Transpor…", true, ["- spent"]⟩,
  ⟨"154", "National…", true, ["- spent"]⟩,
  ⟨"155", "National…", true, ["- spent"]⟩,
  ⟨"156", "Welfare …", true, ["- rev. 195…"]⟩,
  ⟨"157", "National…", true, ["- rev. 196…"]⟩,
  ⟨"158", "Coal Sup…", true, ["- rev. 195…"]⟩,
  ⟨"159", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"16", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"160", "Public B…", true, ["- spent"]⟩,
  ⟨"161", "National…", true, ["- rev. 195…"]⟩,
  ⟨"162", "Ministri…", false, []⟩,
  ⟨"163", "Dangerou…", true, ["- spent"]⟩,
  ⟨"164", "Road Veh…", false, []⟩,
  ⟨"165", "Local", true, []⟩,
  ⟨"166", "Local", true, []⟩,
  ⟨"167", "Local", true, []⟩,
  ⟨"168", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"169", "Employme…", true, ["- rev. 196…"]⟩,
  ⟨"17", "Boot and…", true, ["- rev. 196…"]⟩,
  ⟨"170", "Audit: E…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .expired, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .local, .local, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .local, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

