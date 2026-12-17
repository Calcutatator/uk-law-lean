import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"3", "Road and…", true, ["- expired"]⟩,
  ⟨"30", "Nursery …", true, ["- rev. 194…"]⟩,
  ⟨"31", "Summary …", true, ["- spent"]⟩,
  ⟨"32", "Agricult…", true, ["- rev. 196…"]⟩,
  ⟨"33", "Local", true, []⟩,
  ⟨"34", "Unemploy…", true, ["- spent"]⟩,
  ⟨"35", "Local", true, []⟩,
  ⟨"36", "King's S…", true, ["- expired"]⟩,
  ⟨"37", "Secondar…", true, ["- rev. 193…"]⟩,
  ⟨"38", "Evening …", true, ["- rev. 194…"]⟩,
  ⟨"39", "Unemploy…", true, ["- spent"]⟩,
  ⟨"4", "Local", true, []⟩,
  ⟨"40", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"41", "Local Ca…", true, ["- rev. 194…"]⟩,
  ⟨"42", "Unemploy…", true, ["- spent"]⟩,
  ⟨"43", "Unemploy…", true, ["- spent"]⟩,
  ⟨"44", "Local", true, []⟩,
  ⟨"45", "Measurin…", true, ["- rev. 196…"]⟩,
  ⟨"46", "Pig Indu…", true, ["- spent"]⟩,
  ⟨"47", "Local", true, []⟩,
  ⟨"48", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"49", "Contribu…", true, ["- rev. 194…"]⟩,
  ⟨"5", "Local", true, []⟩,
  ⟨"50", "Unemploy…", true, ["- spent"]⟩,
  ⟨"51", "Road and…", true, ["- expired"]⟩,
  ⟨"52", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"53", "Public H…", true, ["- rev. SI …"]⟩,
  ⟨"54", "Ancient …", true, ["- spent"]⟩,
  ⟨"55", "Local", true, []⟩,
  ⟨"56", "Horse Br…", true, ["- spent"]⟩,
  ⟨"57", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"58", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"59", "Unemploy…", true, ["- spent"]⟩,
  ⟨"6", "Rates of…", true, ["- rev. 193…"]⟩,
  ⟨"60", "Road and…", true, ["- expired"]⟩,
  ⟨"61", "Motor Ve…", true, ["- spent"]⟩,
  ⟨"62", "Pigs Mar…", true, ["- rev. 193…"]⟩,
  ⟨"63", "Ancient …", true, ["- rev. 197…"]⟩,
  ⟨"64", "New Indu…", true, ["- rev. 193…"]⟩,
  ⟨"65", "Marketin…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.expired, .revocationRecorded, .spent, .revocationRecorded, .local, .spent, .local, .expired, .revocationRecorded, .revocationRecorded, .spent, .local, .revocationRecorded, .revocationRecorded, .spent, .spent, .local, .revocationRecorded, .spent, .local, .revocationRecorded, .revocationRecorded, .local, .spent, .expired, .expired, .revocationRecorded, .spent, .local, .spent, .revocationRecorded, .expired, .spent, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent] := by decide +kernel

example : compare "29" "3" = .lt := by decide +kernel

