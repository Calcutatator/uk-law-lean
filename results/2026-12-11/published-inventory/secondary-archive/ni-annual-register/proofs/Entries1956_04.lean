import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"52", "Supreme …", true, ["- rev. 198…"]⟩,
  ⟨"53", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"54", "Hat, Cap…", true, ["- rev. 196…"]⟩,
  ⟨"55", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"56", "Registra…", true, ["- rev. 196…"]⟩,
  ⟨"57", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"58", "Local", true, []⟩,
  ⟨"59", "Blackfac…", true, ["- rev. 195…"]⟩,
  ⟨"6", "Road Tra…", true, ["- spent"]⟩,
  ⟨"60", "Local", true, []⟩,
  ⟨"61", "Births (…", true, ["- rev. 196…"]⟩,
  ⟨"62", "General …", true, ["- rev. 195…"]⟩,
  ⟨"63", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"64", "Coal Dis…", true, ["- expired"]⟩,
  ⟨"65", "Meat Exa…", true, ["- rev. 195…"]⟩,
  ⟨"66", "Training…", true, ["- expired"]⟩,
  ⟨"67", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"68", "The Milk…", false, []⟩,
  ⟨"69", "Nursery …", true, ["- rev. 197…"]⟩,
  ⟨"7", "Agricult…", true, ["- spent"]⟩,
  ⟨"70", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"71", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"72", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"73", "Game Pre…", true, ["- expired"]⟩,
  ⟨"74", "Game Pre…", true, ["- expired"]⟩,
  ⟨"75", "Ulster S…", false, []⟩,
  ⟨"76", "Motor Ca…", true, ["- rev. 195…"]⟩,
  ⟨"77", "Land Reg…", false, ["- rev. wit…"]⟩,
  ⟨"78", "Acreage …", true, ["- expired"]⟩,
  ⟨"79", "Acreage …", true, ["- expired"]⟩,
  ⟨"8", "National…", true, ["- rev. 196…"]⟩,
  ⟨"80", "Resident…", true, ["- rev. 195…"]⟩,
  ⟨"81", "Sheep Di…", true, ["- rev. 197…"]⟩,
  ⟨"82", "Retail B…", true, ["- rev. 196…"]⟩,
  ⟨"83", "Road Tra…", true, ["- spent"]⟩,
  ⟨"84", "Local", true, []⟩,
  ⟨"85", "Local", true, []⟩,
  ⟨"86", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"87", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"88", "Erne Dra…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .expired, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .expired, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .expired, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "51" "52" = .lt := by decide +kernel

