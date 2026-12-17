import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Salaries…", false, []⟩,
  ⟨"136", "Industri…", false, []⟩,
  ⟨"137", "Road Rac…", true, []⟩,
  ⟨"138", "Health P…", false, []⟩,
  ⟨"139", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"14", "Housing …", false, []⟩,
  ⟨"140", "Health P…", false, []⟩,
  ⟨"141", "Coronavi…", false, []⟩,
  ⟨"142", "Mental H…", false, []⟩,
  ⟨"143", "Mental H…", false, []⟩,
  ⟨"144", "Rates (C…", false, []⟩,
  ⟨"145", "Educatio…", false, []⟩,
  ⟨"146", "Mental H…", false, []⟩,
  ⟨"147", "Social S…", false, []⟩,
  ⟨"148", "Social F…", false, []⟩,
  ⟨"149", "Social S…", false, []⟩,
  ⟨"15", "Transfer…", false, []⟩,
  ⟨"150", "Health P…", false, ["Reg. 1 a…", "Reg. 2 a…", "Reg. 3 a…", "Reg. 4 a…", "Regs. 4A…", "Reg. 4A …", "Reg. 4B …", "Reg. 4BA…", "Reg. 4C …", "Reg. 4D …", "Regs. 4D…", "Reg. 4DA…", "Reg. 4DB…", "Reg. 4DD…", "Reg. 4E …", "Reg. 5 a…", "Reg. 5 s…", "Reg. 5A …", "Regs. 5B…", "Reg. 5B …", "Reg. 6 a…", "Reg. 6 s…", "Reg. 6A …", "Reg. 6B …", "Reg. 6C …", "Reg. 7 a…", "Reg. 7A …", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 15 …", "Sch. am.…", "Sch. 1 s…", "Sch. 2 i…", "Sch. 2 a…", "Sch. 2 s…", "Sch. 3 i…", "Sch. 3 r…", "Sch. 3 a…"]⟩,
  ⟨"151", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"152", "Edible C…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 5 a…", "Reg. 5 s…"]⟩,
  ⟨"153", "Edible C…", false, ["Art. 2 a…", "Art. 4 s…"]⟩,
  ⟨"154", "Health P…", false, []⟩,
  ⟨"155", "Health P…", false, []⟩,
  ⟨"156", "Parking …", false, []⟩,
  ⟨"157", "Parking …", false, []⟩,
  ⟨"158", "Taxis (M…", false, []⟩,
  ⟨"159", "Parking …", false, []⟩,
  ⟨"16", "Food Saf…", false, []⟩,
  ⟨"160", "Rates (A…", false, []⟩,
  ⟨"161", "Valuatio…", false, []⟩,
  ⟨"162", "Pension …", false, []⟩,
  ⟨"163", "Health P…", false, []⟩,
  ⟨"164", "Health P…", false, []⟩,
  ⟨"165", "Universa…", false, []⟩,
  ⟨"166", "Universa…", false, []⟩,
  ⟨"167", "Statutor…", false, []⟩,
  ⟨"168", "Health P…", false, []⟩,
  ⟨"169", "Health P…", false, []⟩,
  ⟨"17", "Mental C…", false, []⟩,
  ⟨"170", "Health P…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

