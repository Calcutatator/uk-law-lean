import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"53", "Local", true, []⟩,
  ⟨"54", "Civil Au…", true, ["- rev. 194…"]⟩,
  ⟨"55", "Queen's …", true, ["- expired"]⟩,
  ⟨"56", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"57", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"58", "Local Go…", true, ["- rev. 194…"]⟩,
  ⟨"59", "Unemploy…", true, ["- spent"]⟩,
  ⟨"6", "County B…", true, ["- rev. 194…"]⟩,
  ⟨"60", "National…", true, ["- spent"]⟩,
  ⟨"61", "Civil Au…", true, ["- rev. 194…"]⟩,
  ⟨"62", "Contribu…", true, ["- spent"]⟩,
  ⟨"63", "Public S…", true, ["- rev. 194…"]⟩,
  ⟨"64", "Local", true, []⟩,
  ⟨"65", "Repair o…", true, ["- spent"]⟩,
  ⟨"66", "Lifting …", true, ["- expired"]⟩,
  ⟨"67", "Malone T…", true, ["- rev. 194…"]⟩,
  ⟨"68", "Local", true, []⟩,
  ⟨"69", "Public S…", true, ["- rev. 194…"]⟩,
  ⟨"7", "Unions a…", true, ["- rev. 194…"]⟩,
  ⟨"70", "Public S…", true, ["- rev. 194…"]⟩,
  ⟨"71", "Motor Ca…", true, ["- rev. 194…"]⟩,
  ⟨"72", "Motor Ca…", true, ["- rev. 195…"]⟩,
  ⟨"73", "Public S…", true, ["- rev. 195…"]⟩,
  ⟨"74", "Industri…", true, ["- spent"]⟩,
  ⟨"75", "Friendly…", true, ["- spent"]⟩,
  ⟨"76", "Factorie…", false, []⟩,
  ⟨"77", "Excheque…", true, ["- rev. 195…"]⟩,
  ⟨"78", "Unemploy…", true, ["- spent"]⟩,
  ⟨"79", "Public S…", true, ["- rev. 194…"]⟩,
  ⟨"8", "Urban Di…", true, ["- rev. 194…"]⟩,
  ⟨"80", "Local", true, []⟩,
  ⟨"81", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"82", "Suppleme…", true, ["- rev. 194…"]⟩,
  ⟨"83", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"84", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"85", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"86", "Unemploy…", true, ["- spent"]⟩,
  ⟨"87", "Butter a…", true, ["- spent"]⟩,
  ⟨"88", "Unemploy…", true, ["- spent"]⟩,
  ⟨"89", "Suppleme…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .revocationRecorded, .expired, .expired, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .local, .spent, .expired, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .spent, .spent, .spent] := by decide +kernel

example : compare "52" "53" = .lt := by decide +kernel

