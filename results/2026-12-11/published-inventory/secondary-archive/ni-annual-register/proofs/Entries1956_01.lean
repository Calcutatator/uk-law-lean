import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"136", "National…", true, ["- rev. 196…"]⟩,
  ⟨"137", "Local", true, []⟩,
  ⟨"138", "National…", true, ["- spent"]⟩,
  ⟨"139", "National…", true, ["- spent"]⟩,
  ⟨"14", "Dressmak…", true, ["- rev. 195…"]⟩,
  ⟨"140", "The Swin…", true, ["- rev. 195…"]⟩,
  ⟨"141", "Poor Per…", true, ["- rev. 196…"]⟩,
  ⟨"142", "Motor Ve…", false, ["- rev. wit…"]⟩,
  ⟨"143", "The Driv…", false, []⟩,
  ⟨"144", "Road Tra…", true, ["- spent"]⟩,
  ⟨"145", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"146", "Royal Ul…", true, ["- rev. 195…"]⟩,
  ⟨"147", "Agricult…", true, ["- expired"]⟩,
  ⟨"148", "Family A…", true, ["- spent"]⟩,
  ⟨"149", "The Moto…", true, ["- rev. 198…"]⟩,
  ⟨"15", "Educatio…", true, ["- rev. 197…"]⟩,
  ⟨"150", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"151", "Northern…", true, ["- expired"]⟩,
  ⟨"152", "Motor Ve…", true, ["- rev. 196…"]⟩,
  ⟨"153", "Malone a…", true, ["- spent"]⟩,
  ⟨"154", "Local", true, []⟩,
  ⟨"155", "Importat…", true, ["- rev. 196…"]⟩,
  ⟨"156", "Local", true, []⟩,
  ⟨"157", "Housing …", true, ["- expired"]⟩,
  ⟨"158", "Transpor…", true, ["- spent"]⟩,
  ⟨"159", "Transpor…", true, ["- spent"]⟩,
  ⟨"16", "The Supr…", true, ["- rev. 196…"]⟩,
  ⟨"160", "Transpor…", true, ["- spent"]⟩,
  ⟨"161", "Prison P…", true, ["- spent"]⟩,
  ⟨"162", "Rate of …", true, ["- rev. 195…"]⟩,
  ⟨"163", "Local", true, []⟩,
  ⟨"164", "Importat…", true, ["- rev. 195…"]⟩,
  ⟨"165", "Fire Ser…", true, ["- rev. 197…"]⟩,
  ⟨"166", "Sugar Co…", true, ["- rev. 195…"]⟩,
  ⟨"167", "Capital …", true, ["- rev. 195…"]⟩,
  ⟨"168", "Local", true, []⟩,
  ⟨"169", "Health S…", true, ["- spent"]⟩,
  ⟨"17", "Dressmak…", true, ["- rev. 195…"]⟩,
  ⟨"170", "Headage …", true, ["- expired"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .local, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .spent, .local, .revocationRecorded, .local, .expired, .spent, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .spent, .revocationRecorded, .expired] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

