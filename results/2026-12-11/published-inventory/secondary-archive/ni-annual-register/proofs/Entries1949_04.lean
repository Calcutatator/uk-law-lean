import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"44", "Laundry …", true, ["- rev. 195…"]⟩,
  ⟨"45", "Increase…", true, ["- rev. 195…"]⟩,
  ⟨"46", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"47", "Furnitur…", true, ["- rev. 195…"]⟩,
  ⟨"48", "National…", false, []⟩,
  ⟨"49", "Industri…", false, ["Am.- 196…"]⟩,
  ⟨"5", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"50", "National…", true, ["- rev. 196…"]⟩,
  ⟨"51", "Ministry…", true, ["- rev. 195…"]⟩,
  ⟨"52", "Primary …", true, ["- rev. 195…"]⟩,
  ⟨"53", "Fire Ser…", true, ["- rev. 195…"]⟩,
  ⟨"54", "Local", true, []⟩,
  ⟨"55", "Technica…", true, ["- rev. 196…"]⟩,
  ⟨"56", "Bee Pest…", true, ["- rev. 195…"]⟩,
  ⟨"57", "Local", true, []⟩,
  ⟨"58", "Agricult…", true, ["- rev. 196…"]⟩,
  ⟨"59", "State Ex…", true, ["- rev. 195…"]⟩,
  ⟨"6", "Rate of …", true, ["- expired"]⟩,
  ⟨"60", "Local", true, []⟩,
  ⟨"61", "Health S…", true, ["- spent"]⟩,
  ⟨"62", "Lurgan a…", true, ["- spent"]⟩,
  ⟨"63", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"64", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"65", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"66", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"67", "Gas Char…", true, ["- spent"]⟩,
  ⟨"68", "Industri…", false, []⟩,
  ⟨"69", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"7", "Factorie…", false, []⟩,
  ⟨"70", "Teachers…", true, ["- expired"]⟩,
  ⟨"71", "Road Aut…", true, ["- spent"]⟩,
  ⟨"72", "Health S…", true, ["- spent"]⟩,
  ⟨"73", "National…", true, ["- spent"]⟩,
  ⟨"74", "National…", true, ["- rev. 195…"]⟩,
  ⟨"75", "National…", true, ["- rev. 195…"]⟩,
  ⟨"76", "Welfare …", true, ["- rev. 195…"]⟩,
  ⟨"77", "O. in Co…", true, ["- spent"]⟩,
  ⟨"78", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"79", "Petroleu…", true, ["- rev. 200…"]⟩,
  ⟨"8", "Mental H…", true, ["- rev. 195…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .expired, .local, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .expired, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "43" "44" = .lt := by decide +kernel

