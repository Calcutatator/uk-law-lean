import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"40", "Smoke Co…", false, ["- rev. wit…"]⟩,
  ⟨"41", "Local", true, []⟩,
  ⟨"42", "Local", true, []⟩,
  ⟨"43", "Controll…", false, []⟩,
  ⟨"44", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"45", "Angling …", true, ["- rev. 197…"]⟩,
  ⟨"46", "Electric…", true, ["- spent"]⟩,
  ⟨"47", "Domestic…", true, ["- spent"]⟩,
  ⟨"48", "Domestic…", true, ["- spent"]⟩,
  ⟨"49", "Industri…", false, []⟩,
  ⟨"5", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"50", "Housing …", false, []⟩,
  ⟨"51", "Artifici…", true, ["- rev. 197…"]⟩,
  ⟨"52", "Pig Prod…", true, ["- rev. 197…"]⟩,
  ⟨"53", "Cattle H…", false, []⟩,
  ⟨"54", "Superann…", false, []⟩,
  ⟨"55", "Ulster S…", false, ["- rev. 198…"]⟩,
  ⟨"56", "9½% Ulst…", false, ["- rev. wit…"]⟩,
  ⟨"57", "9½% Ulst…", false, []⟩,
  ⟨"58", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"59", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"6", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"60", "Sheep He…", false, []⟩,
  ⟨"61", "Carcase …", true, ["- spent"]⟩,
  ⟨"62", "Payments…", true, ["- rev. 197…"]⟩,
  ⟨"63", "Rates ( …", true, ["- expired"]⟩,
  ⟨"64", "Roads (T…", true, ["- rev. 197…"]⟩,
  ⟨"65", "Rate Reb…", true, ["- rev. 198…"]⟩,
  ⟨"66", "Local", true, []⟩,
  ⟨"67", "Local", true, []⟩,
  ⟨"68", "Magistra…", false, ["Am. - 19…", "Rules 4,…", "Rule 9A …", "Schs. 1,…"]⟩,
  ⟨"69", "Pharmace…", true, ["- rev. 197…"]⟩,
  ⟨"7", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"70", "Medicine…", false, []⟩,
  ⟨"71", "Medicine…", false, []⟩,
  ⟨"72", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"73", "Local Go…", false, []⟩,
  ⟨"74", "Butter S…", false, []⟩,
  ⟨"75", "Accredit…", true, ["- rev. 197…"]⟩,
  ⟨"76", "Sugar Co…", true, ["- rev. 197…"]⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Registra…", false, []⟩,
  ⟨"79", "Companie…", false, []⟩,
  ⟨"8", "Public H…", true, ["- rev. 197…"]⟩,
  ⟨"80", "Peripate…", true, ["- rev. 198…"]⟩,
  ⟨"81", "Handicap…", true, ["- rev. 198…"]⟩,
  ⟨"82", "Companie…", true, ["- rev. 197…"]⟩,
  ⟨"83", "Health a…", true, ["- rev. 199…"]⟩,
  ⟨"84", "Companie…", true, ["- rev. 198…"]⟩,
  ⟨"85", "Medicine…", true, ["- rev. 197…"]⟩,
  ⟨"86", "Cattle H…", false, []⟩
]
private def catalogueNumbers : List String := ["40", "43", "44", "45", "49", "5", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "6", "60", "61", "62", "63", "64", "65", "68", "69", "7", "72", "73", "74", "75", "76", "78", "79", "8", "80", "81", "82", "83", "84", "86"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
