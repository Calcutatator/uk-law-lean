import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"42", "Road Veh…", true, ["- rev. 194…"]⟩,
  ⟨"43", "Local", true, []⟩,
  ⟨"44", "Local", true, []⟩,
  ⟨"45", "Local", true, []⟩,
  ⟨"46", "Lifting …", true, ["- expired"]⟩,
  ⟨"47", "Preparat…", true, ["- rev. 194…"]⟩,
  ⟨"48", "Local", true, []⟩,
  ⟨"49", "Local", true, []⟩,
  ⟨"5", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"50", "Public S…", true, ["- rev. 194…"]⟩,
  ⟨"51", "Local", true, []⟩,
  ⟨"52", "Food (In…", true, ["- expired"]⟩,
  ⟨"53", "Coal Sup…", true, ["- rev. 195…"]⟩,
  ⟨"54", "Londonde…", true, ["- expired"]⟩,
  ⟨"55", "Belfast …", true, ["- expired"]⟩,
  ⟨"56", "Local", true, []⟩,
  ⟨"57", "Local", true, []⟩,
  ⟨"58", "Vessels …", true, ["- spent"]⟩,
  ⟨"59", "Motor Ve…", true, ["- spent"]⟩,
  ⟨"6", "Swine Fe…", true, ["- expired"]⟩,
  ⟨"60", "National…", true, ["- spent"]⟩,
  ⟨"61", "Civil Au…", true, ["- spent"]⟩,
  ⟨"62", "Public S…", true, ["- spent"]⟩,
  ⟨"63", "Local", true, []⟩,
  ⟨"64", "Coal Sup…", true, ["- rev. 195…"]⟩,
  ⟨"65", "Control …", true, ["- spent"]⟩,
  ⟨"66", "Ryegrass…", true, ["- expired"]⟩,
  ⟨"67", "National…", true, ["- spent"]⟩,
  ⟨"68", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"69", "National…", true, ["- spent"]⟩,
  ⟨"7", "Railways…", true, ["- expired"]⟩,
  ⟨"70", "Lifting …", true, ["- expired"]⟩,
  ⟨"71", "Public H…", true, ["- spent"]⟩,
  ⟨"72", "Control …", true, ["- spent"]⟩,
  ⟨"73", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"74", "Conditio…", true, ["- rev. 195…"]⟩,
  ⟨"75", "Unemploy…", true, ["- spent"]⟩,
  ⟨"76", "National…", true, ["- spent"]⟩,
  ⟨"77", "Intoxica…", true, ["- expired"]⟩,
  ⟨"78", "Sheep Di…", true, ["- expired"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .local, .local, .local, .expired, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .local, .expired, .revocationRecorded, .expired, .expired, .local, .local, .spent, .spent, .expired, .spent, .spent, .spent, .local, .revocationRecorded, .spent, .expired, .spent, .revocationRecorded, .spent, .expired, .expired, .spent, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .expired, .expired] := by decide +kernel

example : compare "41" "42" = .lt := by decide +kernel

