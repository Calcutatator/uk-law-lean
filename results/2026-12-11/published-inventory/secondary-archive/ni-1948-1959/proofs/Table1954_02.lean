import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"187", "Local", true, []⟩,
  ⟨"188", "Agricult…", true, ["- expired"]⟩,
  ⟨"189", "Local", true, []⟩,
  ⟨"19", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"190", "Local", true, []⟩,
  ⟨"191", "Local", true, []⟩,
  ⟨"192", "Sugar Co…", true, ["- rev. 195…"]⟩,
  ⟨"193", "Paper Bo…", true, ["- rev. 195…"]⟩,
  ⟨"2", "Rate of …", true, ["- expired"]⟩,
  ⟨"20", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"21", "National…", true, ["- rev. 196…"]⟩,
  ⟨"22", "National…", true, ["- rev. 196…"]⟩,
  ⟨"23", "Adoption…", true, ["- rev. 196…"]⟩,
  ⟨"24", "Importat…", true, ["- rev. 195…"]⟩,
  ⟨"25", "Road Veh…", false, []⟩,
  ⟨"26", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"27", "Public H…", true, ["- rev. 197…"]⟩,
  ⟨"28", "Public H…", true, ["- rev. 197…"]⟩,
  ⟨"29", "Mental H…", true, ["- spent"]⟩,
  ⟨"3", "Local", true, []⟩,
  ⟨"30", "Ulster S…", false, []⟩,
  ⟨"31", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"32", "Training…", true, ["- expired"]⟩,
  ⟨"33", "National…", true, ["- rev. 196…"]⟩,
  ⟨"34", "Local", true, []⟩,
  ⟨"35", "National…", true, ["- spent"]⟩,
  ⟨"36", "Local", true, []⟩,
  ⟨"37", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"38", "Importat…", true, ["- expired"]⟩,
  ⟨"39", "Local", true, []⟩,
  ⟨"4", "Control …", true, ["- rev. 196…"]⟩,
  ⟨"40", "Agricult…", true, ["- expired"]⟩,
  ⟨"41", "Importat…", true, ["- rev. 195…"]⟩,
  ⟨"42", "National…", true, ["- rev. 196…"]⟩,
  ⟨"43", "Agricult…", true, ["- expired"]⟩,
  ⟨"44", "Trade Sc…", true, ["- spent"]⟩,
  ⟨"45", "National…", true, ["- rev. 196…"]⟩,
  ⟨"46", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"47", "Eduatona…", true, ["- rev. 196…"]⟩,
  ⟨"48", "Summary …", false, ["Am. - 19…"]⟩,
  ⟨"49", "Public S…", true, ["- rev. 196…"]⟩,
  ⟨"5", "Family A…", true, ["- spent"]⟩,
  ⟨"50", "Local", true, []⟩,
  ⟨"51", "Primary …", true, ["- rev. 195…"]⟩,
  ⟨"52", "Primary …", true, ["- rev. 195…"]⟩,
  ⟨"53", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"54", "Institut…", true, ["- rev. 195…"]⟩,
  ⟨"55", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"56", "Handicap…", true, ["- rev. 195…"]⟩,
  ⟨"57", "Local", true, []⟩,
  ⟨"58", "Ice Crea…", true, ["- rev. 196…"]⟩,
  ⟨"59", "Coal Dis…", true, ["- expired"]⟩,
  ⟨"6", "Waste of…", true, ["- spent"]⟩,
  ⟨"60", "Coal Sup…", true, ["- rev. 195…"]⟩,
  ⟨"61", "Order in…", true, ["- rev. 195…"]⟩,
  ⟨"62", "Pharmace…", true, ["- spent"]⟩,
  ⟨"63", "Electora…", true, ["- supersed…"]⟩
]
private def catalogueNumbers : List String := ["188", "192", "193", "21", "22", "23", "24", "25", "26", "27", "28", "29", "30", "32", "33", "35", "37", "4", "41", "42", "44", "45", "46", "47", "48", "49", "5", "51", "52", "53", "54", "55", "56", "58", "59", "6", "60", "61", "62", "63"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .expired, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .spent, .italicWithoutClassifiedEnding] := by decide +kernel
