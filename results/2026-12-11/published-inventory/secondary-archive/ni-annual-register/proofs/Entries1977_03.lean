import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Coroners…", false, []⟩,
  ⟨"208", "Game Pre…", true, ["- expired"]⟩,
  ⟨"209", "Prohibit…", true, ["- rev. 197…"]⟩,
  ⟨"21", "Rates (R…", true, ["- expired"]⟩,
  ⟨"210", "Licence …", false, []⟩,
  ⟨"211", "Local", true, []⟩,
  ⟨"212", "River Br…", true, ["- expired"]⟩,
  ⟨"213", "Firemen'…", true, ["- invalid …"]⟩,
  ⟨"214", "Insuranc…", false, ["- rev. wit…"]⟩,
  ⟨"215", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"216", "Jurors (…", true, ["- rev. 197…"]⟩,
  ⟨"217", "Medicine…", false, []⟩,
  ⟨"218", "Medicine…", false, []⟩,
  ⟨"219", "Medicine…", false, []⟩,
  ⟨"22", "Local", true, []⟩,
  ⟨"220", "Medicine…", false, []⟩,
  ⟨"221", "Medicine…", false, []⟩,
  ⟨"222", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"223", "Medicine…", false, []⟩,
  ⟨"224", "Medicine…", false, ["- rev. wit…"]⟩,
  ⟨"225", "Medicine…", true, ["- spent"]⟩,
  ⟨"226", "Seed Pot…", true, ["- rev. 197…"]⟩,
  ⟨"227", "Local", true, []⟩,
  ⟨"228", "Agricult…", false, []⟩,
  ⟨"229", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"23", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"230", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"231", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"232", "Fodder P…", true, ["- rev. 199…"]⟩,
  ⟨"233", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"234", "Police (…", false, []⟩,
  ⟨"235", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"236", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"237", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"238", "Warble F…", false, []⟩,
  ⟨"239", "Angling …", true, ["- rev. 197…"]⟩,
  ⟨"24", "Forestry…", false, []⟩,
  ⟨"240", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"241", "Social S…", false, []⟩,
  ⟨"242", "Social S…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .expired, .revocationRecorded, .expired, .noClassifiedEnding, .local, .expired, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

