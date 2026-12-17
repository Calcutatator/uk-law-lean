import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "General …", true, ["- rev. 199…"]⟩,
  ⟨"136", "Fire Ser…", false, []⟩,
  ⟨"137", "Fire Ser…", false, []⟩,
  ⟨"138", "Fire Ser…", false, ["Art. 2 s…"]⟩,
  ⟨"139", "Milk Rec…", true, ["- spent"]⟩,
  ⟨"14", "Road Tra…", true, ["- rev. SI …"]⟩,
  ⟨"140", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"141", "Superann…", false, []⟩,
  ⟨"142", "Dogs (Li…", true, ["- rev. 200…"]⟩,
  ⟨"143", "Churchil…", false, []⟩,
  ⟨"144", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"145", "Road Rac…", true, []⟩,
  ⟨"146", "Redundan…", false, []⟩,
  ⟨"147", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"148", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"149", "Road Rac…", true, []⟩,
  ⟨"15", "Baking W…", false, []⟩,
  ⟨"150", "Road Rac…", true, []⟩,
  ⟨"151", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"152", "Access t…", false, []⟩,
  ⟨"153", "Housing …", true, ["- rev. 198…"]⟩,
  ⟨"154", "Bankrupt…", false, []⟩,
  ⟨"155", "Road Rac…", true, []⟩,
  ⟨"156", "Road Rac…", true, []⟩,
  ⟨"157", "Motor Ha…", true, ["- rev. 198…"]⟩,
  ⟨"158", "Route B1…", false, []⟩,
  ⟨"159", "Ballynah…", false, []⟩,
  ⟨"16", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"160", "Avoneil …", false, []⟩,
  ⟨"161", "Landing …", false, ["Saved - …", "Restr.- …", "Art. 3 s…", "Art. 3 a…", "Art. 4 r…", "Art. 5 r…", "Sch. sub…"]⟩,
  ⟨"162", "Diseases…", false, []⟩,
  ⟨"163", "Lead in …", true, ["- rev. 200…"]⟩,
  ⟨"164", "Judgment…", false, []⟩,
  ⟨"165", "Bankrupt…", false, []⟩,
  ⟨"166", "Companie…", false, []⟩,
  ⟨"167", "Horse Ra…", true, ["- rev. 198…"]⟩,
  ⟨"168", "Home Pur…", true, ["- rev. 198…"]⟩,
  ⟨"169", "Game Bir…", true, ["- expired"]⟩,
  ⟨"17", "Statutor…", false, []⟩,
  ⟨"170", "Rules of…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .expired, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

