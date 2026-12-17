import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Aldermen…", true, ["- rev. 194…"]⟩,
  ⟨"136", "Local", true, []⟩,
  ⟨"137", "Local", true, []⟩,
  ⟨"138", "Local", true, []⟩,
  ⟨"139", "Parliame…", true, ["- expired"]⟩,
  ⟨"14", "National…", true, ["- rev. 193…"]⟩,
  ⟨"140", "Black Sc…", true, ["- rev. 193…"]⟩,
  ⟨"141", "Local", true, []⟩,
  ⟨"142", "Local", true, []⟩,
  ⟨"143", "Local", true, []⟩,
  ⟨"144", "Local", true, []⟩,
  ⟨"145", "Local", true, []⟩,
  ⟨"146", "Local", true, []⟩,
  ⟨"147", "Local", true, []⟩,
  ⟨"148", "Housing:…", true, ["- expired"]⟩,
  ⟨"149", "Local", true, []⟩,
  ⟨"15", "National…", true, ["- rev. 193…"]⟩,
  ⟨"150", "Local", true, []⟩,
  ⟨"151", "Local", true, []⟩,
  ⟨"152", "Local", true, []⟩,
  ⟨"153", "Parliame…", true, ["- expired"]⟩,
  ⟨"154", "Registra…", true, ["- expired"]⟩,
  ⟨"155", "Local", true, []⟩,
  ⟨"156", "Local", true, []⟩,
  ⟨"157", "Local", true, []⟩,
  ⟨"158", "Local", true, []⟩,
  ⟨"159", "Local", true, []⟩,
  ⟨"16", "Diseases…", true, ["- rev. 192…"]⟩,
  ⟨"160", "Local", true, []⟩,
  ⟨"161", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"162", "Staffing…", true, ["- rev. 193…"]⟩,
  ⟨"163", "Educatio…", true, ["- rev. 193…"]⟩,
  ⟨"164", "Local", true, []⟩,
  ⟨"165", "Local", true, []⟩,
  ⟨"166", "Local", true, []⟩,
  ⟨"167", "Pharmacy…", true, ["- expired"]⟩,
  ⟨"168", "Local", true, []⟩,
  ⟨"169", "Local", true, []⟩,
  ⟨"17", "Evening …", true, ["- rev. 194…"]⟩,
  ⟨"170", "Census o…", true, ["- expired"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .local, .local, .local, .expired, .revocationRecorded, .revocationRecorded, .local, .local, .local, .local, .local, .local, .local, .expired, .local, .revocationRecorded, .local, .local, .local, .expired, .expired, .local, .local, .local, .local, .local, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .local, .expired, .local, .local, .revocationRecorded, .expired] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

