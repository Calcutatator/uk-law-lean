import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Welfare …", true, ["- rev. 197…"]⟩,
  ⟨"136", "Local", true, []⟩,
  ⟨"137", "Local", true, []⟩,
  ⟨"138", "Smoke Co…", true, ["- rev. 197…"]⟩,
  ⟨"139", "Petty Se…", true, ["- spent"]⟩,
  ⟨"14", "Game Pre…", true, ["- expired"]⟩,
  ⟨"140", "Roads (S…", true, ["- spent"]⟩,
  ⟨"141", "Local", true, []⟩,
  ⟨"142", "Local", true, []⟩,
  ⟨"143", "Family A…", false, ["Appl. wi…", "Mod. - 2…"]⟩,
  ⟨"144", "Sugar Co…", true, ["- rev. 197…"]⟩,
  ⟨"145", "Magistra…", true, ["- spent"]⟩,
  ⟨"146", "Local", true, []⟩,
  ⟨"147", "Importat…", true, ["- rev. 197…"]⟩,
  ⟨"148", "Accredit…", true, ["- rev. 197…"]⟩,
  ⟨"149", "Live Sto…", true, ["- rev. 197…"]⟩,
  ⟨"15", "Local", true, []⟩,
  ⟨"150", "Road Fre…", true, ["- rev. 197…"]⟩,
  ⟨"151", "Pigs Mar…", false, []⟩,
  ⟨"152", "Housing …", true, ["- spent"]⟩,
  ⟨"153", "Roads (S…", false, ["Am.- 197…", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…"]⟩,
  ⟨"154", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"155", "Cattle (…", true, ["- rev. 197…"]⟩,
  ⟨"156", "Road Tra…", false, ["- rev. wit…"]⟩,
  ⟨"157", "Teachers…", false, []⟩,
  ⟨"158", "District…", true, ["- spent"]⟩,
  ⟨"159", "Local", true, []⟩,
  ⟨"16", "Criminal…", false, []⟩,
  ⟨"160", "Colleges…", true, ["- rev. 199…"]⟩,
  ⟨"161", "Pensions…", false, []⟩,
  ⟨"162", "Pensions…", false, []⟩,
  ⟨"163", "Grammar …", true, ["- rev. 197…"]⟩,
  ⟨"164", "Injury W…", false, ["Am.- 197…"]⟩,
  ⟨"165", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"166", "Poisons …", true, ["- spent"]⟩,
  ⟨"167", "Poisons …", true, ["- rev. 197…"]⟩,
  ⟨"168", "Boot and…", true, ["- rev. 197…"]⟩,
  ⟨"169", "Local", true, []⟩,
  ⟨"17", "Criminal…", false, []⟩,
  ⟨"170", "Increase…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .local, .local, .revocationRecorded, .spent, .expired, .spent, .local, .local, .noClassifiedEnding, .revocationRecorded, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .local, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

