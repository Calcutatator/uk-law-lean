import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Local", true, []⟩,
  ⟨"136", "Local", true, []⟩,
  ⟨"137", "Heavy Go…", true, ["- rev. 198…"]⟩,
  ⟨"138", "Census o…", true, ["- rev. 197…"]⟩,
  ⟨"139", "National…", true, ["- spent"]⟩,
  ⟨"14", "County C…", false, []⟩,
  ⟨"140", "Leasehol…", false, []⟩,
  ⟨"141", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"142", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"143", "Petroleu…", true, ["- rev. 198…"]⟩,
  ⟨"144", "Local", true, []⟩,
  ⟨"145", "Local", true, []⟩,
  ⟨"146", "Leasehol…", false, []⟩,
  ⟨"147", "Regulati…", true, ["- expired"]⟩,
  ⟨"148", "Roads (T…", true, ["- expired"]⟩,
  ⟨"149", "Lands Tr…", true, ["- rev. 197…"]⟩,
  ⟨"15", "Children…", false, []⟩,
  ⟨"150", "Local", true, []⟩,
  ⟨"151", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"152", "Registra…", true, ["- rev. 197…"]⟩,
  ⟨"153", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"154", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"155", "Intoxica…", false, []⟩,
  ⟨"156", "Gas Mete…", true, ["- rev. 197…"]⟩,
  ⟨"157", "Police C…", true, ["- rev. 198…"]⟩,
  ⟨"158", "Fishing …", true, ["- rev. 197…"]⟩,
  ⟨"159", "Draft Ne…", true, ["- rev. 198…"]⟩,
  ⟨"16", "National…", true, ["- spent"]⟩,
  ⟨"160", "Coarse F…", true, ["- rev. 197…"]⟩,
  ⟨"161", "Preserva…", true, ["- rev. 197…"]⟩,
  ⟨"162", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"163", "Local", true, []⟩,
  ⟨"164", "Local", true, []⟩,
  ⟨"165", "Local", true, []⟩,
  ⟨"166", "Licensin…", true, ["- rev. 198…"]⟩,
  ⟨"167", "Electora…", false, []⟩,
  ⟨"168", "National…", true, ["- rev. 197…"]⟩,
  ⟨"169", "National…", true, ["- spent"]⟩,
  ⟨"17", "Agricult…", false, []⟩,
  ⟨"170", "Road Tra…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .local, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .noClassifiedEnding, .expired, .expired, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

