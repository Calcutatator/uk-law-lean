import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"136", "Governme…", true, ["- spent"]⟩,
  ⟨"137", "Northern…", true, ["- spent"]⟩,
  ⟨"138", "Petty Se…", true, ["- rev. 195…"]⟩,
  ⟨"139", "National…", true, ["- spent"]⟩,
  ⟨"14", "Health S…", true, ["- spent"]⟩,
  ⟨"140", "Training…", true, ["- expired"]⟩,
  ⟨"141", "Local", true, []⟩,
  ⟨"142", "Poisons …", true, ["- rev. 195…"]⟩,
  ⟨"143", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"144", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"145", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"146", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"147", "Mental H…", true, ["- spent"]⟩,
  ⟨"148", "Mental H…", true, ["- spent"]⟩,
  ⟨"149", "Laundry …", true, ["- rev. 197…"]⟩,
  ⟨"15", "Brush an…", true, ["- rev. 197…"]⟩,
  ⟨"150", "Poultry …", true, ["- spent"]⟩,
  ⟨"151", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"152", "Poultry …", true, ["- rev. 197…"]⟩,
  ⟨"153", "NI 33/4 …", true, ["- rev. 195…"]⟩,
  ⟨"154", "Examinat…", true, ["- rev. 197…"]⟩,
  ⟨"155", "National…", true, ["- rev. 187…"]⟩,
  ⟨"156", "Diseases…", true, ["- rev. 195…"]⟩,
  ⟨"157", "Local", true, []⟩,
  ⟨"158", "Local", true, []⟩,
  ⟨"159", "Local", true, []⟩,
  ⟨"16", "Nurses A…", true, ["- spent"]⟩,
  ⟨"160", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"161", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"162", "Scutch M…", true, ["- spent"]⟩,
  ⟨"163", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"164", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"165", "Audit - …", true, ["- rev. 195…"]⟩,
  ⟨"166", "Health S…", true, ["- spent"]⟩,
  ⟨"167", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"168", "Probatio…", false, []⟩,
  ⟨"169", "Fire Ser…", true, ["- rev. 196…"]⟩,
  ⟨"17", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"170", "Fire Ser…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.expired, .spent, .spent, .revocationRecorded, .spent, .spent, .expired, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .local, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

