import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Social S…", false, []⟩,
  ⟨"208", "River Er…", false, []⟩,
  ⟨"209", "Universa…", false, []⟩,
  ⟨"21", "Rates (C…", true, ["- rev. 202…"]⟩,
  ⟨"210", "Industri…", false, []⟩,
  ⟨"211", "NI Polic…", false, []⟩,
  ⟨"212", "Police R…", false, []⟩,
  ⟨"213", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"214", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"215", "Social S…", false, []⟩,
  ⟨"216", "Health P…", false, []⟩,
  ⟨"217", "Health P…", false, []⟩,
  ⟨"218", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"219", "Health P…", false, []⟩,
  ⟨"22", "Parking …", false, []⟩,
  ⟨"220", "Health P…", false, []⟩,
  ⟨"221", "Misuse o…", false, []⟩,
  ⟨"222", "Misuse o…", true, ["- rev. 202…"]⟩,
  ⟨"223", "Withdraw…", true, []⟩,
  ⟨"224", "Health P…", false, []⟩,
  ⟨"225", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"226", "Urban Cl…", false, []⟩,
  ⟨"227", "Urban Cl…", false, []⟩,
  ⟨"228", "Parking …", false, []⟩,
  ⟨"229", "Road Rac…", true, []⟩,
  ⟨"23", "Parking …", false, []⟩,
  ⟨"230", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"231", "Misuse o…", false, []⟩,
  ⟨"232", "Lotterie…", false, []⟩,
  ⟨"233", "Health P…", false, []⟩,
  ⟨"234", "Pension …", false, []⟩,
  ⟨"235", "Prohibit…", false, []⟩,
  ⟨"236", "Road Rac…", true, []⟩,
  ⟨"237", "Road Rac…", true, []⟩,
  ⟨"238", "Road Rac…", true, []⟩,
  ⟨"239", "Welfare …", false, []⟩,
  ⟨"24", "Rates (C…", false, []⟩,
  ⟨"240", "Pensions…", false, []⟩,
  ⟨"241", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"242", "Private …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

