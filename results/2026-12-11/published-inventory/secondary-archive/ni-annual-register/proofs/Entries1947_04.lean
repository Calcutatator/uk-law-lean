import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"53", "Hat Cap …", true, ["- rev. 195…"]⟩,
  ⟨"54", "Ulster S…", true, ["- rev. 195…"]⟩,
  ⟨"55", "Ulster S…", true, ["- rev. 195…"]⟩,
  ⟨"56", "Aerated …", true, ["- spent"]⟩,
  ⟨"57", "Unemploy…", true, ["- spent"]⟩,
  ⟨"58", "Importat…", true, ["- rev. 195…"]⟩,
  ⟨"59", "National…", true, ["- spent"]⟩,
  ⟨"6", "Injury W…", true, ["- rev. 195…"]⟩,
  ⟨"60", "Shops Re…", false, []⟩,
  ⟨"61", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"62", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"63", "Health a…", true, ["- spent"]⟩,
  ⟨"64", "Public H…", true, ["- spent"]⟩,
  ⟨"65", "Public H…", true, ["- spent"]⟩,
  ⟨"66", "Drainage…", true, ["- spent"]⟩,
  ⟨"67", "Local", true, []⟩,
  ⟨"68", "Local", true, []⟩,
  ⟨"69", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"7", "Local", true, []⟩,
  ⟨"70", "Colerain…", true, ["- spent"]⟩,
  ⟨"71", "Order pr…", false, []⟩,
  ⟨"72", "National…", true, ["- spent"]⟩,
  ⟨"73", "Mid-Antr…", true, ["- spent"]⟩,
  ⟨"74", "Rye Gras…", true, ["- expired"]⟩,
  ⟨"75", "Rye Gras…", true, ["- expired"]⟩,
  ⟨"76", "National…", true, ["- spent"]⟩,
  ⟨"77", "Dressmak…", true, ["- rev. 194…"]⟩,
  ⟨"78", "Control …", true, ["- rev. 196…"]⟩,
  ⟨"79", "Increase…", true, ["- rev. 195…"]⟩,
  ⟨"8", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"80", "Import o…", true, ["- rev. 195…"]⟩,
  ⟨"81", "Motor Ve…", true, ["- expired"]⟩,
  ⟨"82", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"83", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"84", "Fire Ser…", true, ["- spent"]⟩,
  ⟨"85", "Dangerou…", true, ["- spent"]⟩,
  ⟨"86", "National…", true, ["- spent"]⟩,
  ⟨"87", "Fire Ser…", true, ["- rev. 194…"]⟩,
  ⟨"88", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"89", "Secondar…", true, ["- rev. 194…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .local, .local, .expired, .local, .spent, .noClassifiedEnding, .spent, .spent, .expired, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "52" "53" = .lt := by decide +kernel

