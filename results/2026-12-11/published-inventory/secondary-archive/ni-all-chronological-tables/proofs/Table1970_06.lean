import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"352", "Road Fre…", true, ["- rev. 198…"]⟩,
  ⟨"36", "Local", true, []⟩,
  ⟨"37", "Brucello…", true, ["- rev. 197…"]⟩,
  ⟨"38", "National…", true, ["- rev. 197…"]⟩,
  ⟨"39", "Local", true, []⟩,
  ⟨"4", "Eel Fish…", true, ["- rev. 197…"]⟩,
  ⟨"40", "Heavy Go…", true, ["- rev. 198…"]⟩,
  ⟨"41", "Roads Se…", true, ["- rev. 198…"]⟩,
  ⟨"42", "Local", true, []⟩,
  ⟨"43", "Local", true, []⟩,
  ⟨"44", "National…", true, ["- rev. 197…"]⟩,
  ⟨"45", "Angling …", true, ["- rev. 197…"]⟩,
  ⟨"46", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"47", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"48", "Civil De…", true, ["- spent"]⟩,
  ⟨"49", "Bee Pest…", true, ["- spent"]⟩,
  ⟨"5", "Local", true, []⟩,
  ⟨"50", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"51", "Housing …", true, ["- spent"]⟩,
  ⟨"52", "Agricult…", true, ["- rev. 197…"]⟩,
  ⟨"53", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"54", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"55", "Paper Bo…", true, ["- rev. 197…"]⟩,
  ⟨"56", "Health S…", true, ["- rev. 200…"]⟩,
  ⟨"57", "Roads (S…", false, ["Am.- 197…", "Sch. 1 r…", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…", "Sch. 3 r…", "Sch. 4 r…"]⟩,
  ⟨"58", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"59", "Agricult…", false, []⟩,
  ⟨"6", "Local", true, []⟩,
  ⟨"60", "Parliame…", false, []⟩,
  ⟨"61", "Family P…", false, []⟩,
  ⟨"62", "Egg Qual…", true, ["- rev. 197…"]⟩,
  ⟨"63", "Milk (Su…", true, ["- spent"]⟩,
  ⟨"64", "Local", true, []⟩,
  ⟨"65", "Training…", true, ["- expired"]⟩,
  ⟨"66", "Local", true, []⟩,
  ⟨"67", "Family A…", true, ["- spent"]⟩,
  ⟨"68", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"69", "Teachers…", false, []⟩,
  ⟨"7", "Marketin…", true, ["- rev. 197…"]⟩,
  ⟨"70", "Roads (T…", true, ["- expired"]⟩,
  ⟨"71", "Police A…", false, []⟩,
  ⟨"72", "Transpor…", true, ["- spent"]⟩,
  ⟨"73", "Baking W…", true, ["- rev. 197…"]⟩,
  ⟨"74", "Industri…", false, []⟩,
  ⟨"75", "Coarse F…", true, ["- rev. 197…"]⟩,
  ⟨"76", "Forestry…", false, []⟩,
  ⟨"77", "Artifici…", true, ["- rev. 197…"]⟩,
  ⟨"78", "Industri…", false, []⟩,
  ⟨"79", "Mental H…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["352", "37", "38", "40", "41", "44", "45", "46", "47", "48", "49", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "60", "61", "62", "63", "65", "67", "68", "69", "7", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .expired, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .expired, .noClassifiedEnding, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
