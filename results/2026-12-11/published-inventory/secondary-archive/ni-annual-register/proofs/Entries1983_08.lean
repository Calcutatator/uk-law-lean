import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"388", "Building…", false, []⟩,
  ⟨"389", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"39", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"390", "Bankrupt…", false, ["- rev. wit…"]⟩,
  ⟨"391", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"392", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"393", "Medicine…", false, []⟩,
  ⟨"394", "Medicine…", false, []⟩,
  ⟨"395", "Medicine…", false, []⟩,
  ⟨"396", "Medicine…", false, []⟩,
  ⟨"397", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"398", "Medicine…", false, []⟩,
  ⟨"399", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"4", "Child Be…", false, []⟩,
  ⟨"40", "Local", true, []⟩,
  ⟨"400", "Register…", false, ["- rev. wit…"]⟩,
  ⟨"401", "Companie…", false, []⟩,
  ⟨"402", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"403", "Local", true, []⟩,
  ⟨"404", "Local", true, []⟩,
  ⟨"405", "Smoke Co…", false, ["- rev. wit…"]⟩,
  ⟨"406", "Diseases…", false, ["Art. 2 r…"]⟩,
  ⟨"407", "Rules of…", false, []⟩,
  ⟨"408", "Local", true, []⟩,
  ⟨"409", "Local", true, []⟩,
  ⟨"41", "Local", true, []⟩,
  ⟨"410", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"411", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"412", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"413", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"414", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"415", "Eel Fish…", true, ["- rev. 198…"]⟩,
  ⟨"416", "Fisherie…", true, ["- rev. 198…"]⟩,
  ⟨"417", "Sea-Fish…", true, ["- rev. 200…"]⟩,
  ⟨"418", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"419", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"42", "Police C…", false, []⟩,
  ⟨"420", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"421", "Maintena…", false, ["- rev. wit…"]⟩,
  ⟨"422", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .local, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .local, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local] := by decide +kernel

example : compare "387" "388" = .lt := by decide +kernel

