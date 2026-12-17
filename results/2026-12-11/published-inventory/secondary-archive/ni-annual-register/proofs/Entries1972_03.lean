import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "National…", true, ["- rev. 197…"]⟩,
  ⟨"208", "Workmen'…", true, ["- rev. 197…"]⟩,
  ⟨"209", "National…", true, ["- rev. 197…"]⟩,
  ⟨"21", "National…", false, ["Am.- 197…"]⟩,
  ⟨"210", "National…", true, ["- rev. 197…"]⟩,
  ⟨"211", "Institut…", true, ["- rev. 197…"]⟩,
  ⟨"212", "Housing …", false, []⟩,
  ⟨"213", "Health a…", false, []⟩,
  ⟨"214", "Industri…", false, []⟩,
  ⟨"215", "Wild Bir…", true, ["- rev. 197…"]⟩,
  ⟨"216", "Wild Bir…", true, ["- rev. 197…"]⟩,
  ⟨"217", "Health a…", false, []⟩,
  ⟨"218", "Explosiv…", true, ["- rev. 201…"]⟩,
  ⟨"219", "Local", true, []⟩,
  ⟨"22", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"220", "Building…", true, ["- rev. 198…"]⟩,
  ⟨"221", "National…", true, ["- spent"]⟩,
  ⟨"222", "National…", true, ["- spent"]⟩,
  ⟨"223", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"224", "Sugar Co…", true, ["- rev. 197…"]⟩,
  ⟨"225", "Social S…", false, []⟩,
  ⟨"226", "National…", true, ["- spent"]⟩,
  ⟨"227", "National…", true, ["- spent"]⟩,
  ⟨"228", "National…", true, ["- rev. 197…"]⟩,
  ⟨"229", "Fire Ser…", true, ["- rev. 197…"]⟩,
  ⟨"23", "Family I…", true, ["- rev. 197…"]⟩,
  ⟨"230", "Employme…", false, ["Am.- 197…"]⟩,
  ⟨"231", "Ulster C…", true, ["- spent"]⟩,
  ⟨"232", "No Detai…", true, []⟩,
  ⟨"233", "Retail B…", true, ["- rev. 197…"]⟩,
  ⟨"234", "Training…", true, ["- rev. 197…"]⟩,
  ⟨"235", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"236", "National…", true, ["- rev. 197…"]⟩,
  ⟨"237", "National…", true, ["- spent"]⟩,
  ⟨"238", "Carcase …", true, ["- rev. 197…"]⟩,
  ⟨"239", "Educatio…", false, []⟩,
  ⟨"24", "Importat…", true, ["- rev. 198…"]⟩,
  ⟨"240", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"241", "Welfare …", true, ["- rev. 197…"]⟩,
  ⟨"242", "Housing …", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

