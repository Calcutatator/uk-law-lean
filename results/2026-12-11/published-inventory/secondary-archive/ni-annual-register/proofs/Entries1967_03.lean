import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"208", "Cattle (…", true, ["- rev. 196…"]⟩,
  ⟨"209", "Artifici…", true, ["- rev. 196…"]⟩,
  ⟨"21", "Local", true, []⟩,
  ⟨"210", "Poultry …", true, ["- rev. 197…"]⟩,
  ⟨"211", "Herbage …", true, ["- spent"]⟩,
  ⟨"212", "Boot and…", true, ["- rev. 196…"]⟩,
  ⟨"213", "Boot and…", true, ["- rev. 197…"]⟩,
  ⟨"214", "Marketin…", true, ["- rev. 198…"]⟩,
  ⟨"215", "Breathin…", true, ["- rev. 199…"]⟩,
  ⟨"216", "Weights …", true, ["- rev. 196…"]⟩,
  ⟨"217", "Weights …", false, []⟩,
  ⟨"218", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"219", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"22", "Local", true, []⟩,
  ⟨"220", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"221", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"222", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"223", "National…", true, ["- rev. 197…"]⟩,
  ⟨"224", "Public S…", true, ["- rev. 199…"]⟩,
  ⟨"225", "Factorie…", true, ["- rev. 199…"]⟩,
  ⟨"226", "Family A…", true, ["- spent"]⟩,
  ⟨"227", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"228", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"229", "Measurin…", true, ["- rev. 198…"]⟩,
  ⟨"23", "Local", true, []⟩,
  ⟨"230", "Measurin…", true, ["- rev. 198…"]⟩,
  ⟨"231", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"232", "New Town…", false, []⟩,
  ⟨"233", "Pigs Mar…", true, ["- spent"]⟩,
  ⟨"234", "National…", true, ["- spent"]⟩,
  ⟨"235", "National…", true, ["- spent"]⟩,
  ⟨"236", "Industri…", false, []⟩,
  ⟨"237", "No Detai…", true, []⟩,
  ⟨"238", "Weights …", true, ["- rev. 199…"]⟩,
  ⟨"239", "National…", true, ["- rev. 197…"]⟩,
  ⟨"24", "Local", true, []⟩,
  ⟨"240", "Local", true, []⟩,
  ⟨"241", "Eel Fish…", true, ["- rev. 197…"]⟩,
  ⟨"242", "Health S…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .spent, .spent, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

