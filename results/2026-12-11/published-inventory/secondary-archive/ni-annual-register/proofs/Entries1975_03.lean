import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Jurors (…", true, ["- rev. 197…"]⟩,
  ⟨"208", "Legal Ad…", false, []⟩,
  ⟨"209", "Legal Ad…", false, []⟩,
  ⟨"21", "Housing …", false, ["Am. - 19…"]⟩,
  ⟨"210", "Legal Ai…", false, []⟩,
  ⟨"211", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"212", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"213", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"214", "Coroners…", false, []⟩,
  ⟨"215", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"216", "Water (T…", true, ["- rev. 197…"]⟩,
  ⟨"217", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"218", "Family A…", false, []⟩,
  ⟨"219", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"22", "Juries (…", true, ["- rev. 197…"]⟩,
  ⟨"220", "Pigs (Fe…", false, []⟩,
  ⟨"221", "Workmen'…", true, ["- rev. 197…"]⟩,
  ⟨"222", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"223", "Coroners…", false, ["Am. - 19…"]⟩,
  ⟨"224", "Water (T…", true, ["- rev. 197…"]⟩,
  ⟨"225", "Seeds (F…", true, ["- rev. 197…"]⟩,
  ⟨"226", "Pensions…", false, []⟩,
  ⟨"227", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"228", "Factorie…", true, ["- rev. 199…"]⟩,
  ⟨"229", "Employer…", false, []⟩,
  ⟨"23", "Compensa…", true, ["- spent"]⟩,
  ⟨"230", "Employer…", true, ["- rev. 199…"]⟩,
  ⟨"231", "Employer…", false, ["- rev. wit…"]⟩,
  ⟨"232", "Water (T…", true, ["- rev. 197…"]⟩,
  ⟨"233", "Water (T…", true, ["- rev. 197…"]⟩,
  ⟨"234", "Local", true, []⟩,
  ⟨"235", "Preventi…", true, ["- rev. 197…"]⟩,
  ⟨"236", "Institut…", true, ["- spent"]⟩,
  ⟨"237", "Local", true, []⟩,
  ⟨"238", "Local", true, []⟩,
  ⟨"239", "Local", true, []⟩,
  ⟨"24", "Joint Co…", false, []⟩,
  ⟨"240", "Local", true, []⟩,
  ⟨"241", "Planning…", true, ["- rev. 198…"]⟩,
  ⟨"242", "Herring …", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .spent, .local, .local, .local, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

