import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Route C5…", false, []⟩,
  ⟨"136", "Pensions…", false, []⟩,
  ⟨"137", "Local Go…", false, ["Regs. 1,…"]⟩,
  ⟨"138", "Social S…", false, []⟩,
  ⟨"139", "Personal…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 2 s…", "Reg. 2 r…", "Reg. 3 a…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 6A …", "Reg. 6 a…", "Reg. 6 r…", "Reg. 7 r…", "Reg. 8 a…", "Reg. 8 r…", "Reg. 9 r…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 14 …", "Reg. 15 …", "Reg. 18 …", "Sch. 1 P…", "Sch. 1 r…", "Sch. 2 r…"]⟩,
  ⟨"14", "Route A4…", false, []⟩,
  ⟨"140", "Occupati…", false, ["Reg. 2 a…"]⟩,
  ⟨"141", "Occupati…", false, ["Reg. 1 a…", "Reg. 1 r…", "Reg. 3A …", "Reg. 5 a…", "Reg. 6 r…", "Reg. 6 a…", "Reg. 7 r…", "Reg. 10 …"]⟩,
  ⟨"142", "Occupati…", false, ["- rev. wit…"]⟩,
  ⟨"143", "Occupati…", true, []⟩,
  ⟨"144", "Revaluat…", false, ["- rev. wit…"]⟩,
  ⟨"145", "Workmen'…", true, ["- rev. 199…"]⟩,
  ⟨"146", "Temporar…", true, []⟩,
  ⟨"147", "Health a…", false, []⟩,
  ⟨"148", "Educatio…", true, ["- rev. 199…"]⟩,
  ⟨"149", "Health a…", false, []⟩,
  ⟨"15", "Route B1…", false, []⟩,
  ⟨"150", "Road Rac…", true, []⟩,
  ⟨"151", "Road Rac…", true, []⟩,
  ⟨"152", "Income-R…", false, []⟩,
  ⟨"153", "Occupati…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 r…", "Reg. 6 a…", "Reg. 8 a…"]⟩,
  ⟨"154", "Lobster …", true, ["- rev. 200…"]⟩,
  ⟨"155", "Social S…", false, ["Reg. 1 r…", "Reg. 3 r…"]⟩,
  ⟨"156", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…"]⟩,
  ⟨"157", "Workmen'…", false, []⟩,
  ⟨"158", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"159", "Occupati…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Reg. 4 r…", "Reg. 5 r…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 11 …", "Sch. 1 a…"]⟩,
  ⟨"16", "Branch R…", false, []⟩,
  ⟨"160", "Personal…", false, ["Sch. rev…"]⟩,
  ⟨"161", "Occupati…", false, []⟩,
  ⟨"162", "Occupati…", false, ["Reg. 3 r…", "Reg. 6 r…"]⟩,
  ⟨"163", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"164", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"165", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"166", "Court Fu…", false, []⟩,
  ⟨"167", "Occupati…", true, ["- rev. 201…"]⟩,
  ⟨"168", "Road Rac…", true, []⟩,
  ⟨"169", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"17", "County C…", false, []⟩,
  ⟨"170", "Housing …", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

