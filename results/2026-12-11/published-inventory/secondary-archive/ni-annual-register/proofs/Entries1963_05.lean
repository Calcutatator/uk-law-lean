import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"52", "Meat (St…", true, ["- rev. 196…"]⟩,
  ⟨"53", "Land Law…", true, ["- rev. 196…"]⟩,
  ⟨"54", "Brush an…", true, ["- rev. 196…"]⟩,
  ⟨"55", "Local", true, []⟩,
  ⟨"56", "Milk Mar…", false, []⟩,
  ⟨"57", "Accredit…", true, ["- supersed…"]⟩,
  ⟨"58", "National…", true, ["- spent"]⟩,
  ⟨"59", "National…", true, ["- spent"]⟩,
  ⟨"6", "Local", true, []⟩,
  ⟨"60", "Betting …", true, ["- spent"]⟩,
  ⟨"61", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"62", "Further …", true, ["- rev. 196…"]⟩,
  ⟨"63", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"64", "Royal Ul…", false, ["Am.- 196…"]⟩,
  ⟨"65", "Ulster S…", false, ["Am. - 19…"]⟩,
  ⟨"66", "Local", true, []⟩,
  ⟨"67", "Local", true, []⟩,
  ⟨"68", "Control …", false, []⟩,
  ⟨"69", "Trolling…", true, ["- spent"]⟩,
  ⟨"7", "Increase…", false, []⟩,
  ⟨"70", "Housing …", true, ["- spent"]⟩,
  ⟨"71", "National…", true, ["- spent"]⟩,
  ⟨"72", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"73", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"74", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"75", "Motor Ve…", true, ["- rev. 196…"]⟩,
  ⟨"76", "Welfare …", true, ["- rev. 196…"]⟩,
  ⟨"77", "Ministri…", false, []⟩,
  ⟨"78", "Pensions…", true, ["- rev. 197…"]⟩,
  ⟨"79", "Motor Ve…", false, ["Am. - 19…"]⟩,
  ⟨"8", "Compulso…", true, ["- rev. 196…"]⟩,
  ⟨"80", "Superann…", false, []⟩,
  ⟨"81", "Aerated …", true, ["- rev. 196…"]⟩,
  ⟨"82", "Electora…", false, []⟩,
  ⟨"83", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"84", "Diving O…", true, ["- rev. 198…"]⟩,
  ⟨"85", "Work in …", true, ["- rev. 200…"]⟩,
  ⟨"86", "Construc…", true, ["- rev. 199…"]⟩,
  ⟨"87", "Construc…", true, ["- rev. 200…"]⟩,
  ⟨"88", "Order ap…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .italicWithoutClassifiedEnding, .spent, .spent, .local, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .local, .local, .noClassifiedEnding, .spent, .noClassifiedEnding, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "51" "52" = .lt := by decide +kernel

