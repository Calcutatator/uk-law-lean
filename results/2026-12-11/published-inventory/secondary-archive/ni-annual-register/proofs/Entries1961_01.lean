import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"136", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"137", "Game Pre…", true, ["- expired"]⟩,
  ⟨"138", "Game Pre…", true, ["- expired"]⟩,
  ⟨"139", "Local", true, []⟩,
  ⟨"14", "Local", true, []⟩,
  ⟨"140", "Landing …", true, ["- rev. 197…"]⟩,
  ⟨"141", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"142", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"143", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"144", "Intoxica…", true, ["- expired"]⟩,
  ⟨"145", "Petty Se…", true, ["- spent"]⟩,
  ⟨"146", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"147", "Seine Ne…", true, ["- rev. 197…"]⟩,
  ⟨"148", "Family A…", false, ["Appl. wi…", "Mod. - 1…"]⟩,
  ⟨"149", "National…", false, ["Appl. wi…", "Mod. - 2…"]⟩,
  ⟨"15", "County D…", true, ["- spent"]⟩,
  ⟨"150", "Institut…", true, ["- rev. 196…"]⟩,
  ⟨"151", "Supreme …", true, ["- rev. 198…"]⟩,
  ⟨"152", "Supreme …", true, ["- rev. 198…"]⟩,
  ⟨"153", "Sunday B…", true, ["- expired"]⟩,
  ⟨"154", "Handicap…", true, ["- rev. 196…"]⟩,
  ⟨"155", "Local", true, []⟩,
  ⟨"156", "Local", true, []⟩,
  ⟨"157", "Local", true, []⟩,
  ⟨"158", "Retail B…", true, ["- rev. 196…"]⟩,
  ⟨"159", "Antioxid…", true, ["- rev. 196…"]⟩,
  ⟨"16", "Transpor…", true, ["- spent"]⟩,
  ⟨"160", "Labellin…", true, ["- rev. 197…"]⟩,
  ⟨"161", "Ice-Crea…", true, ["- rev. 196…"]⟩,
  ⟨"162", "Intermed…", true, ["- rev. 196…"]⟩,
  ⟨"163", "Secondme…", true, ["- rev. 198…"]⟩,
  ⟨"164", "Seed Pot…", true, ["- rev. 198…"]⟩,
  ⟨"165", "Marketin…", true, ["- spent"]⟩,
  ⟨"166", "Control …", true, ["- rev. 196…"]⟩,
  ⟨"167", "Seeds Re…", true, ["- rev. 197…"]⟩,
  ⟨"168", "Local", true, []⟩,
  ⟨"169", "National…", true, ["- spent"]⟩,
  ⟨"17", "Local", true, []⟩,
  ⟨"170", "Marketin…", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .expired, .expired, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .local, .local, .local, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .local, .spent, .local, .revocationRecorded] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

