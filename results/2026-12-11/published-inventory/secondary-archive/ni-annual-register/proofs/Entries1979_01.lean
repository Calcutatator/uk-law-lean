import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Social S…", true, ["- spent"]⟩,
  ⟨"136", "Social S…", false, []⟩,
  ⟨"137", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"138", "Importat…", true, ["- rev. 198…"]⟩,
  ⟨"139", "Local", true, []⟩,
  ⟨"14", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"140", "Not prin…", true, []⟩,
  ⟨"141", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"142", "Not prin…", true, []⟩,
  ⟨"143", "Industri…", false, []⟩,
  ⟨"144", "Industri…", false, []⟩,
  ⟨"145", "Forestry…", false, []⟩,
  ⟨"146", "Prohibit…", true, ["- rev. 198…"]⟩,
  ⟨"147", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"148", "Medicine…", false, []⟩,
  ⟨"149", "Treatmen…", true, ["- spent"]⟩,
  ⟨"15", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"150", "Forest P…", true, ["- rev. 201…"]⟩,
  ⟨"151", "Not prin…", true, []⟩,
  ⟨"152", "Not prin…", true, []⟩,
  ⟨"153", "Local", true, []⟩,
  ⟨"154", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"155", "Young Of…", true, ["- rev. 198…"]⟩,
  ⟨"156", "Recreati…", false, []⟩,
  ⟨"157", "Not prin…", true, []⟩,
  ⟨"158", "Judgment…", false, ["- rev. wit…"]⟩,
  ⟨"159", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"16", "Local", true, []⟩,
  ⟨"160", "Supreme …", false, ["- rev. wit…"]⟩,
  ⟨"161", "Supreme …", true, ["- rev. 198…"]⟩,
  ⟨"162", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"163", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"164", "One-Way …", false, ["Sch. 1 a…"]⟩,
  ⟨"165", "Not prin…", true, []⟩,
  ⟨"166", "Seed Pot…", true, ["- rev. 198…"]⟩,
  ⟨"167", "Fire Ser…", true, ["- rev. 200…"]⟩,
  ⟨"168", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"169", "One-Way …", false, []⟩,
  ⟨"17", "Local", true, []⟩,
  ⟨"170", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .local, .local] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

