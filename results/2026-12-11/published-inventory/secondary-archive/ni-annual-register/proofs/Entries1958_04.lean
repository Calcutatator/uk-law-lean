import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"48", "Black Sc…", true, ["- rev. 195…"]⟩,
  ⟨"49", "Potatoes…", true, ["- rev. 196…"]⟩,
  ⟨"5", "Animals …", false, ["- rev. 199…"]⟩,
  ⟨"50", "Boot and…", true, ["- rev. 195…"]⟩,
  ⟨"51", "Local", true, []⟩,
  ⟨"52", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"53", "Local", true, []⟩,
  ⟨"54", "Accredit…", true, ["- rev. 196…"]⟩,
  ⟨"55", "Supreme …", true, ["- rev. 198…"]⟩,
  ⟨"56", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"57", "Silate P…", true, ["- expired"]⟩,
  ⟨"58", "Acreage …", true, ["- expired"]⟩,
  ⟨"59", "Family A…", true, ["- rev. 199…"]⟩,
  ⟨"6", "Land Reg…", false, ["- rev. wit…"]⟩,
  ⟨"60", "National…", true, ["- rev. 196…"]⟩,
  ⟨"61", "Ulster S…", true, []⟩,
  ⟨"62", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"63", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"64", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"65", "Mental H…", true, ["- spent"]⟩,
  ⟨"66", "Brush an…", true, ["- rev. 195…"]⟩,
  ⟨"67", "Readymad…", true, ["- rev. 196…"]⟩,
  ⟨"68", "Belfast …", true, ["- rev. 196…"]⟩,
  ⟨"69", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"7", "Motor Ve…", false, ["- rev. 196…"]⟩,
  ⟨"70", "Wholesal…", true, ["- rev. 195…"]⟩,
  ⟨"71", "Road Veh…", true, ["- rev. 196…"]⟩,
  ⟨"72", "Game Pre…", true, ["- expired"]⟩,
  ⟨"73", "County C…", true, ["- rev. 196…"]⟩,
  ⟨"74", "Housing …", true, ["- spent"]⟩,
  ⟨"75", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"76", "Rope, Tw…", true, ["- rev. 195…"]⟩,
  ⟨"77", "Road Tra…", true, ["- spent"]⟩,
  ⟨"78", "Intoxica…", true, ["- expired"]⟩,
  ⟨"79", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"8", "Motor Ve…", false, ["- rev. 198…"]⟩,
  ⟨"80", "Poultry …", true, ["- rev. 196…"]⟩,
  ⟨"81", "Royal Ul…", false, []⟩,
  ⟨"82", "Public R…", true, ["- rev. 197…"]⟩,
  ⟨"83", "Inland N…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent] := by decide +kernel

example : compare "47" "48" = .lt := by decide +kernel

