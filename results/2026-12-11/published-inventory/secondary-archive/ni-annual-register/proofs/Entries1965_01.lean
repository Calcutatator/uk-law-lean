import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"136", "Handicap…", true, ["- rev. 197…"]⟩,
  ⟨"137", "Local", true, []⟩,
  ⟨"138", "Lands Tr…", true, ["- rev. 197…"]⟩,
  ⟨"139", "Grammar …", true, ["- rev. 197…"]⟩,
  ⟨"14", "Companie…", true, ["- rev. 197…"]⟩,
  ⟨"140", "Pensions…", true, ["- rev. 197…"]⟩,
  ⟨"141", "Electora…", true, ["- spent"]⟩,
  ⟨"142", "Sugar Co…", true, ["- rev. 196…"]⟩,
  ⟨"143", "Joint Nu…", false, []⟩,
  ⟨"144", "Paper Bo…", true, ["- rev. 197…"]⟩,
  ⟨"145", "Local", true, []⟩,
  ⟨"146", "Nurses a…", false, []⟩,
  ⟨"147", "New Town…", false, []⟩,
  ⟨"148", "Local", true, []⟩,
  ⟨"149", "First-ai…", true, ["- rev. 198…"]⟩,
  ⟨"15", "Game Pre…", true, ["- expired"]⟩,
  ⟨"150", "First-ai…", true, ["- rev. 198…"]⟩,
  ⟨"151", "Local", true, []⟩,
  ⟨"152", "Local", true, []⟩,
  ⟨"153", "Local", true, []⟩,
  ⟨"154", "Local", true, []⟩,
  ⟨"155", "Motor Ve…", true, ["- spent"]⟩,
  ⟨"156", "Marketin…", false, ["- supersed…"]⟩,
  ⟨"157", "Game Pre…", true, ["- expired"]⟩,
  ⟨"158", "Game Pre…", true, ["- expired"]⟩,
  ⟨"159", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"16", "Goods Ve…", true, ["- rev. 196…"]⟩,
  ⟨"160", "External…", true, ["- rev. 197…"]⟩,
  ⟨"161", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"162", "Local", true, []⟩,
  ⟨"163", "Live Sto…", true, ["- rev. 196…"]⟩,
  ⟨"164", "Brush an…", true, ["- rev. 196…"]⟩,
  ⟨"165", "Local", true, []⟩,
  ⟨"166", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"167", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"168", "Boot and…", true, ["- rev. 196…"]⟩,
  ⟨"169", "Health S…", true, ["- spent"]⟩,
  ⟨"17", "Boot and…", true, ["- rev. 196…"]⟩,
  ⟨"170", "Training…", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .noClassifiedEnding, .noClassifiedEnding, .local, .revocationRecorded, .expired, .revocationRecorded, .local, .local, .local, .local, .spent, .noClassifiedEnding, .expired, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

