import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"340", "National…", true, ["- rev. 194…"]⟩,
  ⟨"341", "Electric…", false, []⟩,
  ⟨"342", "Electric…", true, ["- spent"]⟩,
  ⟨"343", "Motor Ca…", true, ["- rev. 195…"]⟩,
  ⟨"344", "National…", true, ["- rev. 195…"]⟩,
  ⟨"345", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"346", "Baking W…", true, ["- spent"]⟩,
  ⟨"347", "Baking W…", true, ["- spent"]⟩,
  ⟨"348", "Baking W…", true, ["- spent"]⟩,
  ⟨"349", "Superann…", false, []⟩,
  ⟨"35", "National…", true, ["- spent"]⟩,
  ⟨"350", "National…", false, []⟩,
  ⟨"351", "National…", false, ["- spent"]⟩,
  ⟨"36", "Resident…", true, ["- rev. 195…"]⟩,
  ⟨"37", "Drainage…", true, ["- spent"]⟩,
  ⟨"38", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"39", "National…", true, ["- spent"]⟩,
  ⟨"4", "Rate of …", true, ["- expired"]⟩,
  ⟨"40", "Health S…", true, ["- spent"]⟩,
  ⟨"41", "Registra…", true, ["- rev. 195…"]⟩,
  ⟨"42", "Revocati…", true, ["- spent"]⟩,
  ⟨"43", "Revocati…", true, ["- spent"]⟩,
  ⟨"44", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"45", "National…", true, ["- spent"]⟩,
  ⟨"46", "Training…", true, ["- spent"]⟩,
  ⟨"47", "Equipmen…", true, ["- rev. 197…"]⟩,
  ⟨"48", "External…", true, ["- rev. 195…"]⟩,
  ⟨"49", "Local", true, []⟩,
  ⟨"5", "Local", true, []⟩,
  ⟨"50", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"51", "Grass Se…", true, ["- rev. 194…"]⟩,
  ⟨"52", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"53", "Local", true, []⟩,
  ⟨"54", "Exchange…", false, []⟩,
  ⟨"55", "Primary …", false, ["- rev. 195…"]⟩,
  ⟨"56", "Institut…", false, ["- rev. 195…"]⟩,
  ⟨"57", "Grammar …", false, ["- rev. 195…"]⟩,
  ⟨"58", "Intermed…", false, ["- rev. 195…"]⟩,
  ⟨"59", "Religiou…", false, ["- rev. 196…"]⟩,
  ⟨"6", "General …", true, ["- rev. 194…"]⟩,
  ⟨"60", "Registra…", false, ["- rev. 197…"]⟩,
  ⟨"61", "Parliame…", false, ["- expired"]⟩,
  ⟨"62", "Further …", false, ["- rev. 195…"]⟩,
  ⟨"63", "Fire Ser…", false, ["- rev. 195…"]⟩
]
private def catalogueNumbers : List String := ["340", "341", "342", "343", "344", "345", "346", "347", "348", "349", "35", "350", "351", "36", "37", "38", "39", "4", "40", "41", "42", "43", "44", "45", "46", "47", "48", "51", "52", "54", "55", "56", "57", "58", "59", "6", "60", "61", "62", "63"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .noClassifiedEnding, .spent, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .spent, .spent, .expired, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded] := by decide +kernel
