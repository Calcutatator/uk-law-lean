import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Crime an…", false, []⟩,
  ⟨"136", "Moter Ve…", false, []⟩,
  ⟨"137", "Motor Ve…", false, []⟩,
  ⟨"138", "Parole C…", false, []⟩,
  ⟨"139", "Renewabl…", false, []⟩,
  ⟨"14", "Housing …", false, []⟩,
  ⟨"140", "Insolven…", false, []⟩,
  ⟨"141", "Health P…", false, []⟩,
  ⟨"142", "Parking …", false, []⟩,
  ⟨"143", "Private …", false, []⟩,
  ⟨"144", "Waiting …", false, []⟩,
  ⟨"145", "Road Rac…", true, []⟩,
  ⟨"146", "Road Tra…", false, []⟩,
  ⟨"147", "Domestic…", false, []⟩,
  ⟨"148", "Low Road…", false, []⟩,
  ⟨"149", "Parking …", false, []⟩,
  ⟨"15", "Social F…", false, []⟩,
  ⟨"150", "One-Way …", false, []⟩,
  ⟨"151", "Health P…", false, []⟩,
  ⟨"152", "Trunk Ro…", false, []⟩,
  ⟨"153", "Trunk Ro…", false, []⟩,
  ⟨"154", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"155", "Proceeds…", false, []⟩,
  ⟨"156", "Police A…", false, []⟩,
  ⟨"157", "Parking …", false, ["Sch. 2 a…"]⟩,
  ⟨"158", "Control …", false, []⟩,
  ⟨"159", "Parking …", false, []⟩,
  ⟨"16", "Crown Co…", false, []⟩,
  ⟨"160", "Public H…", true, ["- rev. 202…"]⟩,
  ⟨"161", "Sea Fish…", false, []⟩,
  ⟨"162", "Waiting …", false, []⟩,
  ⟨"163", "Loading …", false, []⟩,
  ⟨"164", "Parking …", false, []⟩,
  ⟨"165", "Corporat…", false, []⟩,
  ⟨"166", "Register…", false, []⟩,
  ⟨"167", "Criminal…", false, []⟩,
  ⟨"168", "Proceeds…", false, []⟩,
  ⟨"169", "Proceeds…", false, []⟩,
  ⟨"17", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"170", "Proceeds…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

