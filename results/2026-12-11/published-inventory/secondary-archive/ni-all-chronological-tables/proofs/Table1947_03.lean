import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"4", "Local", true, []⟩,
  ⟨"40", "Binder T…", true, ["- spent"]⟩,
  ⟨"41", "Binder T…", true, ["- rev. 194…"]⟩,
  ⟨"42", "Laundry …", true, ["- rev. 195…"]⟩,
  ⟨"43", "Laundry …", true, ["- spent"]⟩,
  ⟨"44", "National…", true, ["- spent"]⟩,
  ⟨"45", "Public H…", true, ["- spent"]⟩,
  ⟨"46", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"47", "Local", true, []⟩,
  ⟨"48", "Local", true, []⟩,
  ⟨"49", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"5", "Grass Se…", true, ["- rev. 194…"]⟩,
  ⟨"50", "Excheque…", true, ["- rev. 195…"]⟩,
  ⟨"51", "Reserve …", true, ["- rev. 195…"]⟩,
  ⟨"52", "Tubercul…", true, ["- rev. 195…"]⟩,
  ⟨"53", "Hat Cap …", true, ["- rev. 195…"]⟩,
  ⟨"54", "Ulster S…", true, ["- rev. 195…"]⟩,
  ⟨"55", "Ulster S…", true, ["- rev. 195…"]⟩,
  ⟨"56", "Aerated …", true, ["- spent"]⟩,
  ⟨"57", "Unemploy…", true, ["- spent"]⟩,
  ⟨"58", "Importat…", true, ["- rev. 195…"]⟩,
  ⟨"59", "National…", true, ["- spent"]⟩,
  ⟨"6", "Injury W…", true, ["- rev. 195…"]⟩,
  ⟨"60", "Shops Re…", false, []⟩,
  ⟨"61", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"62", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"63", "Health a…", true, ["- spent"]⟩,
  ⟨"64", "Public H…", true, ["- spent"]⟩,
  ⟨"65", "Public H…", true, ["- spent"]⟩,
  ⟨"66", "Drainage…", true, ["- spent"]⟩,
  ⟨"67", "Local", true, []⟩,
  ⟨"68", "Local", true, []⟩,
  ⟨"69", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"7", "Local", true, []⟩,
  ⟨"70", "Colerain…", true, ["- spent"]⟩,
  ⟨"71", "Order pr…", false, []⟩,
  ⟨"72", "National…", true, ["- spent"]⟩,
  ⟨"73", "Mid-Antr…", true, ["- spent"]⟩,
  ⟨"74", "Rye Gras…", true, ["- expired"]⟩,
  ⟨"75", "Rye Gras…", true, ["- expired"]⟩,
  ⟨"76", "National…", true, ["- spent"]⟩,
  ⟨"77", "Dressmak…", true, ["- rev. 194…"]⟩,
  ⟨"78", "Control …", true, ["- rev. 196…"]⟩,
  ⟨"79", "Increase…", true, ["- rev. 195…"]⟩,
  ⟨"8", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"80", "Import o…", true, ["- rev. 195…"]⟩
]
private def catalogueNumbers : List String := ["40", "41", "42", "43", "44", "45", "46", "49", "5", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "6", "60", "61", "62", "63", "64", "65", "66", "69", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "8", "80"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .expired, .spent, .noClassifiedEnding, .spent, .spent, .expired, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
