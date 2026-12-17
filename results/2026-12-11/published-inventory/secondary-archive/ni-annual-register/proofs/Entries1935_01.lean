import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Summary …", true, ["- spent"]⟩,
  ⟨"136", "Summary …", true, ["- spent"]⟩,
  ⟨"137", "Unemploy…", true, ["- spent"]⟩,
  ⟨"138", "Local", true, []⟩,
  ⟨"139", "Unemploy…", true, ["- spent"]⟩,
  ⟨"14", "Unemploy…", true, ["- rev. 194…"]⟩,
  ⟨"140", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"141", "Parliame…", true, ["- expired"]⟩,
  ⟨"142", "Dispensa…", true, ["- spent"]⟩,
  ⟨"143", "Technica…", true, ["- rev. 193…"]⟩,
  ⟨"144", "Appointm…", true, ["- rev. 195…"]⟩,
  ⟨"145", "NI Trans…", true, ["- spent"]⟩,
  ⟨"146", "Pigs Mar…", true, ["- expired"]⟩,
  ⟨"147", "Pig Mark…", true, ["- spent"]⟩,
  ⟨"148", "Dangerou…", true, ["- rev. 194…"]⟩,
  ⟨"149", "Local", true, []⟩,
  ⟨"15", "Unemploy…", true, ["- spent"]⟩,
  ⟨"150", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"151", "Road and…", true, ["- expired"]⟩,
  ⟨"152", "Census o…", true, ["- spent"]⟩,
  ⟨"153", "Pigs Mar…", true, ["- rev. 193…"]⟩,
  ⟨"154", "Local", true, []⟩,
  ⟨"155", "Black Sc…", true, ["- rev. 195…"]⟩,
  ⟨"156", "Local", true, []⟩,
  ⟨"157", "Importat…", true, ["- rev. 193…"]⟩,
  ⟨"16", "Unemploy…", true, ["- spent"]⟩,
  ⟨"17", "Pigs Mar…", true, ["- rev. 193…"]⟩,
  ⟨"18", "Marketin…", true, ["- spent"]⟩,
  ⟨"19", "Valuatio…", true, ["- spent"]⟩,
  ⟨"2", "Local", true, []⟩,
  ⟨"20", "General …", true, ["- spent"]⟩,
  ⟨"21", "Annual R…", true, ["- spent"]⟩,
  ⟨"22", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"23", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"24", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"25", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"26", "Local", true, []⟩,
  ⟨"27", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"28", "Motor Ca…", true, ["- rev. 194…"]⟩,
  ⟨"29", "Unemploy…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .spent, .spent, .local, .spent, .revocationRecorded, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .spent, .expired, .spent, .revocationRecorded, .local, .spent, .revocationRecorded, .expired, .spent, .revocationRecorded, .local, .revocationRecorded, .local, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .local, .spent, .spent, .revocationRecorded, .spent, .spent, .spent, .local, .revocationRecorded, .revocationRecorded, .spent] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

