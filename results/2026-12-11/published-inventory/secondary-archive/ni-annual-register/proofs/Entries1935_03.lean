import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"66", "Dairies,…", true, ["- spent"]⟩,
  ⟨"67", "Workmen'…", false, ["Am. - 19…"]⟩,
  ⟨"68", "National…", true, ["- rev. 193…"]⟩,
  ⟨"69", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"7", "Local", true, []⟩,
  ⟨"70", "Technica…", true, ["- rev. 193…"]⟩,
  ⟨"71", "Urban Di…", true, ["- rev. 194…"]⟩,
  ⟨"72", "Unions a…", true, ["- rev. 194…"]⟩,
  ⟨"73", "Local", true, []⟩,
  ⟨"74", "Pigs Mar…", false, ["Am. - 19…"]⟩,
  ⟨"75", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"76", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"77", "Workmen'…", true, ["- spent"]⟩,
  ⟨"78", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"79", "Local", true, []⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Unemploy…", true, ["- spent"]⟩,
  ⟨"81", "Workmen'…", true, ["- spent"]⟩,
  ⟨"82", "Local", true, []⟩,
  ⟨"83", "Unemploy…", true, ["- spent"]⟩,
  ⟨"84", "Local", true, []⟩,
  ⟨"85", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"86", "Black Sc…", true, ["- rev. 195…"]⟩,
  ⟨"87", "Importat…", true, ["- rev. 194…"]⟩,
  ⟨"88", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"89", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"9", "Unemploy…", true, ["- spent"]⟩,
  ⟨"90", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"91", "Local Ca…", true, ["- spent"]⟩,
  ⟨"92", "Road Veh…", true, ["- rev. 193…"]⟩,
  ⟨"93", "Pigs Mar…", true, ["- spent"]⟩,
  ⟨"94", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"95", "Local", true, []⟩,
  ⟨"96", "Land Pur…", true, ["- rev. 195…"]⟩,
  ⟨"97", "Local Go…", true, ["- spent"]⟩,
  ⟨"98", "Intoxica…", true, ["- expired"]⟩,
  ⟨"99", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .expired, .revocationRecorded, .spent, .revocationRecorded, .local, .local, .spent, .spent, .local, .spent, .local, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .expired, .local, .revocationRecorded, .spent, .expired, .local] := by decide +kernel

example : compare "65" "66" = .lt := by decide +kernel

