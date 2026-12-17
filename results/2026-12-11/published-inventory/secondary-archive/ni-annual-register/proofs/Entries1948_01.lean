import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Motor Ve…", true, ["- expired"]⟩,
  ⟨"136", "Baking W…", false, []⟩,
  ⟨"137", "Laundry …", false, []⟩,
  ⟨"138", "Physical…", true, ["- rev. 196…"]⟩,
  ⟨"139", "Local", true, []⟩,
  ⟨"14", "Local", true, []⟩,
  ⟨"140", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"141", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"142", "Health S…", true, ["- spent"]⟩,
  ⟨"143", "Health S…", true, ["- spent"]⟩,
  ⟨"144", "Health S…", true, ["- spent"]⟩,
  ⟨"145", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"146", "Local Au…", true, ["- spent"]⟩,
  ⟨"147", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"148", "Paper Bo…", true, ["- rev. 195…"]⟩,
  ⟨"149", "Bee Pest…", true, ["- rev. 194…"]⟩,
  ⟨"15", "Brush an…", true, ["- rev. 196…"]⟩,
  ⟨"150", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"151", "Factorie…", false, []⟩,
  ⟨"152", "Public S…", true, ["- rev. 195…"]⟩,
  ⟨"153", "Utility …", true, ["- spent"]⟩,
  ⟨"154", "Motor Ve…", true, ["- rev. 195…"]⟩,
  ⟨"155", "Local", true, []⟩,
  ⟨"156", "Health S…", true, ["- spent"]⟩,
  ⟨"157", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"158", "Intoxica…", true, ["- expired"]⟩,
  ⟨"159", "Health S…", true, ["- spent"]⟩,
  ⟨"16", "Brush an…", true, ["- rev. 195…"]⟩,
  ⟨"160", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"161", "Health S…", false, ["- rev. wit…"]⟩,
  ⟨"162", "National…", true, ["- spent"]⟩,
  ⟨"163", "National…", true, ["- spent"]⟩,
  ⟨"164", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"165", "Catering…", true, ["- rev. 196…"]⟩,
  ⟨"166", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"167", "Public H…", true, ["- spent"]⟩,
  ⟨"168", "Public H…", true, ["- spent"]⟩,
  ⟨"169", "Health S…", true, ["- spent"]⟩,
  ⟨"17", "Increase…", true, ["- rev. 195…"]⟩,
  ⟨"170", "Health S…", true, ["- rev. 194…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.expired, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .local, .spent, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

