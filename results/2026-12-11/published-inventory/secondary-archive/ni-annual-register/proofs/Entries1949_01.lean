import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Factorie…", false, []⟩,
  ⟨"136", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"137", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"138", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"139", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"14", "Mental H…", true, ["- rev. 195…"]⟩,
  ⟨"140", "National…", true, ["- spent"]⟩,
  ⟨"141", "National…", true, ["- spent"]⟩,
  ⟨"142", "National…", true, ["- rev. 197…"]⟩,
  ⟨"143", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"144", "Acquisit…", true, ["- rev. 196…"]⟩,
  ⟨"145", "Public H…", true, ["- spent"]⟩,
  ⟨"146", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"147", "Civil Au…", true, ["- spent"]⟩,
  ⟨"148", "National…", true, ["- rev. 196…"]⟩,
  ⟨"149", "National…", true, ["- rev. 196…"]⟩,
  ⟨"15", "Factorie…", false, []⟩,
  ⟨"150", "Shirtmak…", true, ["- rev. 195…"]⟩,
  ⟨"151", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"152", "Magillig…", true, ["- rev. 196…"]⟩,
  ⟨"153", "Readymad…", true, ["- rev. 195…"]⟩,
  ⟨"154", "National…", true, ["- rev. 196…"]⟩,
  ⟨"155", "Superann…", false, ["Am.- 196…"]⟩,
  ⟨"156", "Superann…", false, []⟩,
  ⟨"157", "Wholesal…", true, ["- rev. 195…"]⟩,
  ⟨"158", "National…", true, ["- rev. 195…"]⟩,
  ⟨"159", "National…", true, ["- spent"]⟩,
  ⟨"16", "Local", true, []⟩,
  ⟨"160", "Aerated …", true, ["- rev. 197…"]⟩,
  ⟨"161", "National…", true, ["- rev. 196…"]⟩,
  ⟨"162", "National…", true, ["- rev. 196…"]⟩,
  ⟨"163", "Agricult…", true, ["- rev. 195…"]⟩,
  ⟨"164", "Local", true, []⟩,
  ⟨"165", "Local", true, []⟩,
  ⟨"166", "Safe Mil…", true, ["- spent"]⟩,
  ⟨"167", "Paper Bo…", true, ["- rev. 195…"]⟩,
  ⟨"168", "Aerated …", true, ["- rev. 195…"]⟩,
  ⟨"169", "Factorie…", false, []⟩,
  ⟨"17", "National…", true, ["- spent"]⟩,
  ⟨"170", "Paper Bo…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

