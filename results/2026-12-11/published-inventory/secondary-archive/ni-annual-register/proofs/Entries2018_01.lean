import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "State Pe…", false, []⟩,
  ⟨"136", "Agricult…", false, []⟩,
  ⟨"137", "Water En…", false, []⟩,
  ⟨"138", "Welfare …", false, []⟩,
  ⟨"139", "Educatio…", false, []⟩,
  ⟨"14", "B78 Tand…", false, []⟩,
  ⟨"140", "Road Rac…", true, []⟩,
  ⟨"141", "Road Rac…", true, []⟩,
  ⟨"142", "Road Rac…", true, []⟩,
  ⟨"143", "Bus Lane…", false, []⟩,
  ⟨"144", "Bus Lane…", false, []⟩,
  ⟨"145", "Road Rac…", true, []⟩,
  ⟨"146", "Parking …", false, ["Art. 1 a…", "Art. 4 s…", "Art. 5 a…", "Art. 12 …", "Art. 13 …", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"147", "Pension …", true, ["- rev. 201…"]⟩,
  ⟨"148", "Road Rac…", true, []⟩,
  ⟨"149", "Social S…", false, []⟩,
  ⟨"15", "Parking …", false, ["Art. 1 a…", "Sch. 3 a…"]⟩,
  ⟨"150", "Social S…", false, []⟩,
  ⟨"151", "Social S…", false, []⟩,
  ⟨"152", "Prohibit…", false, []⟩,
  ⟨"153", "Prohibit…", false, []⟩,
  ⟨"154", "Parking …", false, []⟩,
  ⟨"155", "Control …", false, []⟩,
  ⟨"156", "Schools …", false, ["Art. 2 a…", "Art. 3 a…", "Sch. 1 a…"]⟩,
  ⟨"157", "Roads (S…", false, []⟩,
  ⟨"158", "One-Way …", false, []⟩,
  ⟨"159", "Ferrard …", false, []⟩,
  ⟨"16", "Animal F…", false, []⟩,
  ⟨"160", "Annaghil…", false, []⟩,
  ⟨"161", "Waiting …", false, []⟩,
  ⟨"162", "Parking …", false, []⟩,
  ⟨"163", "Roads (S…", false, []⟩,
  ⟨"164", "Parking …", false, ["Art. 11 …", "Art. 12 …", "Sch. 2 s…"]⟩,
  ⟨"165", "Pension …", false, ["Reg. 4 a…", "Reg. 5 a…"]⟩,
  ⟨"166", "Bereavem…", true, ["- rev. 201…"]⟩,
  ⟨"167", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"168", "Mesothel…", true, ["- rev. 201…"]⟩,
  ⟨"169", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"17", "Ionising…", false, []⟩,
  ⟨"170", "Pension …", true, ["- rev. 201…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

