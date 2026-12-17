import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "County C…", true, ["- spent"]⟩,
  ⟨"136", "Resident…", false, []⟩,
  ⟨"137", "Superann…", false, ["- rev. wit…"]⟩,
  ⟨"138", "Superann…", false, ["- rev. wit…"]⟩,
  ⟨"139", "Eel Fish…", true, ["- rev. 196…"]⟩,
  ⟨"14", "Local", false, []⟩,
  ⟨"140", "Lough Er…", true, ["- rev. 196…"]⟩,
  ⟨"141", "Petty Se…", true, ["- spent"]⟩,
  ⟨"142", "National…", true, ["- rev. 200…"]⟩,
  ⟨"143", "National…", true, ["- rev. 197…"]⟩,
  ⟨"144", "Local", true, []⟩,
  ⟨"145", "Industri…", false, ["Am.- 196…", "Appl. wi…", "Sch. 1 a…", "Sch. 1 r…"]⟩,
  ⟨"146", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"147", "Roads (S…", false, ["Am. - 19…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"148", "Local", true, []⟩,
  ⟨"149", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"15", "Bee Pest…", false, ["- rev. 196…"]⟩,
  ⟨"150", "Building…", true, ["- rev. 196…"]⟩,
  ⟨"151", "Building…", true, ["- rev. 196…"]⟩,
  ⟨"152", "Building…", true, ["- rev. 196…"]⟩,
  ⟨"153", "Health S…", true, ["- spent"]⟩,
  ⟨"154", "Local", true, []⟩,
  ⟨"155", "Building…", true, ["- rev. 196…"]⟩,
  ⟨"156", "Dried Mi…", true, ["- rev. 196…"]⟩,
  ⟨"157", "Local", true, []⟩,
  ⟨"158", "Royal Ul…", false, []⟩,
  ⟨"159", "Ulster S…", false, []⟩,
  ⟨"16", "Factorie…", false, ["- rev. 199…"]⟩,
  ⟨"160", "Local", true, []⟩,
  ⟨"161", "Local", true, []⟩,
  ⟨"162", "Local", true, []⟩,
  ⟨"163", "Local", true, []⟩,
  ⟨"164", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"165", "Petty Se…", true, ["- rev. 196…"]⟩,
  ⟨"166", "Seed Pot…", true, ["- spent"]⟩,
  ⟨"167", "Local", true, []⟩,
  ⟨"168", "Protecti…", false, []⟩,
  ⟨"169", "County C…", true, ["- rev. 196…"]⟩,
  ⟨"17", "Rules of…", false, ["- rev. 198…"]⟩,
  ⟨"170", "Housing …", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .local, .local, .local, .revocationRecorded, .revocationRecorded, .spent, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

