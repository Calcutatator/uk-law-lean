import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Local", true, []⟩,
  ⟨"136", "Local", true, []⟩,
  ⟨"137", "Local Ed…", true, ["- spent"]⟩,
  ⟨"138", "Compulso…", true, ["- rev. 196…"]⟩,
  ⟨"139", "Tubercul…", true, ["- rev. 195…"]⟩,
  ⟨"14", "Betting …", false, ["Am. -195…"]⟩,
  ⟨"140", "O. conta…", true, ["- spent"]⟩,
  ⟨"141", "Rate of …", true, ["- rev. 195…"]⟩,
  ⟨"142", "Regs.res…", true, ["- rev. 196…"]⟩,
  ⟨"143", "Local", true, []⟩,
  ⟨"144", "Local", true, []⟩,
  ⟨"145", "Local", true, []⟩,
  ⟨"146", "Marketin…", true, ["- spent"]⟩,
  ⟨"147", "Petty Se…", true, ["- spent"]⟩,
  ⟨"148", "Teachers…", true, ["- rev. 195…"]⟩,
  ⟨"149", "Local", true, []⟩,
  ⟨"15", "Road Veh…", false, ["- spent"]⟩,
  ⟨"150", "Fees of …", true, ["- spent"]⟩,
  ⟨"151", "Family A…", false, ["Appl. wi…", "Mod. - 1…"]⟩,
  ⟨"152", "Primary …", true, ["- rev. 195…"]⟩,
  ⟨"153", "Primary …", true, ["- rev. 196…"]⟩,
  ⟨"154", "Ulster F…", true, ["- spent"]⟩,
  ⟨"155", "Sligo, L…", true, ["- spent"]⟩,
  ⟨"156", "Road Veh…", false, []⟩,
  ⟨"157", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"158", "Petty Se…", true, ["- spent"]⟩,
  ⟨"159", "National…", true, ["- rev. 196…"]⟩,
  ⟨"16", "Poisons …", false, ["- rev. 195…"]⟩,
  ⟨"160", "Local", true, []⟩,
  ⟨"161", "Public H…", true, ["- rev. 196…"]⟩,
  ⟨"162", "Factorie…", true, ["- rev. 196…"]⟩,
  ⟨"163", "Stormont…", false, []⟩,
  ⟨"164", "Local", true, []⟩,
  ⟨"165", "National…", true, ["- rev. 196…"]⟩,
  ⟨"166", "Northern…", true, ["- expired"]⟩,
  ⟨"167", "Rate of …", true, ["- rev. 195…"]⟩,
  ⟨"168", "Housing …", true, ["- expired."]⟩,
  ⟨"169", "Conditio…", true, ["- spent"]⟩,
  ⟨"17", "Accredit…", false, ["- rev. 196…"]⟩,
  ⟨"170", "City of …", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .local, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .local, .local, .local, .spent, .spent, .revocationRecorded, .local, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .expired, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .revocationRecorded, .spent] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

