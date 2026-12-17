import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Poisons …", false, []⟩,
  ⟨"208", "Distilla…", false, []⟩,
  ⟨"209", "Route A2…", false, []⟩,
  ⟨"21", "One-Way …", true, ["- rev. 201…"]⟩,
  ⟨"210", "Abbeytow…", false, []⟩,
  ⟨"211", "Route A3…", false, []⟩,
  ⟨"212", "Industri…", false, []⟩,
  ⟨"213", "Pneumoco…", false, []⟩,
  ⟨"214", "Bovine S…", true, ["- rev. 199…"]⟩,
  ⟨"215", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"216", "Quarries…", true, ["- rev. 200…"]⟩,
  ⟨"217", "Births, …", true, ["- rev. 199…"]⟩,
  ⟨"218", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"219", "Matrimon…", true, ["- rev. 199…"]⟩,
  ⟨"22", "Route U1…", false, []⟩,
  ⟨"220", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"221", "County C…", true, ["- rev. 199…"]⟩,
  ⟨"222", "One-Way …", false, []⟩,
  ⟨"223", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"224", "One-Way …", false, []⟩,
  ⟨"225", "Blood Te…", false, []⟩,
  ⟨"226", "Foyle Ar…", true, ["- rev. 199…"]⟩,
  ⟨"227", "Motor Ve…", false, []⟩,
  ⟨"228", "Road Rac…", true, []⟩,
  ⟨"229", "Road Rac…", true, []⟩,
  ⟨"23", "Greenvil…", false, []⟩,
  ⟨"230", "Steen's …", false, []⟩,
  ⟨"231", "Syringa …", false, []⟩,
  ⟨"232", "General …", true, ["- rev. 199…"]⟩,
  ⟨"233", "Curricul…", false, ["Rev. in …", "Art. 10 …"]⟩,
  ⟨"234", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"235", "Fertilis…", true, ["- rev. 199…"]⟩,
  ⟨"236", "Income S…", false, []⟩,
  ⟨"237", "Fire Ser…", true, ["- rev. 200…"]⟩,
  ⟨"238", "Burial G…", false, ["Sch. 2 a…"]⟩,
  ⟨"239", "Trade Un…", false, ["Art. 2 a…", "Art. 3 a…"]⟩,
  ⟨"24", "Coolbeg …", false, []⟩,
  ⟨"240", "Funds fo…", false, []⟩,
  ⟨"241", "Trade Un…", true, ["- rev. 201…"]⟩,
  ⟨"242", "Optical …", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

