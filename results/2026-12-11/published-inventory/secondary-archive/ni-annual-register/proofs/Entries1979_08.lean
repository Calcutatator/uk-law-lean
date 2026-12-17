import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"388", "Prohibit…", true, ["- expired"]⟩,
  ⟨"389", "Road Veh…", true, ["- rev. 199…"]⟩,
  ⟨"39", "Local", true, []⟩,
  ⟨"390", "Not prin…", true, []⟩,
  ⟨"391", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"392", "Social S…", false, []⟩,
  ⟨"393", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"394", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"395", "Importat…", true, ["- rev. 198…"]⟩,
  ⟨"396", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"397", "Pensions…", true, ["- rev. 198…"]⟩,
  ⟨"398", "Local", true, []⟩,
  ⟨"399", "Pensions…", false, []⟩,
  ⟨"4", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"40", "Local", true, []⟩,
  ⟨"400", "Roads (R…", true, ["- rev. 198…"]⟩,
  ⟨"401", "European…", true, ["- rev. 198…"]⟩,
  ⟨"402", "Fisherie…", true, ["- rev. 198…"]⟩,
  ⟨"403", "Local", true, []⟩,
  ⟨"404", "Prohibit…", false, []⟩,
  ⟨"405", "Price Ma…", true, ["- rev. 200…"]⟩,
  ⟨"406", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"407", "Lead in …", true, ["- rev. 200…"]⟩,
  ⟨"408", "Price Ma…", true, ["- rev. 199…"]⟩,
  ⟨"409", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"41", "Pigs (Ca…", true, ["- rev. 198…"]⟩,
  ⟨"410", "Price Ma…", true, ["- rev. 199…"]⟩,
  ⟨"411", "Royal Ul…", false, []⟩,
  ⟨"412", "Ulster S…", false, []⟩,
  ⟨"413", "Linen an…", true, ["- rev. 198…"]⟩,
  ⟨"414", "Price Ma…", true, ["- rev. 199…"]⟩,
  ⟨"415", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"416", "Fishing …", false, ["- rev. wit…"]⟩,
  ⟨"417", "Eel Fish…", true, ["- rev. 198…"]⟩,
  ⟨"418", "Marketin…", false, []⟩,
  ⟨"419", "Cereal S…", true, ["- rev. 199…"]⟩,
  ⟨"42", "Pigs (Fe…", true, ["- spent"]⟩,
  ⟨"420", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"421", "Weight a…", true, ["- rev. 199…"]⟩,
  ⟨"422", "Weight a…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.expired, .revocationRecorded, .local, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "387" "388" = .lt := by decide +kernel

