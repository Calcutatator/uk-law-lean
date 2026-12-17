import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Unemploy…", true, ["- spent"]⟩,
  ⟨"136", "Local", true, []⟩,
  ⟨"137", "Civil Au…", true, ["- spent"]⟩,
  ⟨"138", "Local", true, []⟩,
  ⟨"139", "Local", true, []⟩,
  ⟨"14", "Local", true, []⟩,
  ⟨"140", "Suppleme…", true, ["- spent"]⟩,
  ⟨"141", "Unemploy…", true, ["- spent"]⟩,
  ⟨"142", "Motor Ca…", true, ["- spent"]⟩,
  ⟨"143", "Contribu…", true, ["- spent"]⟩,
  ⟨"15", "Loans Gu…", true, ["- rev. 195…"]⟩,
  ⟨"16", "Petty Se…", true, ["- rev. 194…"]⟩,
  ⟨"17", "Agricult…", true, ["- rev. 194…"]⟩,
  ⟨"18", "NI 3 per…", true, ["- rev. 195…"]⟩,
  ⟨"19", "NI Loans…", true, ["- spent"]⟩,
  ⟨"2", "Rate of …", true, ["- expired"]⟩,
  ⟨"20", "NI Loans…", true, ["- spent"]⟩,
  ⟨"21", "Local", true, []⟩,
  ⟨"22", "National…", true, ["- spent"]⟩,
  ⟨"23", "Nursery …", true, ["- rev. 194…"]⟩,
  ⟨"24", "Technica…", true, ["- rev. 194…"]⟩,
  ⟨"25", "Ulster 3…", true, ["- rev. 195…"]⟩,
  ⟨"26", "National…", true, ["- spent"]⟩,
  ⟨"27", "Poisons …", true, ["- spent"]⟩,
  ⟨"28", "Public S…", true, ["- rev. 194…"]⟩,
  ⟨"29", "Exported…", true, ["- spent"]⟩,
  ⟨"3", "Local", true, []⟩,
  ⟨"30", "Dyeing a…", true, ["- expired"]⟩,
  ⟨"31", "Local", true, []⟩,
  ⟨"32", "Swine Fe…", true, ["- expired"]⟩,
  ⟨"33", "Food (Ho…", true, ["- expired"]⟩,
  ⟨"34", "Venereal…", true, ["- spent"]⟩,
  ⟨"35", "Local", true, []⟩,
  ⟨"36", "Public S…", true, ["- rev. 194…"]⟩,
  ⟨"37", "Contract…", true, ["- rev. 195…"]⟩,
  ⟨"38", "King's S…", true, ["- expired"]⟩,
  ⟨"39", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"4", "National…", true, ["- spent"]⟩,
  ⟨"40", "Contribu…", true, ["- spent"]⟩,
  ⟨"41", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .local, .spent, .local, .local, .local, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .expired, .spent, .local, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .local, .expired, .local, .expired, .expired, .spent, .local, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .spent, .spent, .local] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

