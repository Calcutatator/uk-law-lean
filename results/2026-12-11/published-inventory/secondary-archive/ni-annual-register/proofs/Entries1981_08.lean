import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"388", "Local", true, []⟩,
  ⟨"389", "Official…", false, ["- rev. wit…"]⟩,
  ⟨"39", "Local", true, []⟩,
  ⟨"390", "Local", true, []⟩,
  ⟨"391", "Ulster S…", false, []⟩,
  ⟨"392", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"393", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"394", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"395", "Medicine…", false, []⟩,
  ⟨"396", "Artifici…", true, ["- rev. 198…"]⟩,
  ⟨"397", "Roads (1…", false, []⟩,
  ⟨"398", "Child Be…", true, ["- rev. 198…"]⟩,
  ⟨"399", "Agricult…", false, []⟩,
  ⟨"4", "Artifici…", true, ["- rev. 200…"]⟩,
  ⟨"40", "Local", true, []⟩,
  ⟨"400", "Medicine…", false, []⟩,
  ⟨"401", "Statutor…", false, []⟩,
  ⟨"402", "Local", true, []⟩,
  ⟨"403", "Local", true, []⟩,
  ⟨"404", "Queen's …", false, []⟩,
  ⟨"405", "Medicine…", false, []⟩,
  ⟨"406", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"407", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"408", "Diseases…", false, []⟩,
  ⟨"409", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"41", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"410", "Local", true, []⟩,
  ⟨"411", "Linen an…", true, ["- rev. 198…"]⟩,
  ⟨"412", "Tubercul…", true, ["- rev. 199…"]⟩,
  ⟨"413", "Brucello…", true, ["- rev. 200…"]⟩,
  ⟨"414", "Communit…", true, ["- rev. 198…"]⟩,
  ⟨"415", "Angling …", true, ["- rev. 198…"]⟩,
  ⟨"416", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"417", "Restrict…", false, []⟩,
  ⟨"418", "Local", true, []⟩,
  ⟨"419", "Homes In…", true, ["- rev. 198…"]⟩,
  ⟨"42", "Rate Reb…", false, ["Subst. -…"]⟩,
  ⟨"420", "Local", true, []⟩,
  ⟨"421", "Medicine…", false, []⟩,
  ⟨"422", "Medicine…", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .revocationRecorded, .local, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .noClassifiedEnding, .noClassifiedEnding, .local, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .noClassifiedEnding, .local, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "387" "388" = .lt := by decide +kernel

