import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Local", true, []⟩,
  ⟨"208", "Local", true, []⟩,
  ⟨"209", "Local", true, []⟩,
  ⟨"21", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"210", "Hat, Cap…", false, []⟩,
  ⟨"211", "Sugar, C…", true, ["- rev. 197…"]⟩,
  ⟨"212", "Sugar, C…", true, ["- rev. 197…"]⟩,
  ⟨"213", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"214", "Industri…", false, []⟩,
  ⟨"215", "Local", true, []⟩,
  ⟨"216", "Local", true, []⟩,
  ⟨"217", "Local", true, []⟩,
  ⟨"218", "Brucello…", true, ["- rev. 197…"]⟩,
  ⟨"219", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"22", "Local", true, []⟩,
  ⟨"220", "Industri…", false, []⟩,
  ⟨"221", "Local", true, []⟩,
  ⟨"222", "Baking W…", true, ["- rev. 197…"]⟩,
  ⟨"223", "Resettle…", true, ["- rev. 197…"]⟩,
  ⟨"224", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"225", "Social S…", false, []⟩,
  ⟨"226", "Members'…", false, []⟩,
  ⟨"227", "Licensin…", false, []⟩,
  ⟨"228", "Poisons …", true, ["- spent"]⟩,
  ⟨"229", "Poisons …", true, ["- rev. 197…"]⟩,
  ⟨"23", "Child-Mi…", true, ["- rev. 197…"]⟩,
  ⟨"230", "Seed Pot…", true, ["- rev. 197…"]⟩,
  ⟨"231", "Police A…", false, []⟩,
  ⟨"232", "Police A…", true, ["- rev. 199…"]⟩,
  ⟨"233", "Planning…", false, []⟩,
  ⟨"234", "Industri…", false, []⟩,
  ⟨"235", "Governme…", false, []⟩,
  ⟨"236", "Milk and…", true, ["- rev. 197…"]⟩,
  ⟨"237", "Cattle I…", false, []⟩,
  ⟨"238", "Carcase …", true, ["- rev. 197…"]⟩,
  ⟨"239", "Industri…", false, []⟩,
  ⟨"24", "Local", true, []⟩,
  ⟨"240", "Industri…", false, []⟩,
  ⟨"241", "Industri…", false, []⟩,
  ⟨"242", "Dressmak…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .local, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .local, .local, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

