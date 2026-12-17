import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Local", true, []⟩,
  ⟨"136", "Local", true, []⟩,
  ⟨"137", "Public H…", true, ["- spent"]⟩,
  ⟨"138", "Sale of …", true, ["- rev. 198…"]⟩,
  ⟨"139", "Local", true, []⟩,
  ⟨"14", "Labourer…", true, ["- spent"]⟩,
  ⟨"140", "Local", true, []⟩,
  ⟨"141", "Local", true, []⟩,
  ⟨"142", "County C…", true, ["- spent"]⟩,
  ⟨"143", "Compensa…", true, ["- spent"]⟩,
  ⟨"144", "Public S…", true, ["- spent"]⟩,
  ⟨"145", "Public S…", true, ["- rev. 195…"]⟩,
  ⟨"146", "Aldermen…", true, ["- rev. 194…"]⟩,
  ⟨"147", "Destruct…", true, ["- rev. 193…"]⟩,
  ⟨"148", "Local", true, []⟩,
  ⟨"149", "Local", true, []⟩,
  ⟨"15", "Drainage…", true, ["- spent"]⟩,
  ⟨"150", "Sale of …", true, ["- spent"]⟩,
  ⟨"151", "Public H…", true, ["- spent"]⟩,
  ⟨"152", "Public H…", true, ["- spent"]⟩,
  ⟨"16", "Royal Ul…", true, ["- rev. 192…"]⟩,
  ⟨"17", "Importat…", true, ["- rev. 192…"]⟩,
  ⟨"18", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"19", "Jury Law…", true, ["- spent"]⟩,
  ⟨"2", "Local", true, []⟩,
  ⟨"20", "Jury Law…", true, ["- spent"]⟩,
  ⟨"21", "Local", true, []⟩,
  ⟨"22", "Trade Sc…", true, ["- rev. 194…"]⟩,
  ⟨"23", "Educatio…", true, ["- rev. 192…"]⟩,
  ⟨"24", "Payment …", true, ["- rev. 193…"]⟩,
  ⟨"25", "Technolo…", true, ["- rev. 195…"]⟩,
  ⟨"26", "Secondar…", true, ["- rev. 192…"]⟩,
  ⟨"27", "Weights …", true, ["- rev. 196…"]⟩,
  ⟨"28", "Local", true, []⟩,
  ⟨"29", "Local", true, []⟩,
  ⟨"3", "Gas, Rat…", true, ["- expired"]⟩,
  ⟨"30", "Housing,…", true, ["- expired"]⟩,
  ⟨"31", "Educatio…", true, ["- rev. 193…"]⟩,
  ⟨"32", "National…", true, ["- spent"]⟩,
  ⟨"33", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .local, .spent, .revocationRecorded, .local, .spent, .local, .local, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .expired, .expired, .revocationRecorded, .spent, .local] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

