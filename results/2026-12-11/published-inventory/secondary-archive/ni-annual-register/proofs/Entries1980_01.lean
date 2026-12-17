import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"136", "Local", true, []⟩,
  ⟨"137", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"138", "Local", true, []⟩,
  ⟨"139", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"14", "European…", false, []⟩,
  ⟨"140", "Not prin…", true, []⟩,
  ⟨"141", "Local", true, []⟩,
  ⟨"142", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"143", "Shirtmak…", true, ["- rev. w.e…"]⟩,
  ⟨"144", "Social S…", false, []⟩,
  ⟨"145", "Ulster S…", false, ["Am. - 19…"]⟩,
  ⟨"146", "Industri…", false, []⟩,
  ⟨"147", "Local", true, []⟩,
  ⟨"148", "Not prin…", true, []⟩,
  ⟨"149", "Weights …", false, []⟩,
  ⟨"15", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"150", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"151", "Local", true, []⟩,
  ⟨"152", "Local", true, []⟩,
  ⟨"153", "Not prin…", true, []⟩,
  ⟨"154", "Police C…", true, ["- rev. 198…"]⟩,
  ⟨"155", "Police C…", false, []⟩,
  ⟨"156", "Royal Ul…", false, []⟩,
  ⟨"157", "Local", true, []⟩,
  ⟨"158", "Local", true, []⟩,
  ⟨"159", "Local", true, []⟩,
  ⟨"16", "Electora…", true, ["- rev. 198…"]⟩,
  ⟨"160", "Local", true, []⟩,
  ⟨"161", "Local", true, []⟩,
  ⟨"162", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"163", "Not prin…", true, []⟩,
  ⟨"164", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"165", "Bankrupt…", true, ["- spent"]⟩,
  ⟨"166", "Administ…", false, []⟩,
  ⟨"167", "Local", true, []⟩,
  ⟨"168", "Poultry …", true, ["- rev. 198…"]⟩,
  ⟨"169", "Superann…", true, ["- rev. 200…"]⟩,
  ⟨"17", "Local", true, []⟩,
  ⟨"170", "One-Way …", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .local, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .local, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .local, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .local, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .local, .local, .local, .revocationRecorded, .local, .local, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

