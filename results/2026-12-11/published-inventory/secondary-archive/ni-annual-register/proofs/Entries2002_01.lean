import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Maternit…", false, []⟩,
  ⟨"136", "Personal…", false, []⟩,
  ⟨"137", "Family P…", false, []⟩,
  ⟨"138", "Family L…", false, []⟩,
  ⟨"139", "Cycle Tr…", false, []⟩,
  ⟨"14", "Social F…", true, ["- rev. 200…"]⟩,
  ⟨"140", "Food (Fi…", true, ["- rev. 200…"]⟩,
  ⟨"141", "Food (Je…", true, ["- rev. 200…"]⟩,
  ⟨"142", "Bus Lane…", false, []⟩,
  ⟨"143", "Traffic …", false, []⟩,
  ⟨"144", "Adoption…", false, ["Reg. 3 a…"]⟩,
  ⟨"145", "Road Rac…", true, []⟩,
  ⟨"146", "Police (…", false, []⟩,
  ⟨"147", "Explosiv…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 r…", "Reg. 7 a…", "Reg. 8 r…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Sch. 1 s…", "Sch. 1 a…", "Sch. 2 r…", "Sch. 3 a…"]⟩,
  ⟨"148", "Criminal…", false, []⟩,
  ⟨"149", "Road Rac…", true, []⟩,
  ⟨"15", "Rules of…", false, []⟩,
  ⟨"150", "Blood Te…", false, []⟩,
  ⟨"151", "Milk Mar…", false, []⟩,
  ⟨"152", "Medicine…", false, []⟩,
  ⟨"153", "Prescrip…", false, []⟩,
  ⟨"154", "Motor Ve…", false, []⟩,
  ⟨"155", "Medicine…", false, []⟩,
  ⟨"156", "Road Rac…", true, []⟩,
  ⟨"157", "Traffic …", false, []⟩,
  ⟨"158", "Magistra…", false, ["Rule 5 a…", "Rule 6 a…", "Rule 9 s…", "Rule 11 …", "Rule 13 …", "Rule 14 …", "Sch. am.…"]⟩,
  ⟨"159", "Magistra…", false, []⟩,
  ⟨"16", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"160", "Parking …", false, []⟩,
  ⟨"161", "Medicate…", false, []⟩,
  ⟨"162", "Feedings…", false, []⟩,
  ⟨"163", "Magistra…", false, []⟩,
  ⟨"164", "Social S…", false, ["Reg. 2 r…", "Regs. 3 …", "Reg. 6 r…", "Reg. 7 r…", "Reg. 8 r…", "Reg. 10 …"]⟩,
  ⟨"165", "Social S…", false, []⟩,
  ⟨"166", "Trunk Ro…", false, []⟩,
  ⟨"167", "Dundrod …", false, []⟩,
  ⟨"168", "Road Rac…", true, []⟩,
  ⟨"169", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"17", "Upper Kn…", false, []⟩,
  ⟨"170", "Road Rac…", true, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

