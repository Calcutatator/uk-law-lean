import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Industri…", false, []⟩,
  ⟨"136", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"137", "Educatio…", true, ["- rev. 197…"]⟩,
  ⟨"138", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"139", "Medicine…", false, []⟩,
  ⟨"14", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"140", "Misuse o…", false, ["Am. - 19…", "Reg. 2 a…", "Reg. 3 a…"]⟩,
  ⟨"141", "Misuse o…", true, ["- rev. 197…"]⟩,
  ⟨"142", "Coroners…", false, []⟩,
  ⟨"143", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"144", "Public H…", true, ["- rev. 197…"]⟩,
  ⟨"145", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"146", "Local", true, []⟩,
  ⟨"147", "Welfare …", true, ["- rev. 198…"]⟩,
  ⟨"148", "Industri…", false, []⟩,
  ⟨"149", "Medicine…", false, []⟩,
  ⟨"15", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"150", "Family I…", true, ["- rev. 197…"]⟩,
  ⟨"151", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"152", "Seeds (R…", true, ["- rev. 199…"]⟩,
  ⟨"153", "Medicine…", false, []⟩,
  ⟨"154", "Pensions…", false, ["Am. - 19…"]⟩,
  ⟨"155", "Pensions…", false, []⟩,
  ⟨"156", "Gas (Met…", true, ["- rev. 198…"]⟩,
  ⟨"157", "Boot and…", true, ["- rev. 198…"]⟩,
  ⟨"158", "Friendly…", true, ["- rev. 197…"]⟩,
  ⟨"159", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"16", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"160", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"161", "Building…", true, ["- rev. 197…"]⟩,
  ⟨"162", "Health a…", true, ["- rev. 197…"]⟩,
  ⟨"163", "Londonde…", false, []⟩,
  ⟨"164", "Mycoplas…", true, ["- spent"]⟩,
  ⟨"165", "Local", true, []⟩,
  ⟨"166", "Local", true, []⟩,
  ⟨"167", "Shipbuil…", false, ["- rev. wit…"]⟩,
  ⟨"168", "Shipbuil…", false, ["- rev. wit…"]⟩,
  ⟨"169", "Shipbuil…", true, ["- rev. 199…"]⟩,
  ⟨"17", "Juries (…", false, []⟩,
  ⟨"170", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

