import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"388", "Housing …", false, []⟩,
  ⟨"389", "Housing …", false, []⟩,
  ⟨"39", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"390", "Local", true, []⟩,
  ⟨"391", "Local", true, []⟩,
  ⟨"392", "Local", true, []⟩,
  ⟨"393", "Local", true, []⟩,
  ⟨"394", "Local", true, []⟩,
  ⟨"395", "Local", true, []⟩,
  ⟨"396", "Local", true, []⟩,
  ⟨"397", "Local", true, []⟩,
  ⟨"398", "Local", true, []⟩,
  ⟨"399", "Local", true, []⟩,
  ⟨"4", "Shirtmak…", true, ["- rev. 197…"]⟩,
  ⟨"40", "Civil Au…", true, ["- spent"]⟩,
  ⟨"400", "Local", true, []⟩,
  ⟨"401", "Pensions…", false, []⟩,
  ⟨"402", "Local", true, []⟩,
  ⟨"403", "Local", true, []⟩,
  ⟨"404", "Royal Ul…", false, []⟩,
  ⟨"405", "Ulster S…", false, []⟩,
  ⟨"406", "Increase…", false, ["Am.- 197…"]⟩,
  ⟨"407", "Royal Ul…", false, []⟩,
  ⟨"408", "Ulster S…", false, []⟩,
  ⟨"409", "Reductio…", true, ["- spent"]⟩,
  ⟨"41", "Diseases…", true, ["- rev. SI …"]⟩,
  ⟨"410", "General …", true, ["- spent"]⟩,
  ⟨"411", "Artifici…", true, ["- rev. 197…"]⟩,
  ⟨"42", "Scutch M…", false, []⟩,
  ⟨"43", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"44", "Royal Ul…", false, []⟩,
  ⟨"45", "Rainbow …", true, ["- rev. 197…"]⟩,
  ⟨"46", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"47", "Reductio…", true, ["- spent"]⟩,
  ⟨"48", "Civil Au…", true, ["- spent"]⟩,
  ⟨"49", "Poultry …", true, ["- rev. 198…"]⟩,
  ⟨"5", "Judgment…", true, ["- rev. 197…"]⟩,
  ⟨"50", "Eggs (Fe…", true, ["- rev. 197…"]⟩,
  ⟨"51", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"52", "Fertilis…", false, ["Am.- 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .local, .local, .local, .local, .local, .local, .local, .local, .local, .revocationRecorded, .spent, .local, .noClassifiedEnding, .local, .local, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "387" "388" = .lt := by decide +kernel

