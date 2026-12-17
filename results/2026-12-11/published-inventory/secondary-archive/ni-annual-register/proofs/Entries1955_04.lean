import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"60", "Pig Indu…", true, ["- expired"]⟩,
  ⟨"61", "Ministri…", true, ["- spent"]⟩,
  ⟨"62", "Pigs Mar…", false, []⟩,
  ⟨"63", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"64", "Local", true, []⟩,
  ⟨"65", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"66", "Local", true, []⟩,
  ⟨"67", "Accredit…", true, ["- expired"]⟩,
  ⟨"68", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"69", "Coal Dis…", true, ["- expired"]⟩,
  ⟨"7", "National…", true, ["- spent"]⟩,
  ⟨"70", "Foyle Ar…", true, ["- rev. 196…"]⟩,
  ⟨"71", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"72", "National…", true, ["- rev. 196…"]⟩,
  ⟨"73", "Supreme …", true, ["- rev. 198…"]⟩,
  ⟨"74", "Technica…", true, ["- rev. 196…"]⟩,
  ⟨"75", "Poisons …", true, ["- rev. 195…"]⟩,
  ⟨"76", "Headage …", true, ["- expired"]⟩,
  ⟨"77", "National…", false, ["Appl. wi…", "Mod. - 2…"]⟩,
  ⟨"78", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"79", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"8", "National…", true, ["- spent"]⟩,
  ⟨"80", "Tubercul…", true, ["- rev. 195…"]⟩,
  ⟨"81", "Local", true, []⟩,
  ⟨"82", "Brush an…", true, ["- rev. 195…"]⟩,
  ⟨"83", "Importat…", true, ["- rev. 197…"]⟩,
  ⟨"84", "Foyle Ar…", true, ["- rev. 195…"]⟩,
  ⟨"85", "Local", true, []⟩,
  ⟨"86", "General …", true, ["- rev. 195…"]⟩,
  ⟨"87", "Road Veh…", true, ["- spent"]⟩,
  ⟨"88", "Paper Bo…", true, ["- rev. 196…"]⟩,
  ⟨"89", "Local", true, []⟩,
  ⟨"9", "Licence …", false, []⟩,
  ⟨"90", "Agricult…", true, ["- spent"]⟩,
  ⟨"91", "Civil De…", true, ["- spent"]⟩,
  ⟨"92", "Road Veh…", false, []⟩,
  ⟨"93", "Agricult…", true, ["- rev. 195…"]⟩,
  ⟨"94", "Headage …", true, ["- expired"]⟩,
  ⟨"95", "Ulster T…", true, ["- spent"]⟩,
  ⟨"96", "Ulster T…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.expired, .spent, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .local, .expired, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .spent, .revocationRecorded, .local, .noClassifiedEnding, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .expired, .spent, .spent] := by decide +kernel

example : compare "6" "60" = .lt := by decide +kernel

