import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"136", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"137", "Rope, Tw…", true, ["- rev. 195…"]⟩,
  ⟨"138", "Game (He…", true, ["- rev. 195…"]⟩,
  ⟨"139", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"14", "National…", true, ["- spent"]⟩,
  ⟨"140", "Rate of …", true, ["- rev. 195…"]⟩,
  ⟨"141", "Bacon In…", true, ["- expired"]⟩,
  ⟨"142", "Herbage …", true, ["- spent"]⟩,
  ⟨"143", "Marketin…", true, ["- expired"]⟩,
  ⟨"144", "Ryegrass…", true, ["- spent"]⟩,
  ⟨"145", "Rate of …", true, ["- rev. 195…"]⟩,
  ⟨"146", "Local", true, []⟩,
  ⟨"147", "Acreage …", true, ["- spent"]⟩,
  ⟨"148", "Valuatio…", true, ["- rev. 196…"]⟩,
  ⟨"149", "Compulso…", true, ["- rev. 195…"]⟩,
  ⟨"15", "National…", true, ["- spent"]⟩,
  ⟨"150", "Game Pre…", true, ["- rev. 195…"]⟩,
  ⟨"151", "Primary …", true, ["- rev. 195…"]⟩,
  ⟨"152", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"153", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"154", "Institut…", true, ["- rev. 195…"]⟩,
  ⟨"155", "Training…", true, ["- rev. 195…"]⟩,
  ⟨"156", "Health S…", true, ["- rev. No.…"]⟩,
  ⟨"157", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"158", "Transpor…", true, ["- spent"]⟩,
  ⟨"159", "Agricult…", true, ["- expired"]⟩,
  ⟨"16", "O. amend…", true, ["- spent"]⟩,
  ⟨"160", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"161", "Summary …", false, []⟩,
  ⟨"162", "Bacon In…", true, ["- expired"]⟩,
  ⟨"163", "Supreme …", true, ["- expired"]⟩,
  ⟨"164", "National…", true, ["- rev. 196…"]⟩,
  ⟨"165", "Malone T…", true, ["- expired"]⟩,
  ⟨"166", "Milk Mar…", false, []⟩,
  ⟨"167", "Paper Bo…", true, ["- rev. 195…"]⟩,
  ⟨"168", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"169", "Slaughte…", false, ["Am. - 19…", "Reg. 8 s…", "Reg. 11 …", "Schs. 4,…"]⟩,
  ⟨"17", "Local", true, []⟩,
  ⟨"170", "Headage …", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .expired, .spent, .expired, .spent, .revocationRecorded, .local, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .spent, .revocationRecorded, .noClassifiedEnding, .expired, .expired, .revocationRecorded, .expired, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .spent] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

