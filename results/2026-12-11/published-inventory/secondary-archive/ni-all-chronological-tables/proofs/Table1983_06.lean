import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"383", "Medical …", true, ["- rev. 198…"]⟩,
  ⟨"384", "Bankrupt…", false, []⟩,
  ⟨"385", "One-Way …", false, []⟩,
  ⟨"386", "Prohibit…", false, []⟩,
  ⟨"387", "Social S…", false, ["Am. - 19…", "Mod. - 2…"]⟩,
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
  ⟨"422", "Local", true, []⟩,
  ⟨"423", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"424", "Northern…", false, []⟩,
  ⟨"425", "Chrysant…", true, ["- expired"]⟩,
  ⟨"426", "Prohibit…", false, []⟩,
  ⟨"427", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"428", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"429", "Home Pur…", false, []⟩,
  ⟨"43", "Petroleu…", false, ["Reg. 7 i…", "Reg. 7 a…", "Reg. 7 r…"]⟩,
  ⟨"430", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"431", "Statutor…", true, ["- rev. 198…"]⟩,
  ⟨"432", "Social S…", false, ["Am. - 19…", "Mod. - 2…", "Art. 2 a…", "Art. 11 …"]⟩
]
private def catalogueNumbers : List String := ["383", "384", "385", "386", "387", "388", "389", "39", "390", "391", "392", "4", "400", "401", "402", "405", "406", "407", "410", "411", "412", "415", "416", "417", "418", "419", "42", "420", "421", "423", "424", "425", "426", "427", "428", "429", "43", "430", "431", "432"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
