import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"36", "Fertilis…", false, ["- rev. wit…"]⟩,
  ⟨"37", "Family A…", false, ["- spent"]⟩,
  ⟨"38", "National…", false, ["- spent"]⟩,
  ⟨"39", "National…", false, ["- spent"]⟩,
  ⟨"4", "Importat…", true, ["- rev. 196…"]⟩,
  ⟨"40", "Brucello…", false, ["- rev. 196…"]⟩,
  ⟨"41", "Meat Shi…", false, ["Am.- 197…", "Regs. 3 …", "Reg. 21 …", "Third an…"]⟩,
  ⟨"42", "Training…", true, ["- expired"]⟩,
  ⟨"43", "Betting …", false, []⟩,
  ⟨"44", "Accredit…", true, ["- rev. 196…"]⟩,
  ⟨"45", "Training…", true, ["- rev. 196…"]⟩,
  ⟨"46", "Non-ferr…", true, ["- rev. 201…"]⟩,
  ⟨"47", "National…", true, ["- spent"]⟩,
  ⟨"48", "Royal Ul…", false, ["Am.- 196…"]⟩,
  ⟨"49", "Ulster S…", false, ["Am.- 196…"]⟩,
  ⟨"5", "Readymad…", true, ["- rev. 197…"]⟩,
  ⟨"50", "Local", true, []⟩,
  ⟨"51", "Housing …", true, ["- spent"]⟩,
  ⟨"52", "General …", true, ["- rev. 196…"]⟩,
  ⟨"53", "Training…", true, ["- rev. 196…"]⟩,
  ⟨"54", "Compulso…", true, ["- rev. 196…"]⟩,
  ⟨"55", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"56", "Teachers…", true, ["- rev. 196…"]⟩,
  ⟨"57", "Ulster T…", false, ["Am.- 196…"]⟩,
  ⟨"58", "Ulster S…", false, []⟩,
  ⟨"59", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"6", "Meat (Tr…", true, ["- rev. 199…"]⟩,
  ⟨"60", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"61", "Poisons …", true, ["- rev. 196…"]⟩,
  ⟨"62", "Cattle H…", true, ["- spent"]⟩,
  ⟨"63", "Postgrad…", true, ["- rev. 196…"]⟩,
  ⟨"64", "Aid to I…", true, ["- rev. 197…"]⟩,
  ⟨"65", "Local", true, []⟩,
  ⟨"66", "Shirtmak…", true, ["- rev. 196…"]⟩,
  ⟨"67", "Ministri…", false, []⟩,
  ⟨"68", "5% Ulste…", true, ["- spent"]⟩,
  ⟨"69", "Intoxica…", true, ["- expired"]⟩,
  ⟨"7", "Voluntar…", true, ["- rev. 196…"]⟩,
  ⟨"70", "Institut…", true, ["- rev. 196…"]⟩,
  ⟨"71", "Importat…", true, ["- rev. 196…"]⟩,
  ⟨"72", "Vehicles…", true, ["- rev. 196…"]⟩,
  ⟨"73", "Wholesal…", true, ["- rev. 197…"]⟩,
  ⟨"74", "Silage P…", true, ["- spent"]⟩,
  ⟨"75", "Local", true, []⟩,
  ⟨"76", "Baking W…", true, ["- rev. 196…"]⟩
]
private def catalogueNumbers : List String := ["36", "37", "38", "39", "40", "41", "42", "43", "44", "45", "46", "47", "48", "49", "5", "51", "52", "53", "54", "55", "56", "57", "58", "59", "6", "60", "61", "62", "63", "64", "66", "67", "68", "69", "7", "70", "71", "72", "73", "76"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .spent, .spent, .spent, .revocationRecorded, .noClassifiedEnding, .expired, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
