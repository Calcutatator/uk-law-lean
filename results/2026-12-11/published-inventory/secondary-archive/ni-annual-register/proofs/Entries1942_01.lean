import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"136", "Appointm…", true, ["- rev. 194…"]⟩,
  ⟨"137", "Fire Pre…", true, ["- expired"]⟩,
  ⟨"138", "Gas Cyli…", true, ["- rev. 199…"]⟩,
  ⟨"139", "Swine Fe…", true, ["- spent"]⟩,
  ⟨"14", "Local", true, []⟩,
  ⟨"140", "National…", true, ["- spent"]⟩,
  ⟨"141", "Contribu…", true, ["- spent"]⟩,
  ⟨"142", "Local", true, []⟩,
  ⟨"143", "Unemploy…", true, ["- spent"]⟩,
  ⟨"144", "National…", true, ["- rev. 194…"]⟩,
  ⟨"145", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"146", "Petty Se…", true, ["- rev. 194…"]⟩,
  ⟨"147", "Emergenc…", true, ["- spent"]⟩,
  ⟨"148", "Tillage …", true, ["- spent"]⟩,
  ⟨"149", "Restrict…", true, ["- rev. 195…"]⟩,
  ⟨"15", "Emergenc…", true, ["- rev.1946…"]⟩,
  ⟨"150", "Emergenc…", true, ["- spent"]⟩,
  ⟨"151", "Fire Pre…", true, ["- expired"]⟩,
  ⟨"152", "Oats (Co…", true, ["- spent"]⟩,
  ⟨"153", "Public S…", true, ["- spent"]⟩,
  ⟨"154", "Clearanc…", true, ["- expired"]⟩,
  ⟨"155", "Horticul…", true, ["- rev. 194…"]⟩,
  ⟨"156", "Local", true, []⟩,
  ⟨"157", "National…", true, ["- spent"]⟩,
  ⟨"158", "Essentia…", true, ["- rev. 194…"]⟩,
  ⟨"159", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"16", "Unemploy…", true, ["- spent"]⟩,
  ⟨"160", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"161", "Milk (Gr…", true, ["- spent"]⟩,
  ⟨"162", "Public S…", true, ["- rev. 194…"]⟩,
  ⟨"163", "National…", true, ["- expired"]⟩,
  ⟨"164", "Laundry …", true, ["- expired"]⟩,
  ⟨"165", "Location…", true, ["- rev. 194…"]⟩,
  ⟨"166", "Civil De…", true, ["- spent"]⟩,
  ⟨"167", "Housing …", true, ["- spent"]⟩,
  ⟨"168", "Rent and…", true, ["- spent"]⟩,
  ⟨"169", "Feeding …", true, ["- spent"]⟩,
  ⟨"17", "Local", true, []⟩,
  ⟨"170", "Prisons …", true, ["- rev. 194…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .spent, .local, .spent, .spent, .local, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .expired, .spent, .spent, .expired, .revocationRecorded, .local, .spent, .revocationRecorded, .spent, .spent, .spent, .spent, .revocationRecorded, .expired, .expired, .revocationRecorded, .spent, .spent, .spent, .spent, .local, .revocationRecorded] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

