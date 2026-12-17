import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"70", "Unemploy…", true, ["- rev. 192…"]⟩,
  ⟨"71", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"72", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"73", "Live Sto…", true, ["- rev. 192…"]⟩,
  ⟨"74", "Local", true, []⟩,
  ⟨"75", "Census o…", true, ["- spent"]⟩,
  ⟨"76", "Public H…", true, ["- rev. 193…"]⟩,
  ⟨"77", "Land Pur…", true, ["- spent"]⟩,
  ⟨"78", "No Detai…", true, []⟩,
  ⟨"79", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Explosiv…", true, ["- rev. 195…"]⟩,
  ⟨"81", "Explosiv…", true, ["- rev. 200…"]⟩,
  ⟨"82", "Trade Bo…", true, []⟩,
  ⟨"83", "National…", true, []⟩,
  ⟨"84", "Land Acq…", true, ["- rev. 193…"]⟩,
  ⟨"85", "Prisons,…", true, ["- rev. 193…"]⟩,
  ⟨"86", "Prisons,…", true, ["- rev. 192…"]⟩,
  ⟨"87", "Unemploy…", true, ["- spent"]⟩,
  ⟨"88", "Assistan…", true, ["- rev.1939…"]⟩,
  ⟨"89", "Parliame…", true, ["- spent"]⟩,
  ⟨"9", "Gas, Rat…", true, ["- expired"]⟩,
  ⟨"90", "Prisons,…", true, ["- rev. 195…"]⟩,
  ⟨"91", "Prisons:…", true, ["- rev. 195…"]⟩,
  ⟨"92", "Land Tru…", true, ["- spent"]⟩,
  ⟨"93", "Land (Pr…", true, ["- spent"]⟩,
  ⟨"94", "Local", true, []⟩,
  ⟨"95", "Teachers…", true, ["- spent"]⟩,
  ⟨"96", "Local", true, []⟩,
  ⟨"97", "Local", true, ["- spent"]⟩,
  ⟨"98", "Prisons …", true, []⟩,
  ⟨"99", "Dispensa…", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .local, .spent, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .spent, .expired, .revocationRecorded, .revocationRecorded, .spent, .spent, .local, .spent, .local, .spent, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "7" "70" = .lt := by decide +kernel

