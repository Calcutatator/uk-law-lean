import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"66", "Intoxica…", true, ["- expired"]⟩,
  ⟨"67", "Local", true, []⟩,
  ⟨"68", "Local", true, []⟩,
  ⟨"69", "Malone T…", true, ["- rev. 193…"]⟩,
  ⟨"7", "Movement…", true, ["- rev. 195…"]⟩,
  ⟨"70", "Local Go…", true, ["- expired"]⟩,
  ⟨"71", "Local Go…", true, ["- expired"]⟩,
  ⟨"72", "Unemploy…", true, ["- spent"]⟩,
  ⟨"73", "National…", true, ["- spent"]⟩,
  ⟨"74", "Agricult…", true, ["- spent"]⟩,
  ⟨"75", "Local", true, []⟩,
  ⟨"76", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"77", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"78", "Milk (Gr…", true, ["- rev. 193…"]⟩,
  ⟨"79", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"8", "Superann…", true, ["- spent"]⟩,
  ⟨"80", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"81", "Local", true, []⟩,
  ⟨"82", "Local Go…", true, ["- spent"]⟩,
  ⟨"83", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"84", "Residuar…", true, ["- rev. 194…"]⟩,
  ⟨"85", "Unemploy…", true, ["- spent"]⟩,
  ⟨"86", "Parliame…", true, ["- expired"]⟩,
  ⟨"87", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"88", "Joint Mi…", true, ["- spent"]⟩,
  ⟨"89", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"9", "Local", true, []⟩,
  ⟨"90", "Local", true, []⟩,
  ⟨"91", "Local", true, []⟩,
  ⟨"92", "Local", true, []⟩,
  ⟨"93", "Contribu…", true, ["- spent"]⟩,
  ⟨"94", "Contribu…", true, ["- spent"]⟩,
  ⟨"95", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"96", "Poor Law…", true, ["- spent"]⟩,
  ⟨"97", "Dangerou…", true, ["- spent"]⟩,
  ⟨"98", "Local", true, []⟩,
  ⟨"99", "Petty Se…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.expired, .local, .local, .revocationRecorded, .revocationRecorded, .expired, .expired, .spent, .spent, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .local, .spent, .revocationRecorded, .revocationRecorded, .spent, .expired, .revocationRecorded, .spent, .revocationRecorded, .local, .local, .local, .local, .spent, .spent, .expired, .spent, .spent, .local, .spent] := by decide +kernel

example : compare "65" "66" = .lt := by decide +kernel

