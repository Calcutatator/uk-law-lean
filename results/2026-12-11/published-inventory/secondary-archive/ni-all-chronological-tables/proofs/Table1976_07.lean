import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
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
  ⟨"56", "Insuranc…", true, ["- spent"]⟩,
  ⟨"57", "Foul Hoo…", true, ["- rev. 198…"]⟩,
  ⟨"58", "Medicine…", false, []⟩,
  ⟨"59", "River Ba…", false, ["- rev. 198…"]⟩,
  ⟨"6", "Administ…", true, ["- rev. 198…"]⟩,
  ⟨"60", "Mink (Im…", false, ["Reg. 7 a…"]⟩,
  ⟨"61", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"62", "Premium …", true, ["- spent"]⟩,
  ⟨"63", "Special …", true, ["- spent"]⟩,
  ⟨"64", "Subsidy …", false, []⟩,
  ⟨"65", "Charitie…", false, []⟩
]
private def catalogueNumbers : List String := ["395", "396", "397", "398", "399", "4", "40", "400", "401", "402", "403", "404", "405", "406", "407", "41", "42", "43", "45", "46", "47", "48", "49", "5", "50", "51", "52", "53", "54", "55", "56", "57", "59", "6", "60", "61", "62", "63", "64", "65"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
