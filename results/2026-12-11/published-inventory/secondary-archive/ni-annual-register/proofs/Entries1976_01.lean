import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Industri…", true, ["- spent"]⟩,
  ⟨"136", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"137", "Seed Pot…", true, ["- spent"]⟩,
  ⟨"138", "Extra-te…", false, []⟩,
  ⟨"139", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"14", "Heating,…", false, []⟩,
  ⟨"140", "Marketin…", true, ["- rev. 198…"]⟩,
  ⟨"141", "Institut…", true, ["- rev. 198…"]⟩,
  ⟨"142", "Amendmen…", true, []⟩,
  ⟨"143", "Water (T…", false, ["- rev. 197…"]⟩,
  ⟨"144", "Zoonoses…", true, ["- rev. 199…"]⟩,
  ⟨"145", "Registra…", true, ["- rev. 197…"]⟩,
  ⟨"146", "Lands Tr…", false, ["Am. - 19…", "Forms AC…", "Rule 2 a…", "Rule 5 a…", "Rules A1…", "Rule A11…", "Pt. VII …", "Sch. 1 f…", "Sch. 2 a…", "Sch. 2 s…"]⟩,
  ⟨"147", "Local", true, []⟩,
  ⟨"148", "Family A…", false, []⟩,
  ⟨"149", "Fishing …", false, ["- rev. wit…"]⟩,
  ⟨"15", "Cream (A…", false, []⟩,
  ⟨"150", "Local", true, []⟩,
  ⟨"151", "Social S…", true, []⟩,
  ⟨"152", "Weights …", true, ["- rev. 197…"]⟩,
  ⟨"153", "Occupati…", true, ["- rev. 198…"]⟩,
  ⟨"154", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"155", "Weights …", true, ["- rev. 199…"]⟩,
  ⟨"156", "Insuranc…", false, ["- rev. wit…"]⟩,
  ⟨"157", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"158", "Local", true, []⟩,
  ⟨"159", "Local", true, []⟩,
  ⟨"16", "Local Go…", true, ["- rev. 197…"]⟩,
  ⟨"160", "Local", true, []⟩,
  ⟨"161", "Industri…", false, []⟩,
  ⟨"162", "Industri…", false, []⟩,
  ⟨"163", "Industri…", false, []⟩,
  ⟨"164", "Family I…", false, ["- rev. 197…"]⟩,
  ⟨"165", "Specifie…", false, ["- rev. 200…"]⟩,
  ⟨"166", "Colleges…", false, ["- rev. 199…"]⟩,
  ⟨"167", "Industri…", false, []⟩,
  ⟨"168", "Industri…", false, []⟩,
  ⟨"169", "Industri…", false, []⟩,
  ⟨"17", "Local", true, []⟩,
  ⟨"170", "Magistra…", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .local, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .revocationRecorded, .local, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .local, .revocationRecorded] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

