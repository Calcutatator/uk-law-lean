import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"31", "Importat…", true, ["- expired"]⟩,
  ⟨"32", "Belfast …", true, ["- spent"]⟩,
  ⟨"33", "Welfare …", true, ["- rev. 196…"]⟩,
  ⟨"34", "Factorie…", true, ["- spent"]⟩,
  ⟨"35", "Examinat…", true, ["- rev. 199…"]⟩,
  ⟨"36", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"37", "Foyle Ar…", true, ["- rev. 196…"]⟩,
  ⟨"38", "Foyle Ar…", true, ["- rev. 196…"]⟩,
  ⟨"39", "Primary …", true, ["- rev. 197…"]⟩,
  ⟨"4", "Local", true, []⟩,
  ⟨"40", "Local", true, []⟩,
  ⟨"41", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"42", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"43", "Laundry …", true, ["- rev. 196…"]⟩,
  ⟨"44", "Dried Mi…", true, ["- rev. 197…"]⟩,
  ⟨"45", "Non-Cont…", true, ["- spent"]⟩,
  ⟨"46", "Milk (Am…", true, ["- rev. reg…"]⟩,
  ⟨"47", "Petroleu…", true, ["- rev. 198…"]⟩,
  ⟨"48", "Petroleu…", true, []⟩,
  ⟨"49", "Local", false, []⟩,
  ⟨"5", "Health S…", true, ["- spent"]⟩,
  ⟨"50", "Local", false, []⟩,
  ⟨"51", "Local", false, []⟩,
  ⟨"52", "Local", false, []⟩,
  ⟨"53", "National…", false, ["- rev. 196…"]⟩,
  ⟨"54", "Workmen'…", false, []⟩,
  ⟨"55", "Local", true, []⟩,
  ⟨"56", "No Detai…", true, []⟩,
  ⟨"57", "Health A…", true, ["- spent"]⟩,
  ⟨"58", "Agricult…", false, ["Am.- 197…"]⟩,
  ⟨"59", "Diseases…", true, ["- rev. 196…"]⟩,
  ⟨"6", "Northern…", true, ["- spent"]⟩,
  ⟨"60", "Increase…", false, []⟩,
  ⟨"61", "Local", true, []⟩,
  ⟨"62", "Local", true, []⟩,
  ⟨"63", "Housing …", true, ["- spent"]⟩,
  ⟨"64", "Secondar…", true, ["- rev. 197…"]⟩,
  ⟨"65", "Primary …", true, ["- rev. 197…"]⟩,
  ⟨"66", "Royal Ul…", false, []⟩,
  ⟨"67", "Ulster S…", false, []⟩,
  ⟨"68", "Local", false, []⟩,
  ⟨"69", "Live Sto…", false, ["- rev. 196…"]⟩,
  ⟨"7", "Accredit…", false, ["- rev. wit…"]⟩,
  ⟨"70", "Cattle H…", false, ["- spent"]⟩,
  ⟨"71", "Local", false, []⟩,
  ⟨"72", "Clean Ai…", false, []⟩,
  ⟨"73", "Dark Smo…", false, []⟩,
  ⟨"74", "Dark Smo…", false, []⟩,
  ⟨"75", "Smoke Co…", true, ["- rev. 198…"]⟩,
  ⟨"76", "Smoke Co…", true, ["- rev. 197…"]⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "National…", true, ["- rev. 196…"]⟩,
  ⟨"79", "National…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["32", "33", "34", "35", "36", "37", "38", "39", "41", "42", "43", "44", "45", "46", "47", "48", "5", "53", "54", "56", "57", "58", "59", "6", "60", "63", "64", "65", "66", "67", "69", "7", "70", "72", "73", "74", "75", "76", "78", "79"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent] := by decide +kernel
