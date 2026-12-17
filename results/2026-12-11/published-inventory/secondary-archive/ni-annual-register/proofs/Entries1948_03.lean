import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "National…", true, ["- spent"]⟩,
  ⟨"208", "National…", true, ["- rev. 197…"]⟩,
  ⟨"209", "National…", true, ["- rev. 194…"]⟩,
  ⟨"21", "Public H…", true, ["- spent"]⟩,
  ⟨"210", "National…", true, ["- rev. 197…"]⟩,
  ⟨"211", "Local", true, []⟩,
  ⟨"212", "National…", true, ["- rev. 196…"]⟩,
  ⟨"213", "National…", true, ["- rev. 196…"]⟩,
  ⟨"214", "National…", true, ["- rev. 195…"]⟩,
  ⟨"215", "National…", true, ["- spent"]⟩,
  ⟨"216", "Civil En…", true, ["- rev. 194…"]⟩,
  ⟨"217", "National…", true, ["- rev. 196…"]⟩,
  ⟨"218", "National…", true, ["- expired"]⟩,
  ⟨"219", "National…", true, ["- rev. 194…"]⟩,
  ⟨"22", "Building…", true, ["- rev. 196…"]⟩,
  ⟨"220", "National…", true, ["- rev. 196…"]⟩,
  ⟨"221", "National…", false, ["Am.- 195…"]⟩,
  ⟨"222", "National…", true, ["- rev. 197…"]⟩,
  ⟨"223", "Training…", true, ["- rev. 195…"]⟩,
  ⟨"224", "Shirtmak…", true, ["- rev. 195…"]⟩,
  ⟨"225", "Control …", true, ["- spent"]⟩,
  ⟨"226", "Societie…", true, ["- spent"]⟩,
  ⟨"227", "Strabane…", true, ["- spent"]⟩,
  ⟨"228", "National…", true, ["- spent"]⟩,
  ⟨"229", "National…", true, ["- expired"]⟩,
  ⟨"23", "Trade Un…", false, ["- rev. wit…"]⟩,
  ⟨"230", "National…", false, []⟩,
  ⟨"231", "National…", false, ["- rev. 197…"]⟩,
  ⟨"232", "Sea-Fish…", false, ["- rev. 195…"]⟩,
  ⟨"233", "National…", false, ["- rev. 195…"]⟩,
  ⟨"234", "National…", false, ["Am.- 195…"]⟩,
  ⟨"235", "National…", true, ["- rev. 197…"]⟩,
  ⟨"236", "National…", true, ["- rev. 196…"]⟩,
  ⟨"237", "National…", true, ["- spent"]⟩,
  ⟨"238", "National…", true, ["- rev. 195…"]⟩,
  ⟨"239", "National…", true, ["- spent"]⟩,
  ⟨"24", "Local Ed…", true, ["- rev. 196…"]⟩,
  ⟨"240", "Readymad…", true, ["- rev. 195…"]⟩,
  ⟨"241", "Paper Bo…", true, ["- spent"]⟩,
  ⟨"242", "Electora…", true, ["- rev. 195…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .expired, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

