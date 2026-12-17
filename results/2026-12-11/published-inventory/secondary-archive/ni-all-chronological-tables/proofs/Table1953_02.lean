import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"38", "National…", true, ["- rev. 196…"]⟩,
  ⟨"39", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"4", "Local", true, []⟩,
  ⟨"40", "Importat…", true, ["- spent"]⟩,
  ⟨"41", "Importat…", true, ["- rev. 195…"]⟩,
  ⟨"42", "Importat…", true, ["- expired"]⟩,
  ⟨"43", "Reserve …", false, ["Art. 1 r…", "Arts. 1-…", "Arts. 6-…"]⟩,
  ⟨"44", "Public B…", true, ["- spent"]⟩,
  ⟨"45", "Brush an…", true, ["- rev. 195…"]⟩,
  ⟨"46", "Foyle Ar…", true, ["- rev. 196…"]⟩,
  ⟨"47", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"48", "Training…", true, ["- rev. 195…"]⟩,
  ⟨"49", "Local", true, []⟩,
  ⟨"5", "Local", true, []⟩,
  ⟨"50", "Compulso…", true, ["- rev. 195…"]⟩,
  ⟨"51", "Rope, Tw…", true, ["- rev. 197…"]⟩,
  ⟨"52", "Brush an…", true, ["- rev. 196…"]⟩,
  ⟨"53", "House to…", false, []⟩,
  ⟨"54", "Valuatio…", true, ["- spent"]⟩,
  ⟨"55", "Primary …", true, ["- rev. 195…"]⟩,
  ⟨"56", "Readymad…", true, ["- rev. 195…"]⟩,
  ⟨"57", "Contract…", true, ["- spent"]⟩,
  ⟨"58", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"59", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"6", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"60", "Further …", true, ["- rev. 195…"]⟩,
  ⟨"61", "Primary …", true, ["- rev. 195…"]⟩,
  ⟨"62", "Local", true, []⟩,
  ⟨"63", "Local", true, []⟩,
  ⟨"64", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"65", "Coal Dis…", true, ["- expired"]⟩,
  ⟨"66", "Shirtmak…", true, ["- rev. 195…"]⟩,
  ⟨"67", "Wholesal…", true, ["- rev. 195…"]⟩,
  ⟨"68", "General …", true, ["- rev. 196…"]⟩,
  ⟨"69", "National…", true, ["- rev. 196…"]⟩,
  ⟨"7", "Local", true, []⟩,
  ⟨"70", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"71", "Public R…", true, ["- rev. 199…"]⟩,
  ⟨"72", "National…", true, ["- rev. 196…"]⟩,
  ⟨"73", "Educatio…", true, ["- rev. 197…"]⟩,
  ⟨"74", "National…", true, ["- rev. 196…"]⟩,
  ⟨"75", "Heating …", true, ["- rev. 197…"]⟩,
  ⟨"76", "Housing …", true, ["- spent"]⟩,
  ⟨"77", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"78", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"79", "Housing …", true, ["- expired"]⟩,
  ⟨"8", "Grammar …", true, ["- rev. 195…"]⟩
]
private def catalogueNumbers : List String := ["38", "39", "40", "41", "43", "44", "45", "46", "47", "48", "50", "51", "52", "53", "54", "55", "56", "57", "58", "59", "6", "60", "61", "64", "65", "66", "67", "68", "69", "70", "71", "72", "73", "74", "75", "76", "77", "78", "79", "8"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded] := by decide +kernel
