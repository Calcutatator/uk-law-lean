import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"3", "Gas: Rat…", true, ["- expired"]⟩,
  ⟨"30", "Local", true, []⟩,
  ⟨"31", "Diseases…", true, ["- spent"]⟩,
  ⟨"32", "Pig Indu…", true, ["- spent"]⟩,
  ⟨"33", "Bacon Ma…", true, ["- spent"]⟩,
  ⟨"34", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"35", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"36", "Local", true, []⟩,
  ⟨"37", "Road Veh…", true, ["- rev. 193…"]⟩,
  ⟨"38", "County C…", true, ["- spent"]⟩,
  ⟨"39", "Bovine T…", true, ["- rev. 199…"]⟩,
  ⟨"4", "Local", true, []⟩,
  ⟨"40", "Workmen'…", true, ["- spent"]⟩,
  ⟨"41", "Workmen'…", true, ["- spent"]⟩,
  ⟨"42", "Workmen'…", true, ["- spent"]⟩,
  ⟨"43", "Electric…", true, ["- spent"]⟩,
  ⟨"44", "Local", true, []⟩,
  ⟨"45", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"46", "Wild Bir…", true, ["- rev. 196…"]⟩,
  ⟨"47", "Secondar…", true, ["- rev. 193…"]⟩,
  ⟨"48", "Local Au…", true, ["- rev. 196…"]⟩,
  ⟨"49", "Roads Im…", true, ["- spent"]⟩,
  ⟨"5", "Marketin…", false, []⟩,
  ⟨"50", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"51", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"52", "Anthrax …", true, ["- rev. 196…"]⟩,
  ⟨"53", "Cellulos…", true, ["- rev. 197…"]⟩,
  ⟨"54", "Local", true, []⟩,
  ⟨"55", "Poisons …", true, ["- spent"]⟩,
  ⟨"56", "General …", true, ["- spent"]⟩,
  ⟨"57", "Unemploy…", true, ["- spent"]⟩,
  ⟨"58", "Electric…", true, ["- spent"]⟩,
  ⟨"59", "Local", true, []⟩,
  ⟨"6", "Local", true, []⟩,
  ⟨"60", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"61", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"62", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"63", "Pig Mark…", true, ["- spent"]⟩,
  ⟨"64", "King's S…", true, ["- expired"]⟩,
  ⟨"65", "Dangerou…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.expired, .local, .spent, .spent, .spent, .revocationRecorded, .expired, .local, .revocationRecorded, .spent, .revocationRecorded, .local, .spent, .spent, .spent, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .expired, .expired, .revocationRecorded, .revocationRecorded, .local, .spent, .spent, .spent, .spent, .local, .local, .expired, .spent, .spent, .spent, .expired, .spent] := by decide +kernel

example : compare "29" "3" = .lt := by decide +kernel

