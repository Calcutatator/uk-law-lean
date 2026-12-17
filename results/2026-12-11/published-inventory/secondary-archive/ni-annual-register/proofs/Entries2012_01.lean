import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Criminal…", false, ["Sch. For…"]⟩,
  ⟨"136", "Educatio…", false, []⟩,
  ⟨"137", "Pensions…", false, []⟩,
  ⟨"138", "Code of …", false, []⟩,
  ⟨"139", "Register…", false, []⟩,
  ⟨"14", "Jobseeke…", false, []⟩,
  ⟨"140", "Social S…", false, []⟩,
  ⟨"141", "Fuel Pay…", false, []⟩,
  ⟨"142", "Justice …", false, []⟩,
  ⟨"143", "Parking …", false, ["Art. 5 a…", "Art. 6 a…", "Art. 12 …", "Sch. 1 a…"]⟩,
  ⟨"144", "Road Rac…", true, []⟩,
  ⟨"145", "Road Rac…", true, []⟩,
  ⟨"146", "Road Tra…", false, []⟩,
  ⟨"147", "Rates (D…", false, []⟩,
  ⟨"148", "Motor Ve…", false, []⟩,
  ⟨"149", "Goods Ve…", false, []⟩,
  ⟨"15", "Protecti…", false, []⟩,
  ⟨"150", "Motor Ve…", false, []⟩,
  ⟨"151", "Firefigh…", false, []⟩,
  ⟨"152", "New Fire…", false, []⟩,
  ⟨"153", "Welfare …", false, ["Reg. 2 a…", "Sch. 3 a…", "Sch. 4 a…"]⟩,
  ⟨"154", "Welfare …", false, []⟩,
  ⟨"155", "Jobseeke…", false, []⟩,
  ⟨"156", "Welfare …", false, ["Reg. 2 a…", "Sch. 1 a…", "Sch. 5 a…", "Sch. 5 r…", "Sch. 8 a…"]⟩,
  ⟨"157", "Housing …", false, ["Reg. 2 r…"]⟩,
  ⟨"158", "Zoonoses…", false, []⟩,
  ⟨"159", "Fuel All…", false, []⟩,
  ⟨"16", "Road Tra…", false, []⟩,
  ⟨"160", "Employme…", false, []⟩,
  ⟨"161", "Firefigh…", false, []⟩,
  ⟨"162", "New Fire…", false, []⟩,
  ⟨"163", "Child Su…", false, ["Regs. 2,…", "Reg. 5 r…"]⟩,
  ⟨"164", "Road Rac…", true, []⟩,
  ⟨"165", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"166", "Roads (S…", false, ["Sch. 2 r…", "Sch. 3 r…"]⟩,
  ⟨"167", "Health C…", false, ["Reg. 4 r…"]⟩,
  ⟨"168", "Misuse o…", false, []⟩,
  ⟨"169", "Road Tra…", false, []⟩,
  ⟨"17", "Road Tra…", false, ["Sch. am.…"]⟩,
  ⟨"170", "Motor Ve…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

