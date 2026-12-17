import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Contribu…", true, ["- spent"]⟩,
  ⟨"136", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"137", "Contribu…", true, ["- spent"]⟩,
  ⟨"138", "Local", true, []⟩,
  ⟨"139", "Local", true, []⟩,
  ⟨"14", "Importat…", true, ["- rev. 196…"]⟩,
  ⟨"140", "Contribu…", true, ["- spent"]⟩,
  ⟨"141", "Summary …", true, ["- spent"]⟩,
  ⟨"142", "Petty Se…", true, ["- spent"]⟩,
  ⟨"143", "Local", true, []⟩,
  ⟨"144", "Non-Cont…", true, ["- rev. 194…"]⟩,
  ⟨"145", "National…", true, ["- spent"]⟩,
  ⟨"146", "Local", true, []⟩,
  ⟨"147", "Road and…", true, ["- expired"]⟩,
  ⟨"148", "Unemploy…", true, ["- spent"]⟩,
  ⟨"149", "Unemploy…", true, ["- spent"]⟩,
  ⟨"15", "Sheep Di…", true, ["- rev. 193…"]⟩,
  ⟨"150", "Marketin…", true, ["- expired"]⟩,
  ⟨"151", "Marketin…", true, ["- expired"]⟩,
  ⟨"152", "Marketin…", true, ["- expired"]⟩,
  ⟨"153", "Marketin…", true, ["- expired"]⟩,
  ⟨"154", "Marketin…", true, ["- expired"]⟩,
  ⟨"155", "Marketin…", true, ["- expired"]⟩,
  ⟨"156", "Civil Au…", true, ["- rev. 194…"]⟩,
  ⟨"157", "Butter a…", true, ["- rev. 193…"]⟩,
  ⟨"16", "Sea-Fish…", true, ["- rev. 196…"]⟩,
  ⟨"17", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"18", "Nursery …", true, ["- expired"]⟩,
  ⟨"19", "Pigs Mar…", true, ["- rev.1937…"]⟩,
  ⟨"2", "Gas O: R…", true, ["- expired"]⟩,
  ⟨"20", "Importat…", true, ["- rev.1939…"]⟩,
  ⟨"21", "District…", true, ["- spent"]⟩,
  ⟨"22", "Road Tra…", true, ["- rev. 195…"]⟩,
  ⟨"23", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"24", "Local", true, []⟩,
  ⟨"25", "Local", true, []⟩,
  ⟨"26", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"27", "Unemploy…", true, ["- spent"]⟩,
  ⟨"28", "Butter a…", true, ["- rev. 194…"]⟩,
  ⟨"29", "Technica…", true, ["- rev. 193…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .revocationRecorded, .spent, .local, .local, .revocationRecorded, .spent, .spent, .spent, .local, .revocationRecorded, .spent, .local, .expired, .spent, .spent, .revocationRecorded, .expired, .expired, .expired, .expired, .expired, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .italicWithoutClassifiedEnding, .expired, .italicWithoutClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .local, .local, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

