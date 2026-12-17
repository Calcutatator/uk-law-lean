import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Training…", true, ["- expired"]⟩,
  ⟨"136", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"137", "National…", true, ["- spent"]⟩,
  ⟨"138", "Trade Sc…", true, ["- rev. 195…"]⟩,
  ⟨"139", "National…", true, ["- rev. 196…"]⟩,
  ⟨"14", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"140", "National…", true, ["- spent"]⟩,
  ⟨"141", "National…", true, ["- rev. 196…"]⟩,
  ⟨"142", "Housing …", true, ["- rev. 195…"]⟩,
  ⟨"143", "Housing …", true, ["- rev. 195…"]⟩,
  ⟨"144", "Handicap…", true, ["- rev. 195…"]⟩,
  ⟨"145", "Registra…", true, ["- rev. 197…"]⟩,
  ⟨"146", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"147", "National…", true, ["- rev. 196…"]⟩,
  ⟨"148", "Family A…", true, ["- spent"]⟩,
  ⟨"149", "Local", true, []⟩,
  ⟨"15", "Factorie…", false, []⟩,
  ⟨"150", "Preventi…", false, []⟩,
  ⟨"151", "Lough Er…", true, ["- rev. 195…"]⟩,
  ⟨"152", "Dressmak…", true, ["- rev. 195…"]⟩,
  ⟨"153", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"154", "Foot-and…", true, ["- spent"]⟩,
  ⟨"155", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"156", "Housing …", true, ["- rev. 195…"]⟩,
  ⟨"157", "Ulster S…", false, []⟩,
  ⟨"158", "Paper Bo…", true, ["- rev. 195…"]⟩,
  ⟨"159", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"16", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"160", "Local Go…", true, ["- rev. 195…"]⟩,
  ⟨"161", "Local", true, []⟩,
  ⟨"162", "Flax (Ge…", true, ["- rev. 195…"]⟩,
  ⟨"163", "Superann…", true, ["- rev. 197…"]⟩,
  ⟨"164", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"165", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"166", "Non-Cont…", true, ["- rev. 196…"]⟩,
  ⟨"167", "Salaries…", true, ["- spent"]⟩,
  ⟨"168", "Foot-and…", true, ["- spent"]⟩,
  ⟨"169", "Governme…", true, ["- spent"]⟩,
  ⟨"17", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"170", "Northern…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.expired, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .spent] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

