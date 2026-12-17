import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"389", "Local", true, []⟩,
  ⟨"39", "Administ…", true, ["- spent"]⟩,
  ⟨"390", "Medicine…", true, ["- rev. 197…"]⟩,
  ⟨"391", "Industri…", false, []⟩,
  ⟨"392", "Judgemen…", true, ["- rev. 197…"]⟩,
  ⟨"393", "Pig Reco…", true, ["- rev. 198…"]⟩,
  ⟨"394", "Live Sto…", true, ["- spent"]⟩,
  ⟨"395", "Live Sto…", true, ["- spent"]⟩,
  ⟨"396", "Cattle (…", true, ["- spent"]⟩,
  ⟨"397", "County C…", false, []⟩,
  ⟨"398", "County C…", false, []⟩,
  ⟨"399", "Students…", true, ["- rev. 197…"]⟩,
  ⟨"4", "Child In…", false, []⟩,
  ⟨"40", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"400", "Waste Fo…", true, ["- rev. 200…"]⟩,
  ⟨"401", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"402", "Royal Ul…", false, []⟩,
  ⟨"403", "Police C…", false, []⟩,
  ⟨"404", "Ulster S…", false, []⟩,
  ⟨"405", "Royal Ul…", false, []⟩,
  ⟨"406", "Ulster S…", false, []⟩,
  ⟨"407", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"408", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"41", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"42", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"43", "Lands Tr…", false, []⟩,
  ⟨"44", "Local", true, []⟩,
  ⟨"45", "Road Tra…", true, ["- rev. 199…"]⟩,
  ⟨"46", "Health S…", false, ["Reg. 22 …", "Regs. 13…", "Sch. am-…"]⟩,
  ⟨"47", "Payments…", true, ["- rev. 198…"]⟩,
  ⟨"48", "Diseases…", true, ["- spent"]⟩,
  ⟨"49", "Price Ma…", true, ["- rev. 197…"]⟩,
  ⟨"5", "Occupati…", true, ["- rev. 198…"]⟩,
  ⟨"50", "Educatio…", true, ["- spent"]⟩,
  ⟨"51", "Explosiv…", true, ["- rev. 201…"]⟩,
  ⟨"52", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"53", "Prison (…", true, ["- rev. 198…"]⟩,
  ⟨"54", "Rate Reb…", true, ["- rev. 198…"]⟩,
  ⟨"55", "Rates (R…", true, ["- rev. 200…"]⟩,
  ⟨"56", "Insuranc…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent] := by decide +kernel

example : compare "388" "389" = .lt := by decide +kernel

