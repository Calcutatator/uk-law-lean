import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"62", "Pensions…", false, ["Am. - 19…"]⟩,
  ⟨"63", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"64", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"65", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"66", "81/2% Ul…", false, []⟩,
  ⟨"67", "Registra…", true, ["- rev. 197…"]⟩,
  ⟨"68", "Local", true, []⟩,
  ⟨"69", "Housing …", false, []⟩,
  ⟨"7", "Diseases…", true, ["- spent"]⟩,
  ⟨"70", "Housing …", false, []⟩,
  ⟨"71", "Shirtmak…", true, ["- rev. 197…"]⟩,
  ⟨"72", "Readymad…", true, ["- rev. 197…"]⟩,
  ⟨"73", "Local", true, []⟩,
  ⟨"74", "Local", true, []⟩,
  ⟨"75", "Artifici…", true, ["- rev. 197…"]⟩,
  ⟨"76", "Tubercul…", true, ["- rev. 199…"]⟩,
  ⟨"77", "Brucello…", true, ["- rev. 200…"]⟩,
  ⟨"78", "Lough Er…", true, ["- rev. 197…"]⟩,
  ⟨"79", "Drift Ne…", true, ["- rev. 198…"]⟩,
  ⟨"8", "Mental H…", true, ["- rev. 197…"]⟩,
  ⟨"80", "European…", false, []⟩,
  ⟨"81", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"82", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"83", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"84", "Companie…", false, []⟩,
  ⟨"85", "Cattle H…", false, []⟩,
  ⟨"86", "Sheep He…", false, []⟩,
  ⟨"87", "Carcase …", true, ["- rev. 197…"]⟩,
  ⟨"88", "Local", true, []⟩,
  ⟨"89", "Local", true, []⟩,
  ⟨"9", "County C…", false, []⟩,
  ⟨"90", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"91", "Educatio…", false, []⟩,
  ⟨"92", "Vehicles…", false, []⟩,
  ⟨"93", "Welfare …", true, ["- rev. 197…"]⟩,
  ⟨"94", "Local Go…", false, []⟩,
  ⟨"95", "Stock Tr…", false, []⟩,
  ⟨"96", "Local Go…", false, []⟩,
  ⟨"97", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"98", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"99", "Public H…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["62", "63", "64", "65", "66", "67", "69", "7", "70", "71", "72", "75", "76", "77", "78", "79", "8", "80", "81", "82", "83", "84", "85", "86", "87", "9", "90", "91", "92", "93", "94", "95", "96", "97", "98", "99"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
