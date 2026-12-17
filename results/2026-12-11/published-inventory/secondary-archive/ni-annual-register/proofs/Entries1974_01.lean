import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Local", true, []⟩,
  ⟨"136", "Workmen'…", true, ["- rev. 197…"]⟩,
  ⟨"137", "Teachers…", true, ["- spent"]⟩,
  ⟨"138", "National…", true, ["- spent"]⟩,
  ⟨"139", "Institut…", true, ["- spent"]⟩,
  ⟨"14", "Butter S…", false, ["Am. - 19…"]⟩,
  ⟨"140", "College …", true, ["- rev. 197…"]⟩,
  ⟨"141", "Forest R…", true, ["- rev. 197…"]⟩,
  ⟨"142", "National…", true, ["- spent"]⟩,
  ⟨"143", "Water Re…", true, ["- rev. 199…"]⟩,
  ⟨"144", "Industri…", false, []⟩,
  ⟨"145", "Legal Ai…", false, []⟩,
  ⟨"146", "Seeds (R…", true, ["- rev. 199…"]⟩,
  ⟨"147", "Fodder P…", true, ["- rev. 197…"]⟩,
  ⟨"148", "Cereal S…", true, ["- rev. 197…"]⟩,
  ⟨"149", "Beet See…", true, ["- rev. 197…"]⟩,
  ⟨"15", "\"Zebra\" …", true, ["- rev. 200…"]⟩,
  ⟨"150", "Oil and …", true, ["- rev. 197…"]⟩,
  ⟨"151", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"152", "Petty Se…", false, []⟩,
  ⟨"153", "Family A…", false, ["Order mo…"]⟩,
  ⟨"154", "National…", true, ["- spent"]⟩,
  ⟨"155", "Beef Mar…", true, ["- spent"]⟩,
  ⟨"156", "Electora…", false, []⟩,
  ⟨"157", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"158", "Mental H…", true, ["- rev. 198…"]⟩,
  ⟨"159", "Lands Tr…", true, ["- rev. 197…"]⟩,
  ⟨"16", "Domestic…", true, ["- rev. 197…"]⟩,
  ⟨"160", "National…", true, ["- rev. 197…"]⟩,
  ⟨"161", "Paper Bo…", true, ["- rev. 197…"]⟩,
  ⟨"162", "National…", true, ["- spent"]⟩,
  ⟨"163", "Industri…", false, []⟩,
  ⟨"164", "National…", true, ["- spent"]⟩,
  ⟨"165", "National…", true, ["- rev. 197…"]⟩,
  ⟨"166", "Herring …", true, ["- rev. 197…"]⟩,
  ⟨"167", "Seed Pot…", true, ["- rev. 197…"]⟩,
  ⟨"168", "Diseases…", false, []⟩,
  ⟨"169", "Diseases…", true, ["- rev. 198…"]⟩,
  ⟨"17", "National…", true, ["- spent"]⟩,
  ⟨"170", "Medicine…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .revocationRecorded, .spent, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

