import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Registra…", true, ["- rev. 196…"]⟩,
  ⟨"136", "Civil De…", true, ["- susp. by…"]⟩,
  ⟨"137", "Unemploy…", true, ["- spent"]⟩,
  ⟨"138", "Unemploy…", true, ["- rev. 194…"]⟩,
  ⟨"139", "Civil De…", true, ["- susp. by…"]⟩,
  ⟨"14", "Electric…", true, ["- spent"]⟩,
  ⟨"140", "Civil De…", true, ["- susp. by…"]⟩,
  ⟨"141", "National…", true, ["- spent"]⟩,
  ⟨"142", "Unemploy…", true, ["- expired"]⟩,
  ⟨"143", "Unemploy…", true, ["- spent"]⟩,
  ⟨"144", "Rates of…", true, ["- rev. 194…"]⟩,
  ⟨"145", "Civil De…", true, ["- susp. by…"]⟩,
  ⟨"146", "Parliame…", true, ["- expired"]⟩,
  ⟨"147", "Civil De…", true, ["- susp. by…"]⟩,
  ⟨"148", "Milk (Co…", true, ["- rev. 194…"]⟩,
  ⟨"149", "Petty Se…", false, []⟩,
  ⟨"15", "Local", true, []⟩,
  ⟨"150", "National…", true, ["- spent"]⟩,
  ⟨"151", "Local", true, []⟩,
  ⟨"152", "Contribu…", true, ["- spent"]⟩,
  ⟨"153", "Unemploy…", true, ["- spent"]⟩,
  ⟨"154", "Vaughan'…", true, ["- spent"]⟩,
  ⟨"155", "Unemploy…", true, ["- spent"]⟩,
  ⟨"156", "Local", true, []⟩,
  ⟨"157", "Local", true, []⟩,
  ⟨"158", "Local", true, []⟩,
  ⟨"159", "Black Sc…", true, ["- rev. 195…"]⟩,
  ⟨"16", "Local", true, []⟩,
  ⟨"160", "Sea-Fish…", true, ["- spent"]⟩,
  ⟨"161", "Local", true, []⟩,
  ⟨"162", "Goods Ve…", true, ["- rev. 195…"]⟩,
  ⟨"163", "Factorie…", true, ["- rev. 192…"]⟩,
  ⟨"164", "Petty Se…", true, ["- spent"]⟩,
  ⟨"165", "Factorie…", true, ["- rev. 198…"]⟩,
  ⟨"166", "Prisons …", true, ["- rev.1940…"]⟩,
  ⟨"167", "Local", true, []⟩,
  ⟨"168", "Exported…", true, ["- expired"]⟩,
  ⟨"169", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"17", "Local", true, []⟩,
  ⟨"170", "Ulster S…", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .italicWithoutClassifiedEnding, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .italicWithoutClassifiedEnding, .spent, .expired, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .expired, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .local, .spent, .local, .spent, .spent, .spent, .spent, .local, .local, .local, .revocationRecorded, .local, .spent, .local, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .local, .expired, .revocationRecorded, .local, .revocationRecorded] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

