import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Working …", false, ["- rev. wit…"]⟩,
  ⟨"136", "Travelli…", false, []⟩,
  ⟨"137", "Companie…", false, []⟩,
  ⟨"138", "Companie…", false, []⟩,
  ⟨"139", "Companie…", false, []⟩,
  ⟨"14", "Loading …", false, []⟩,
  ⟨"140", "Pensions…", false, []⟩,
  ⟨"141", "Occupati…", false, ["Reg. 2 r…", "Reg. 5 r…", "Reg. 7 r…"]⟩,
  ⟨"142", "Statutor…", false, []⟩,
  ⟨"143", "Road Rac…", true, []⟩,
  ⟨"144", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"145", "Charges …", true, ["- rev. 201…"]⟩,
  ⟨"146", "Rates (C…", false, []⟩,
  ⟨"147", "Roads (S…", false, ["Sch. 2 r…"]⟩,
  ⟨"148", "Occupati…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 5 a…"]⟩,
  ⟨"149", "Occupati…", false, ["Reg. 1 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 5 a…", "Reg. 7 a…", "Reg. 6A …", "Reg. 7A …", "Reg. 7ZA…", "Reg. 7B …", "Reg. 7C …", "Reg. 8A …", "Regs. 8B…"]⟩,
  ⟨"15", "Roads (C…", false, []⟩,
  ⟨"150", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"151", "Local Go…", false, []⟩,
  ⟨"152", "Police S…", false, []⟩,
  ⟨"153", "Road Rac…", true, ["- rev. 200…"]⟩,
  ⟨"154", "Weighing…", false, ["Reg. 7 a…", "Reg. 9 a…"]⟩,
  ⟨"155", "Pensions…", false, ["Reg. 1 a…", "Reg. 3 s…", "Reg. 3 r…", "Reg. 4 h…", "Reg. 4 a…", "Reg. 4A …", "Reg. 6 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9A …", "Reg. 19A…", "Reg. 20 …", "Reg. 21 …"]⟩,
  ⟨"156", "Pension …", false, []⟩,
  ⟨"157", "Weighing…", false, ["Reg. 8 a…", "Reg. 14 …"]⟩,
  ⟨"158", "Social S…", false, []⟩,
  ⟨"159", "Health a…", false, []⟩,
  ⟨"16", "Disabili…", false, []⟩,
  ⟨"160", "Occupati…", false, []⟩,
  ⟨"161", "Occupati…", false, ["Reg. 2 a…", "Reg. 6 a…", "Reg. 10 …", "Reg. 15 …"]⟩,
  ⟨"162", "Occupati…", false, ["Reg. 2 r…"]⟩,
  ⟨"163", "Teachers…", false, []⟩,
  ⟨"164", "Zebra, P…", false, []⟩,
  ⟨"165", "Plant He…", true, ["- rev. 201…"]⟩,
  ⟨"166", "Belvoir …", false, []⟩,
  ⟨"167", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"168", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"169", "Social F…", false, []⟩,
  ⟨"17", "Disabili…", false, []⟩,
  ⟨"170", "Judicial…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

