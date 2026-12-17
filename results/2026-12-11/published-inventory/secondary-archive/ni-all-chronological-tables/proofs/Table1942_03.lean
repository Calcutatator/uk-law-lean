import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"31", "Local Go…", true, ["- spent"]⟩,
  ⟨"32", "Control …", true, ["- rev. 194…"]⟩,
  ⟨"33", "Civil De…", true, ["- susp. by…"]⟩,
  ⟨"34", "Boiling …", true, ["- rev. 196…"]⟩,
  ⟨"35", "Foot and…", true, ["- spent"]⟩,
  ⟨"36", "Local", true, []⟩,
  ⟨"37", "Local", true, []⟩,
  ⟨"38", "Restrict…", true, ["- rev. 194…"]⟩,
  ⟨"39", "Local", true, []⟩,
  ⟨"4", "Swine Fe…", true, ["- expired"]⟩,
  ⟨"40", "Feeding …", true, ["- spent"]⟩,
  ⟨"41", "Belfast …", true, ["- spent"]⟩,
  ⟨"42", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"43", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"44", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"45", "Local", true, []⟩,
  ⟨"46", "Governme…", true, ["- rev. 194…"]⟩,
  ⟨"47", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"48", "Scabies …", true, ["- spent"]⟩,
  ⟨"49", "National…", true, ["- expired"]⟩,
  ⟨"5", "Control …", true, ["- rev. 194…"]⟩,
  ⟨"50", "National…", true, ["- expired"]⟩,
  ⟨"51", "Local", true, []⟩,
  ⟨"52", "Building…", true, ["- spent"]⟩,
  ⟨"53", "Contribu…", true, ["- expired"]⟩,
  ⟨"54", "National…", true, ["- spent"]⟩,
  ⟨"55", "Control …", true, ["- spent"]⟩,
  ⟨"56", "Local", true, []⟩,
  ⟨"57", "Lifting …", true, ["- expired"]⟩,
  ⟨"58", "Oats (Co…", true, ["- rev. 194…"]⟩,
  ⟨"59", "Local", true, []⟩,
  ⟨"6", "Local", true, []⟩,
  ⟨"60", "Unemploy…", true, ["- spent"]⟩,
  ⟨"61", "National…", true, ["- spent"]⟩,
  ⟨"62", "Restrict…", true, ["- spent"]⟩,
  ⟨"63", "Coal (Do…", true, ["- rev. 194…"]⟩,
  ⟨"64", "Local", true, []⟩,
  ⟨"65", "National…", true, ["- spent"]⟩,
  ⟨"66", "Public U…", true, ["- spent"]⟩,
  ⟨"67", "Restrict…", true, ["- rev. 194…"]⟩,
  ⟨"68", "Local", true, []⟩,
  ⟨"69", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"7", "Grass Se…", true, ["- spent"]⟩,
  ⟨"70", "Removal …", true, ["- spent"]⟩,
  ⟨"71", "Local", true, []⟩,
  ⟨"72", "Scabies …", true, ["- spent"]⟩,
  ⟨"73", "Coal (Do…", true, ["- rev. 194…"]⟩,
  ⟨"74", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"75", "National…", true, ["- spent"]⟩,
  ⟨"76", "Londonde…", true, ["- spent"]⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Local", true, []⟩,
  ⟨"79", "Motor Ca…", true, ["- rev. 194…"]⟩
]
private def catalogueNumbers : List String := ["31", "32", "33", "34", "35", "38", "4", "40", "41", "42", "43", "44", "46", "47", "48", "49", "5", "52", "53", "54", "55", "57", "58", "59", "60", "61", "62", "63", "65", "66", "67", "69", "7", "70", "72", "73", "74", "75", "76", "79"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .expired, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded, .spent, .expired, .spent, .spent, .expired, .revocationRecorded, .local, .spent, .spent, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded] := by decide +kernel
