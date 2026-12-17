import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"41", "Local", true, []⟩,
  ⟨"42", "Local", true, []⟩,
  ⟨"43", "Local", true, []⟩,
  ⟨"44", "Local", true, []⟩,
  ⟨"45", "Local", true, []⟩,
  ⟨"46", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"47", "Civil Au…", true, ["- spent"]⟩,
  ⟨"48", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"49", "Local", true, []⟩,
  ⟨"5", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"50", "Labourer…", true, ["- spent"]⟩,
  ⟨"51", "Poor Law…", true, ["- spent"]⟩,
  ⟨"52", "Public H…", true, ["- rev. 197…"]⟩,
  ⟨"53", "Road Veh…", true, ["- expired"]⟩,
  ⟨"54", "Local", true, []⟩,
  ⟨"55", "Butter a…", true, ["- rev. 194…"]⟩,
  ⟨"56", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"57", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"58", "Local Go…", true, ["- spent"]⟩,
  ⟨"59", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"6", "Local", true, []⟩,
  ⟨"60", "Unemploy…", true, ["- spent"]⟩,
  ⟨"61", "Unemploy…", true, ["- rev. 194…"]⟩,
  ⟨"62", "Technica…", true, ["- rev. 196…"]⟩,
  ⟨"63", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"64", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"65", "Grey Squ…", false, []⟩,
  ⟨"66", "Local", true, []⟩,
  ⟨"67", "Local", true, []⟩,
  ⟨"68", "Local", true, []⟩,
  ⟨"69", "Local", true, []⟩,
  ⟨"7", "Local", true, []⟩,
  ⟨"70", "Goods Ve…", true, ["- rev. 195…"]⟩,
  ⟨"71", "Butter a…", true, ["- rev. 194…"]⟩,
  ⟨"72", "Public S…", true, ["- rev. 195…"]⟩,
  ⟨"73", "Canals a…", true, ["- spent"]⟩,
  ⟨"74", "Local", true, []⟩,
  ⟨"75", "Motor Ve…", true, ["- rev. 195…"]⟩,
  ⟨"76", "Local", true, []⟩,
  ⟨"77", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .local, .local, .local, .local, .revocationRecorded, .spent, .revocationRecorded, .local, .expired, .spent, .spent, .revocationRecorded, .expired, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .local, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .local, .local, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .revocationRecorded, .local, .local] := by decide +kernel

example : compare "40" "41" = .lt := by decide +kernel

