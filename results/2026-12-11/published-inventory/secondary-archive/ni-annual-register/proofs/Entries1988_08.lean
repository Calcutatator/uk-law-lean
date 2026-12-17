import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"388", "Control …", false, ["- rev. wit…"]⟩,
  ⟨"389", "Prohibit…", true, []⟩,
  ⟨"39", "AIDS (Co…", false, []⟩,
  ⟨"390", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"391", "Ulster S…", false, []⟩,
  ⟨"392", "Royal Ul…", false, []⟩,
  ⟨"393", "Social F…", true, ["- rev. 199…"]⟩,
  ⟨"394", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"395", "General …", true, ["- rev. 199…"]⟩,
  ⟨"396", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"397", "Antrim R…", false, []⟩,
  ⟨"398", "Ballysil…", false, []⟩,
  ⟨"399", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"4", "Planning…", false, []⟩,
  ⟨"40", "Milk Mar…", false, []⟩,
  ⟨"400", "Payments…", true, ["- rev. 198…"]⟩,
  ⟨"401", "Cubic Me…", false, []⟩,
  ⟨"402", "Employme…", true, ["- rev. 199…"]⟩,
  ⟨"403", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"404", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"405", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"406", "Medway S…", false, []⟩,
  ⟨"407", "Skegonei…", false, []⟩,
  ⟨"408", "Weights …", false, ["Art. 2 a…", "Art. 4 a…", "Art. 5 a…"]⟩,
  ⟨"409", "Farm Div…", false, []⟩,
  ⟨"41", "Further …", true, ["- rev. 198…"]⟩,
  ⟨"410", "Land Reg…", true, ["- rev. 199…"]⟩,
  ⟨"411", "Attendan…", false, []⟩,
  ⟨"412", "Agricult…", false, []⟩,
  ⟨"413", "Agricult…", false, []⟩,
  ⟨"414", "European…", false, []⟩,
  ⟨"415", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"416", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"417", "Legal Ai…", false, []⟩,
  ⟨"418", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"419", "County C…", false, ["- rev. wit…"]⟩,
  ⟨"42", "Northern…", false, []⟩,
  ⟨"420", "Importat…", true, ["- rev. 199…"]⟩,
  ⟨"421", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"422", "Bovine S…", true, ["- rev. 199…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "387" "388" = .lt := by decide +kernel

