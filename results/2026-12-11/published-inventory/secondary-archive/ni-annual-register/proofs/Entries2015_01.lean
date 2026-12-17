import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Agricult…", true, ["- rev. 202…"]⟩,
  ⟨"136", "Planning…", false, []⟩,
  ⟨"137", "Planning…", false, []⟩,
  ⟨"138", "Jobseeke…", false, []⟩,
  ⟨"139", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"14", "Food Was…", false, []⟩,
  ⟨"140", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"141", "Superann…", false, []⟩,
  ⟨"142", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"143", "Police A…", false, []⟩,
  ⟨"144", "Fair Emp…", false, []⟩,
  ⟨"145", "Sex Disc…", false, []⟩,
  ⟨"146", "Shared P…", false, []⟩,
  ⟨"147", "Valuatio…", false, []⟩,
  ⟨"148", "Zoonoses…", false, []⟩,
  ⟨"149", "Maternit…", false, []⟩,
  ⟨"15", "Public S…", true, ["- rev. 201…"]⟩,
  ⟨"150", "Statutor…", false, []⟩,
  ⟨"151", "General …", false, ["Sch. 1 a…"]⟩,
  ⟨"152", "Whole of…", false, []⟩,
  ⟨"153", "Social S…", true, ["- rev. 201…"]⟩,
  ⟨"154", "Occupati…", false, []⟩,
  ⟨"155", "Occupati…", false, []⟩,
  ⟨"156", "Police P…", false, ["Reg. 9A …"]⟩,
  ⟨"157", "Criminal…", false, []⟩,
  ⟨"158", "Justice …", false, []⟩,
  ⟨"159", "Insolven…", false, []⟩,
  ⟨"16", "Less Fav…", false, ["Reg. 11 …"]⟩,
  ⟨"160", "Local Go…", false, []⟩,
  ⟨"161", "Public S…", false, ["Sch. am.…"]⟩,
  ⟨"162", "Local Go…", false, []⟩,
  ⟨"163", "Social S…", false, []⟩,
  ⟨"164", "Occupati…", false, []⟩,
  ⟨"165", "Pension …", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 5 s…", "Reg. 6 a…", "Reg. 8 a…", "Regs 8A-…", "Reg. 9 a…", "Reg. 10 …"]⟩,
  ⟨"166", "Firefigh…", false, ["Reg. 9A …"]⟩,
  ⟨"167", "Health S…", false, ["Reg. 9A …"]⟩,
  ⟨"168", "Justice …", false, []⟩,
  ⟨"169", "Employme…", true, ["- rev. 201…"]⟩,
  ⟨"17", "Transiti…", false, []⟩,
  ⟨"170", "Teachers…", false, ["Reg. 9A …"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

