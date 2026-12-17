import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Mid-Antr…", true, ["- spent"]⟩,
  ⟨"136", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"137", "Marketin…", true, ["- expired"]⟩,
  ⟨"138", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"139", "Prison (…", true, ["- rev. 195…"]⟩,
  ⟨"14", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"140", "Entertai…", true, ["- spent"]⟩,
  ⟨"141", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"142", "Tubercul…", true, ["- rev. 195…"]⟩,
  ⟨"143", "Game Pre…", true, ["- expired"]⟩,
  ⟨"144", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"145", "Small Dw…", true, ["- rev. 197…"]⟩,
  ⟨"146", "Gassing …", true, ["- rev. 195…"]⟩,
  ⟨"147", "Local", true, []⟩,
  ⟨"148", "Local", true, []⟩,
  ⟨"149", "Training…", true, ["- rev. 195…"]⟩,
  ⟨"15", "National…", true, ["- rev. 196…"]⟩,
  ⟨"150", "Electora…", true, ["- supersed…"]⟩,
  ⟨"151", "Blackfac…", true, ["- rev. by …"]⟩,
  ⟨"152", "Road Veh…", true, ["- spent"]⟩,
  ⟨"153", "Local", true, []⟩,
  ⟨"154", "Road Veh…", true, ["- rev. 196…"]⟩,
  ⟨"155", "Civil De…", true, ["- spent"]⟩,
  ⟨"156", "Ulster S…", true, ["- rev. 196…"]⟩,
  ⟨"157", "Marriage…", false, ["Am. - 19…"]⟩,
  ⟨"158", "Summary …", true, ["- spent"]⟩,
  ⟨"159", "County C…", true, ["- spent"]⟩,
  ⟨"16", "Local", true, []⟩,
  ⟨"160", "County C…", true, ["- spent"]⟩,
  ⟨"161", "Non-Indi…", false, []⟩,
  ⟨"162", "Local", true, []⟩,
  ⟨"163", "Local", true, []⟩,
  ⟨"164", "Borough …", true, ["- spent"]⟩,
  ⟨"165", "Rural Di…", true, ["- spent"]⟩,
  ⟨"166", "Summary …", true, ["- rev. 195…"]⟩,
  ⟨"167", "Local", true, []⟩,
  ⟨"168", "Resident…", true, ["- rev. 195…"]⟩,
  ⟨"169", "Census o…", true, ["- expired"]⟩,
  ⟨"17", "Housing …", true, ["- expired"]⟩,
  ⟨"170", "Artifici…", true, ["- rev. 195…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .spent, .local, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .spent, .local, .spent, .noClassifiedEnding, .local, .local, .spent, .spent, .revocationRecorded, .local, .revocationRecorded, .expired, .expired, .revocationRecorded] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

