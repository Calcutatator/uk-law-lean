import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"68", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"69", "Tillage …", true, ["- expired"]⟩,
  ⟨"7", "King's S…", true, ["- expired"]⟩,
  ⟨"70", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"71", "Drainage…", true, ["- rev. 194…"]⟩,
  ⟨"72", "Increase…", true, ["- rev. 195…"]⟩,
  ⟨"73", "Increase…", true, ["- rev. 194…"]⟩,
  ⟨"74", "Housing …", true, ["- spent"]⟩,
  ⟨"75", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"76", "Prisons …", true, ["- rev. 195…"]⟩,
  ⟨"77", "Fire Wat…", true, ["- spent"]⟩,
  ⟨"78", "Scutch M…", true, ["- rev. 194…"]⟩,
  ⟨"79", "Local", true, []⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Grass Se…", true, ["- rev. 194…"]⟩,
  ⟨"81", "Reinstat…", true, ["- spent"]⟩,
  ⟨"82", "Public S…", true, ["- spent"]⟩,
  ⟨"83", "Unemploy…", true, ["- spent"]⟩,
  ⟨"84", "National…", true, ["- spent"]⟩,
  ⟨"85", "Malone T…", true, ["- rev. 194…"]⟩,
  ⟨"86", "Non-Cont…", true, ["- spent"]⟩,
  ⟨"87", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"88", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"89", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"9", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"90", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"91", "Teachers…", true, ["- spent"]⟩,
  ⟨"92", "Teachers…", true, ["- spent"]⟩,
  ⟨"93", "Teachers…", true, ["- spent"]⟩,
  ⟨"94", "Bacon In…", true, ["- expired"]⟩,
  ⟨"95", "Furnitur…", true, ["- rev. 194…"]⟩,
  ⟨"96", "Utility …", true, ["- rev. 194…"]⟩,
  ⟨"97", "Domestic…", true, ["- rev. 194…"]⟩,
  ⟨"98", "National…", true, ["- spent"]⟩,
  ⟨"99", "Unemploy…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.expired, .expired, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded, .spent, .revocationRecorded, .local, .local, .revocationRecorded, .spent, .spent, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent] := by decide +kernel

example : compare "67" "68" = .lt := by decide +kernel

