import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Teachers…", true, ["- spent"]⟩,
  ⟨"136", "Teachers…", true, ["- spent"]⟩,
  ⟨"137", "Air Raid…", true, ["- spent"]⟩,
  ⟨"138", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"139", "Chrysant…", true, ["- rev. 193…"]⟩,
  ⟨"14", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"140", "Fruit Tr…", true, ["- rev. 198…"]⟩,
  ⟨"141", "National…", true, ["- spent"]⟩,
  ⟨"142", "Road and…", true, ["- expired"]⟩,
  ⟨"143", "National…", true, ["- spent"]⟩,
  ⟨"144", "Contribu…", true, ["- spent"]⟩,
  ⟨"145", "Contribu…", true, ["- spent"]⟩,
  ⟨"146", "Contribu…", true, ["- spent"]⟩,
  ⟨"147", "Contribu…", true, ["- spent"]⟩,
  ⟨"148", "Contribu…", true, ["- spent"]⟩,
  ⟨"15", "Local Go…", true, ["- spent"]⟩,
  ⟨"16", "Marketin…", true, ["- expired"]⟩,
  ⟨"17", "Marketin…", true, ["- expired"]⟩,
  ⟨"18", "Marketin…", true, ["- expired"]⟩,
  ⟨"19", "Marketin…", true, ["- expired"]⟩,
  ⟨"2", "Rate of …", true, ["- expired"]⟩,
  ⟨"20", "Marketin…", true, ["- expired"]⟩,
  ⟨"21", "Marketin…", true, ["- expired"]⟩,
  ⟨"22", "Marketin…", true, ["- expired"]⟩,
  ⟨"23", "Marketin…", true, ["- expired"]⟩,
  ⟨"24", "Marketin…", true, ["- expired"]⟩,
  ⟨"25", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"26", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"27", "Unemploy…", true, ["- spent"]⟩,
  ⟨"28", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"29", "National…", true, ["- spent"]⟩,
  ⟨"3", "Foreign …", true, ["- rev. 193…"]⟩,
  ⟨"30", "King's S…", true, ["- expired"]⟩,
  ⟨"31", "Marketin…", true, ["- spent"]⟩,
  ⟨"32", "Valuatio…", true, ["- spent"]⟩,
  ⟨"33", "Unemploy…", true, ["- spent"]⟩,
  ⟨"34", "Unemploy…", true, ["- spent"]⟩,
  ⟨"35", "Contribu…", true, ["- spent"]⟩,
  ⟨"36", "Foreign …", true, ["- spent"]⟩,
  ⟨"37", "Pharmacy…", true, ["- rev. 194…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .spent, .spent, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .spent, .spent, .spent, .spent, .spent, .spent, .spent, .expired, .expired, .expired, .expired, .expired, .expired, .expired, .expired, .expired, .expired, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .expired, .spent, .spent, .spent, .spent, .spent, .spent, .revocationRecorded] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

