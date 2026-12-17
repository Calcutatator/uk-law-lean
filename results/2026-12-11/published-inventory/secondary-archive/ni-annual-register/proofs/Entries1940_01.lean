import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Local", true, []⟩,
  ⟨"136", "Local", true, []⟩,
  ⟨"137", "Local", true, []⟩,
  ⟨"138", "Local", true, []⟩,
  ⟨"139", "Public S…", true, ["- rev. 194…"]⟩,
  ⟨"14", "Pigs Mar…", false, []⟩,
  ⟨"140", "Conserva…", true, ["- expired"]⟩,
  ⟨"141", "Local", true, []⟩,
  ⟨"142", "Local", true, []⟩,
  ⟨"143", "Pig Indu…", true, ["- spent"]⟩,
  ⟨"144", "Pig Indu…", true, ["- spent"]⟩,
  ⟨"145", "Emergenc…", true, ["- rev. 194…"]⟩,
  ⟨"146", "Black Sc…", true, ["- rev. 195…"]⟩,
  ⟨"147", "Agricult…", false, []⟩,
  ⟨"148", "Unemploy…", true, ["- rev. 194…"]⟩,
  ⟨"149", "Local", true, []⟩,
  ⟨"15", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"150", "Certific…", true, ["- spent"]⟩,
  ⟨"151", "Protecti…", true, ["- spent"]⟩,
  ⟨"152", "Building…", true, ["- rev. 194…"]⟩,
  ⟨"153", "Local", true, []⟩,
  ⟨"154", "Local", true, []⟩,
  ⟨"155", "Public S…", true, ["- rev. 194…"]⟩,
  ⟨"156", "Local", true, []⟩,
  ⟨"157", "Civil De…", true, ["- susp. by…"]⟩,
  ⟨"158", "Public S…", true, ["- rev. 194…"]⟩,
  ⟨"159", "Local", true, []⟩,
  ⟨"16", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"160", "Local", true, []⟩,
  ⟨"161", "Factorie…", true, ["- expired"]⟩,
  ⟨"162", "Local", true, []⟩,
  ⟨"163", "Local", true, []⟩,
  ⟨"164", "Civil De…", true, ["- susp. by…"]⟩,
  ⟨"165", "Air-Raid…", true, ["- spent"]⟩,
  ⟨"166", "Unemploy…", true, ["- spent"]⟩,
  ⟨"167", "Contribu…", true, ["- spent"]⟩,
  ⟨"168", "Air Raid…", true, ["- spent"]⟩,
  ⟨"169", "Unemploy…", true, ["- spent"]⟩,
  ⟨"17", "Butter a…", true, ["- spent"]⟩,
  ⟨"170", "Markethi…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .local, .local, .local, .revocationRecorded, .noClassifiedEnding, .expired, .local, .local, .spent, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .spent, .spent, .revocationRecorded, .local, .local, .revocationRecorded, .local, .italicWithoutClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .local, .expired, .local, .local, .italicWithoutClassifiedEnding, .spent, .spent, .spent, .spent, .spent, .spent, .spent] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

