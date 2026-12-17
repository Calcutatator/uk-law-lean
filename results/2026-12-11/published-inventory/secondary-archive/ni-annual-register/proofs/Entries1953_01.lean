import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "National…", true, ["- spent"]⟩,
  ⟨"136", "Belfast …", true, ["- spent"]⟩,
  ⟨"137", "Local", true, []⟩,
  ⟨"138", "Local", true, []⟩,
  ⟨"139", "Petroleu…", true, ["- rev. 197…"]⟩,
  ⟨"14", "National…", true, ["- rev. 195…"]⟩,
  ⟨"140", "Fishery …", true, ["- rev. 196…"]⟩,
  ⟨"141", "Public H…", true, ["- spent"]⟩,
  ⟨"142", "Retail B…", true, ["- rev. 195…"]⟩,
  ⟨"143", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"144", "Public H…", true, ["- rev. 199…"]⟩,
  ⟨"145", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"146", "Laundry …", true, ["- rev. 195…"]⟩,
  ⟨"147", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"148", "Local", true, []⟩,
  ⟨"149", "Equipmen…", false, []⟩,
  ⟨"15", "Baking W…", true, ["- rev. 195…"]⟩,
  ⟨"150", "Boot and…", true, ["- rev. 195…"]⟩,
  ⟨"151", "Road Veh…", true, ["- rev. 195…"]⟩,
  ⟨"152", "Malone T…", true, ["- expired"]⟩,
  ⟨"153", "Local", true, []⟩,
  ⟨"154", "Local", true, []⟩,
  ⟨"155", "Local", true, []⟩,
  ⟨"156", "Royal Ul…", false, []⟩,
  ⟨"157", "National…", true, ["- rev. 196…"]⟩,
  ⟨"158", "Bee Pest…", true, ["- rev. 195…"]⟩,
  ⟨"159", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"16", "Injury W…", false, ["- rev. wit…"]⟩,
  ⟨"160", "Factorie…", false, ["Am. - 19…"]⟩,
  ⟨"161", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"162", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"163", "Local", true, []⟩,
  ⟨"164", "Census o…", true, ["- expired"]⟩,
  ⟨"165", "Linen an…", true, ["- rev. No.…"]⟩,
  ⟨"166", "Sugar Co…", true, ["- rev. 195…"]⟩,
  ⟨"167", "Intermed…", true, ["- rev. 195…"]⟩,
  ⟨"168", "Superann…", true, ["- spent"]⟩,
  ⟨"169", "Diseases…", false, ["Am. - 19…"]⟩,
  ⟨"17", "Diseases…", true, ["- rev. 195…"]⟩,
  ⟨"170", "Summary …", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .spent, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .local, .local, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

