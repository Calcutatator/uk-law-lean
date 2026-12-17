import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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
  ⟨"76", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"77", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"78", "Paper Bo…", true, ["- rev. 196…"]⟩,
  ⟨"79", "Cattle (…", true, ["- spent"]⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Importat…", true, ["- rev. 197…"]⟩,
  ⟨"81", "Foreign …", true, ["- rev. 198…"]⟩,
  ⟨"82", "Importat…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .revocationRecorded, .revocationRecorded, .spent] := by decide +kernel

example : compare "46" "47" = .lt := by decide +kernel

