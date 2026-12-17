import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"54", "National…", true, ["- spent"]⟩,
  ⟨"55", "Control …", true, ["- spent"]⟩,
  ⟨"56", "Local", true, []⟩,
  ⟨"57", "Lifting …", true, ["- expired"]⟩,
  ⟨"58", "Oats (Co…", true, ["- rev. 194…"]⟩,
  ⟨"59", "Local", true, []⟩,
  ⟨"6", "Local", true, []⟩,
  ⟨"60", "Unemploy…", true, ["- spent"]⟩,
  ⟨"61", "National…", true, ["- spent"]⟩,
  ⟨"62", "Restrict…", true, ["- spent"]⟩,
  ⟨"63", "Coal (Do…", true, ["- rev. 194…"]⟩,
  ⟨"64", "Local", true, []⟩,
  ⟨"65", "National…", true, ["- spent"]⟩,
  ⟨"66", "Public U…", true, ["- spent"]⟩,
  ⟨"67", "Restrict…", true, ["- rev. 194…"]⟩,
  ⟨"68", "Local", true, []⟩,
  ⟨"69", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"7", "Grass Se…", true, ["- spent"]⟩,
  ⟨"70", "Removal …", true, ["- spent"]⟩,
  ⟨"71", "Local", true, []⟩,
  ⟨"72", "Scabies …", true, ["- spent"]⟩,
  ⟨"73", "Coal (Do…", true, ["- rev. 194…"]⟩,
  ⟨"74", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"75", "National…", true, ["- spent"]⟩,
  ⟨"76", "Londonde…", true, ["- spent"]⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Local", true, []⟩,
  ⟨"79", "Motor Ca…", true, ["- rev. 194…"]⟩,
  ⟨"8", "Control …", true, ["- rev. 194…"]⟩,
  ⟨"80", "National…", true, ["- spent"]⟩,
  ⟨"81", "Restrict…", true, ["- rev. 194…"]⟩,
  ⟨"82", "Motor Ca…", true, ["- rev. 194…"]⟩,
  ⟨"83", "Restrict…", true, ["- rev. 194…"]⟩,
  ⟨"84", "Emergenc…", true, ["- rev. 194…"]⟩,
  ⟨"85", "Local", true, []⟩,
  ⟨"86", "National…", true, ["- spent"]⟩,
  ⟨"87", "Control …", true, ["- rev. 194…"]⟩,
  ⟨"88", "Undertak…", true, ["- rev. 194…"]⟩,
  ⟨"89", "Specifie…", true, ["- spent"]⟩,
  ⟨"9", "Lough Ne…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .spent, .local, .expired, .revocationRecorded, .local, .local, .spent, .spent, .spent, .revocationRecorded, .local, .spent, .spent, .revocationRecorded, .local, .revocationRecorded, .spent, .spent, .local, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .local, .local, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent] := by decide +kernel

example : compare "53" "54" = .lt := by decide +kernel

