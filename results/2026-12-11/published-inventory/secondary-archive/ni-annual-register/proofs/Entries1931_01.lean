import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Marketin…", true, ["- rev. 193…"]⟩,
  ⟨"136", "Parliame…", true, ["- expired"]⟩,
  ⟨"137", "Heavy Mo…", true, ["- spent"]⟩,
  ⟨"138", "Unemploy…", true, ["- spent"]⟩,
  ⟨"139", "Agricult…", true, ["- rev. 193…"]⟩,
  ⟨"14", "Urban Di…", true, ["- rev. 194…"]⟩,
  ⟨"140", "National…", true, ["- rev. 193…"]⟩,
  ⟨"141", "National…", true, ["- rev. 193…"]⟩,
  ⟨"142", "NI Elect…", true, ["- spent"]⟩,
  ⟨"143", "Unemploy…", true, ["- spent"]⟩,
  ⟨"144", "Electric…", true, ["- spent"]⟩,
  ⟨"145", "National…", true, ["- spent"]⟩,
  ⟨"146", "National…", true, ["- spent"]⟩,
  ⟨"147", "Educatio…", true, ["- rev. 194…"]⟩,
  ⟨"148", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"149", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"15", "Animals …", false, []⟩,
  ⟨"150", "Unemploy…", true, ["- spent"]⟩,
  ⟨"151", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"152", "Economy …", true, ["- spent"]⟩,
  ⟨"16", "Fisherie…", true, ["- rev. 197…"]⟩,
  ⟨"17", "Local", true, []⟩,
  ⟨"18", "Local", true, []⟩,
  ⟨"19", "Parliame…", true, ["- rev. 194…"]⟩,
  ⟨"2", "Gas: Rat…", true, ["- expired"]⟩,
  ⟨"20", "Pension …", true, ["- rev. 193…"]⟩,
  ⟨"21", "Workmen'…", false, ["Am. - 19…"]⟩,
  ⟨"22", "Building…", true, ["- 1948 No.…"]⟩,
  ⟨"23", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"24", "Cinemato…", true, ["- rev. 196…"]⟩,
  ⟨"25", "Salaries…", true, ["- rev. 193…"]⟩,
  ⟨"26", "Reserve …", true, ["- rev. 194…"]⟩,
  ⟨"27", "Local", true, []⟩,
  ⟨"28", "Measurin…", true, ["- rev. 196…"]⟩,
  ⟨"29", "Heavy Mo…", true, ["- spent"]⟩,
  ⟨"3", "Local", true, []⟩,
  ⟨"30", "Measurin…", true, ["- rev. 195…"]⟩,
  ⟨"31", "Local", true, []⟩,
  ⟨"32", "Local", true, []⟩,
  ⟨"33", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .expired, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .revocationRecorded, .local, .local, .revocationRecorded, .expired, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .spent, .local, .revocationRecorded, .local, .local, .local] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

