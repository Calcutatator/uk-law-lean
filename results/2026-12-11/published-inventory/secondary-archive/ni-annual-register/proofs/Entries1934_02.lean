import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"53", "Mines (W…", true, ["- spent"]⟩,
  ⟨"54", "Local Go…", true, ["- spent"]⟩,
  ⟨"55", "Petroleu…", true, ["- rev. 194…"]⟩,
  ⟨"56", "National…", true, ["- rev. 193…"]⟩,
  ⟨"57", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"58", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"59", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"6", "Local", true, []⟩,
  ⟨"60", "Public B…", true, ["- spent"]⟩,
  ⟨"61", "Electric…", true, ["- spent"]⟩,
  ⟨"62", "Milk (Eq…", true, ["- spent"]⟩,
  ⟨"63", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"64", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"65", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"66", "Intoxica…", true, ["- expired"]⟩,
  ⟨"67", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"68", "Road Veh…", true, ["- rev. 195…"]⟩,
  ⟨"69", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"7", "Local", true, []⟩,
  ⟨"70", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"71", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"72", "Unemploy…", true, ["- spent"]⟩,
  ⟨"73", "Represen…", true, ["- spent"]⟩,
  ⟨"74", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"75", "Poor Law…", true, ["- spent"]⟩,
  ⟨"76", "Local", true, []⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"79", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Joint Mi…", true, ["- expired"]⟩,
  ⟨"81", "Malone T…", true, ["- rev. 193…"]⟩,
  ⟨"82", "Butter a…", true, ["- rev. 193…"]⟩,
  ⟨"83", "Goods Ve…", true, ["- rev. 195…"]⟩,
  ⟨"84", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"85", "Importat…", true, ["- rev. 193…"]⟩,
  ⟨"86", "Joint Mi…", true, ["- expired"]⟩,
  ⟨"87", "Motor Ca…", true, ["- rev. 195…"]⟩,
  ⟨"88", "Joint Mi…", true, ["- expired"]⟩,
  ⟨"89", "Pigs Mar…", false, ["Am. - 19…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .spent, .local, .spent, .spent, .spent, .spent, .revocationRecorded, .spent, .local, .local, .revocationRecorded, .revocationRecorded, .local, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .expired, .noClassifiedEnding] := by decide +kernel

example : compare "52" "53" = .lt := by decide +kernel

