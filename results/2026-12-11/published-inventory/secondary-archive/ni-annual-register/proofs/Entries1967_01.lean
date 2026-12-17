import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Ulster T…", true, ["- rev. 198…"]⟩,
  ⟨"136", "Housing …", true, ["- spent"]⟩,
  ⟨"137", "Factorie…", true, ["- rev. 198…"]⟩,
  ⟨"138", "Docks Ce…", false, ["- rev with…"]⟩,
  ⟨"139", "Seed Pot…", false, ["- rev. 197…"]⟩,
  ⟨"14", "Resident…", true, ["- rev. 196…"]⟩,
  ⟨"140", "Mental H…", false, ["- spent"]⟩,
  ⟨"141", "Baking W…", false, ["- rev. 196…"]⟩,
  ⟨"142", "Poisons …", false, ["- spent"]⟩,
  ⟨"143", "Poisons …", false, ["- rev. wit…"]⟩,
  ⟨"144", "Local", true, []⟩,
  ⟨"145", "Local", true, []⟩,
  ⟨"146", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"147", "Apples a…", true, ["- rev. 197…"]⟩,
  ⟨"148", "National…", true, ["- spent"]⟩,
  ⟨"149", "Offices …", true, ["- rev. 198…"]⟩,
  ⟨"15", "Road Tra…", false, ["- rev. wit…"]⟩,
  ⟨"150", "Offices …", true, ["- rev. 198…"]⟩,
  ⟨"151", "Offices …", true, ["- rev. 198…"]⟩,
  ⟨"152", "Industri…", true, ["- rev. 197…"]⟩,
  ⟨"153", "Industri…", false, []⟩,
  ⟨"154", "Industri…", false, []⟩,
  ⟨"155", "Meat Pie…", true, ["- rev. 198…"]⟩,
  ⟨"156", "Sausage …", true, ["- rev. 198…"]⟩,
  ⟨"157", "Canned M…", true, ["- rev. 198…"]⟩,
  ⟨"158", "Electric…", false, []⟩,
  ⟨"159", "Electric…", true, ["- expired"]⟩,
  ⟨"16", "Local", false, []⟩,
  ⟨"160", "Ulster F…", true, ["- expired"]⟩,
  ⟨"161", "Local", true, []⟩,
  ⟨"162", "Local", true, []⟩,
  ⟨"163", "Local", true, []⟩,
  ⟨"164", "Local", true, []⟩,
  ⟨"165", "Sunday B…", true, ["- expired"]⟩,
  ⟨"166", "Local Au…", true, ["- rev. 198…"]⟩,
  ⟨"167", "Drift Ne…", true, ["- rev. 196…"]⟩,
  ⟨"168", "Health S…", true, ["- spent"]⟩,
  ⟨"169", "Horticul…", false, []⟩,
  ⟨"17", "Increase…", false, []⟩,
  ⟨"170", "Rules of…", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .local, .expired, .local, .local, .local, .local, .expired, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

