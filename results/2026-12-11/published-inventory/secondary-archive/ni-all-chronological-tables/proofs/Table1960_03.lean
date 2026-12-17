import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"38", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"39", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"4", "Rate of …", true, ["- rev. 196…"]⟩,
  ⟨"40", "Local", true, []⟩,
  ⟨"41", "Local Go…", true, ["- rev. 196…"]⟩,
  ⟨"42", "Local", true, []⟩,
  ⟨"43", "Disabled…", false, []⟩,
  ⟨"44", "Local", true, []⟩,
  ⟨"45", "Local", true, []⟩,
  ⟨"46", "Training…", true, ["- rev. 197…"]⟩,
  ⟨"47", "Fox Dest…", true, ["- rev. 197…"]⟩,
  ⟨"48", "Coroners…", false, []⟩,
  ⟨"49", "Pharmace…", true, ["- rev. 196…"]⟩,
  ⟨"5", "Local", true, []⟩,
  ⟨"50", "Local", true, []⟩,
  ⟨"51", "Dangerou…", true, ["- rev. 196…"]⟩,
  ⟨"52", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"53", "Nurses (…", true, ["- spent"]⟩,
  ⟨"54", "Coroners…", true, ["- rev. 196…"]⟩,
  ⟨"55", "Local", true, []⟩,
  ⟨"56", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"57", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"58", "Poultry …", true, ["- supersed…"]⟩,
  ⟨"59", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"6", "Dressmak…", true, ["- rev. 196…"]⟩,
  ⟨"60", "Erne Dra…", true, ["- spent"]⟩,
  ⟨"61", "Building…", true, ["- rev. 196…"]⟩,
  ⟨"62", "Diseases…", true, ["- rev. 196…"]⟩,
  ⟨"63", "Accredit…", false, []⟩,
  ⟨"64", "Factorie…", true, ["- spent"]⟩,
  ⟨"65", "Engineer…", true, ["- rev. 199…"]⟩,
  ⟨"66", "Motor Ve…", true, ["- rev. 196…"]⟩,
  ⟨"67", "Family A…", true, ["- rev. 198…"]⟩,
  ⟨"68", "Sugar Co…", true, ["- rev. 196…"]⟩,
  ⟨"69", "Food and…", true, ["- spent"]⟩,
  ⟨"7", "Dressmak…", true, ["- rev. 196…"]⟩,
  ⟨"70", "Ice-Crea…", true, ["- rev. 196…"]⟩,
  ⟨"71", "Food and…", true, ["- rev. 198…"]⟩,
  ⟨"72", "Public A…", false, []⟩,
  ⟨"73", "Local Go…", true, ["- rev. 196…"]⟩,
  ⟨"74", "No Detai…", true, []⟩,
  ⟨"75", "Local", true, []⟩,
  ⟨"76", "National…", true, ["- rev. 196…"]⟩,
  ⟨"77", "National…", true, ["- rev. 196…"]⟩,
  ⟨"78", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"79", "Local", true, []⟩,
  ⟨"8", "Nurses a…", true, ["- spent"]⟩,
  ⟨"80", "Laundry …", true, ["- rev. 196…"]⟩,
  ⟨"81", "Registry…", true, ["- rev. 197…"]⟩,
  ⟨"82", "Supreme …", true, ["- rev. 198…"]⟩
]
private def catalogueNumbers : List String := ["38", "39", "4", "41", "43", "46", "47", "48", "49", "51", "52", "53", "54", "56", "57", "58", "59", "6", "60", "61", "62", "63", "64", "65", "66", "67", "68", "7", "70", "71", "72", "73", "74", "76", "77", "78", "8", "80", "81", "82"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
