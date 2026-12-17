import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Royal Ul…", false, []⟩,
  ⟨"136", "Rope, Tw…", true, ["- rev. 196…"]⟩,
  ⟨"137", "Brush an…", true, ["- rev. 196…"]⟩,
  ⟨"138", "National…", true, ["- rev. 196…"]⟩,
  ⟨"139", "Family A…", true, ["- rev. 196…"]⟩,
  ⟨"14", "Aid to I…", true, ["- rev. 195…"]⟩,
  ⟨"140", "Family A…", true, ["- rev. 196…"]⟩,
  ⟨"141", "Family A…", true, ["- rev. 197…"]⟩,
  ⟨"142", "National…", true, ["- rev. 196…"]⟩,
  ⟨"143", "National…", true, ["- rev. 196…"]⟩,
  ⟨"144", "Tubercul…", true, ["- rev. 195…"]⟩,
  ⟨"145", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"146", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"147", "Intermed…", true, ["- rev. 196…"]⟩,
  ⟨"148", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"149", "Local", true, []⟩,
  ⟨"15", "Special …", true, ["- rev. 195…"]⟩,
  ⟨"150", "Pharmace…", true, ["- spent"]⟩,
  ⟨"151", "Health S…", true, ["- spent"]⟩,
  ⟨"152", "Turkey S…", true, ["- rev. 197…"]⟩,
  ⟨"153", "Road Hau…", true, ["- rev. 196…"]⟩,
  ⟨"154", "Institut…", true, ["- rev. 196…"]⟩,
  ⟨"155", "Primary …", true, ["- rev. 196…"]⟩,
  ⟨"156", "Primary …", true, ["- rev. 196…"]⟩,
  ⟨"157", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"158", "Intermed…", true, ["- rev. 196…"]⟩,
  ⟨"159", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"16", "Primary …", true, ["- rev. 195…"]⟩,
  ⟨"160", "Special …", true, ["- rev. 196…"]⟩,
  ⟨"161", "Training…", true, ["- rev. 196…"]⟩,
  ⟨"162", "Pensions…", true, ["- rev. 197…"]⟩,
  ⟨"163", "Premium …", true, ["- rev. 196…"]⟩,
  ⟨"164", "Building…", true, ["- rev. 196…"]⟩,
  ⟨"165", "Petty Se…", true, ["- spent"]⟩,
  ⟨"166", "Accredit…", true, ["- rev. 197…"]⟩,
  ⟨"167", "Readymad…", true, ["- rev. 196…"]⟩,
  ⟨"168", "Local", true, []⟩,
  ⟨"169", "Control …", true, ["- rev. 196…"]⟩,
  ⟨"17", "Institut…", true, ["- rev. 195…"]⟩,
  ⟨"170", "Local", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .local] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

