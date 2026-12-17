import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Parliame…", true, ["- expired"]⟩,
  ⟨"136", "Local", true, []⟩,
  ⟨"137", "Local", true, []⟩,
  ⟨"138", "Local", true, []⟩,
  ⟨"139", "National…", true, ["- rev. 193…"]⟩,
  ⟨"14", "Teachers…", true, ["- spent"]⟩,
  ⟨"140", "Local Au…", true, ["- rev. 194…"]⟩,
  ⟨"141", "Slaughte…", true, ["- expired"]⟩,
  ⟨"142", "Local", true, []⟩,
  ⟨"143", "Agricult…", true, ["- spent"]⟩,
  ⟨"144", "Local", true, []⟩,
  ⟨"145", "Agricult…", true, ["- rev. 193…"]⟩,
  ⟨"146", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"147", "Unemploy…", true, ["- spent"]⟩,
  ⟨"148", "Unemploy…", true, ["- spent"]⟩,
  ⟨"149", "Superann…", false, []⟩,
  ⟨"15", "Warble F…", true, ["- rev. 196…"]⟩,
  ⟨"150", "Superann…", true, ["- rev. 196…"]⟩,
  ⟨"151", "Motor Ca…", true, ["- rev. 199…"]⟩,
  ⟨"152", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"153", "Eggs, Ma…", true, ["- spent"]⟩,
  ⟨"154", "Revenue …", false, []⟩,
  ⟨"155", "Educatio…", true, ["- spent"]⟩,
  ⟨"156", "Educatio…", true, ["- spent"]⟩,
  ⟨"157", "Educatio…", true, ["- spent"]⟩,
  ⟨"158", "Educatio…", true, ["- spent"]⟩,
  ⟨"159", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"16", "Unemploy…", true, ["- rev. 193…"]⟩,
  ⟨"160", "Local", true, []⟩,
  ⟨"161", "Local", true, []⟩,
  ⟨"162", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"163", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"164", "Local", true, []⟩,
  ⟨"165", "Petty Se…", false, ["Am. - 19…"]⟩,
  ⟨"166", "Local", true, []⟩,
  ⟨"167", "Shift Sy…", false, ["Preamble…", "Sch. I a…"]⟩,
  ⟨"168", "National…", true, ["- rev. 193…"]⟩,
  ⟨"169", "Secondar…", true, ["- rev. 194…"]⟩,
  ⟨"17", "National…", true, ["- rev. 193…"]⟩,
  ⟨"170", "Urban Di…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.expired, .local, .local, .local, .revocationRecorded, .spent, .revocationRecorded, .expired, .local, .spent, .local, .revocationRecorded, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

