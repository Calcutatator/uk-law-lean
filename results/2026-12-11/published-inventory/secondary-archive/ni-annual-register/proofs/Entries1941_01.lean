import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Variatio…", true, ["- spent"]⟩,
  ⟨"136", "Belfast …", true, ["- rev. 195…"]⟩,
  ⟨"137", "Feeding …", true, ["- spent"]⟩,
  ⟨"138", "Feeding …", true, ["- spent"]⟩,
  ⟨"139", "Min. of …", true, ["- spent"]⟩,
  ⟨"14", "Temporar…", true, []⟩,
  ⟨"140", "Public S…", true, ["- rev. 194…"]⟩,
  ⟨"141", "Petty Se…", false, []⟩,
  ⟨"142", "Local", true, []⟩,
  ⟨"143", "Temporar…", true, []⟩,
  ⟨"144", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"145", "Transit …", true, ["- rev. 198…"]⟩,
  ⟨"146", "Location…", true, ["- rev. 194…"]⟩,
  ⟨"147", "Location…", true, ["- expired"]⟩,
  ⟨"148", "Local", true, []⟩,
  ⟨"149", "Public S…", true, ["- rev. 194…"]⟩,
  ⟨"15", "Temporar…", true, []⟩,
  ⟨"150", "Local", true, []⟩,
  ⟨"151", "Local", true, []⟩,
  ⟨"152", "Local", true, []⟩,
  ⟨"153", "Local", true, []⟩,
  ⟨"154", "Petty Se…", true, ["- rev. 195…"]⟩,
  ⟨"155", "Local", true, []⟩,
  ⟨"156", "Emergenc…", true, ["- rev. 194…"]⟩,
  ⟨"157", "Local", true, []⟩,
  ⟨"158", "Control …", true, ["- rev. 194…"]⟩,
  ⟨"159", "Temporar…", true, []⟩,
  ⟨"16", "Temporar…", true, []⟩,
  ⟨"160", "Malone T…", true, ["- rev. 194…"]⟩,
  ⟨"161", "Control …", true, ["- spent"]⟩,
  ⟨"162", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"163", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"164", "Local", true, []⟩,
  ⟨"165", "Emergenc…", true, ["- rev. 194…"]⟩,
  ⟨"166", "Restrict…", true, ["- rev. 194…"]⟩,
  ⟨"167", "Oats (Ex…", true, ["- spent"]⟩,
  ⟨"168", "Tubercul…", true, ["- spent"]⟩,
  ⟨"169", "National…", true, ["- spent"]⟩,
  ⟨"17", "Temporar…", true, []⟩,
  ⟨"170", "Tillage …", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .revocationRecorded, .spent, .spent, .spent, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .local, .italicWithoutClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .expired, .local, .revocationRecorded, .italicWithoutClassifiedEnding, .local, .local, .local, .local, .revocationRecorded, .local, .revocationRecorded, .local, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .italicWithoutClassifiedEnding, .spent] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

